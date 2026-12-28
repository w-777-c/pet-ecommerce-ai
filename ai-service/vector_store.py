# -*- coding: utf-8 -*-
"""轻量向量引擎（纯 NumPy 实现，零外部服务）。

用途：面试演示与原理讲解。生产环境应替换为 Chroma/pgvector。

向量化方法：TF-IDF 权重 + 字符二元组特征哈希（feature hashing）。
  - 中文无需分词：直接取字符 bigram，覆盖单字与相邻组合
  - 哈希到固定维度向量，稀疏但可用
  - 用余弦相似度衡量语义相关度

为什么这样设计：
  1. 不需要下载几百 MB 的模型，离线可跑，面试现场稳定
  2. 能真实演示「文本 -> 向量 -> 相似度检索」的完整链路
  3. 可解释：能打印每个文档的向量维度、相似度分数

接口与 Chroma 对齐（add / query / save / load），后续替换只需改 app.py 的实例化。
"""
import json
import math
import re
from collections import Counter
from pathlib import Path

import numpy as np

from synonyms import expand     # 同义词扩展：把"拉稀"补成"腹泻"

# 向量维度 = 哈希桶的数量。可以调：
#   太小 -> 不同词撞到同一个桶（哈希冲突）增多
#   太大 -> 向量稀疏、计算变慢，效果提升有限
DIM = 512


def tokenize(text):
    """把一句话切成 token。这里用「字符二元组（bigram）」。

    为什么不用分词器（jieba）？
      1. 不用装额外库，离线可跑
      2. 中文相邻两字往往就构成语义单元，比如"腹泻"切成"腹泻""泻等"
      3. 对没见过的词也有一定容错

    代价：抓不到远距离的语义关系，这是它不如预训练模型的地方。
    """
    text = re.sub(r'\s+', '', text)   # 先把所有空白字符去掉
    toks = []
    # range(len(text)-1) 保证 i+2 不越界
    # 例："洗澡" -> ["洗澡"]；"怎么洗澡" -> ["怎么","么洗","洗澡"]
    for i in range(len(text) - 1):
        toks.append(text[i:i + 2])
    return toks or [text]   # 空串或单字时，退回原文，别返回空列表


def _hash(token):
    """把一个 token 稳定地映射到 0~511 的某个位置（哈希桶）。

    为什么不用 Python 内置 hash()？
      因为字符串哈希默认加了随机盐，每次进程启动结果不一样，
      这样存进去的向量和查询时的向量会对不上。必须自己写确定性的哈希。

    算法：多项式哈希，131 是经验乘数；& 0xffffffff 是防止整数无限变大。
    """
    h = 0
    for ch in token:
        h = (h * 131 + ord(ch)) & 0xffffffff   # ord(ch) 取字符的 Unicode 码点
    return h % DIM


def embed(text, idf=None):
    """文本 -> 向量（这就是这个项目的「embedding」）。

    三步：
      1. 切 token，数词频（TF）
      2. 乘 IDF 权重：常见词降权，罕见词提权
      3. L2 归一化，让向量长度为 1
    归一化后，两个向量的点积就等于余弦相似度，省一次开方。
    """
    toks = tokenize(text)
    tf = Counter(toks)                       # Counter 统计每个 token 出现几次
    vec = np.zeros(DIM, dtype=np.float32)    # 建一个全 0 的 512 维向量
    for tok, cnt in tf.items():
        idx = _hash(tok)                     # 这个 token 落在哪个桶
        # 1 + log(词频)：出现 2 次不会比 1 次权重翻倍，避免长文本占便宜
        w = 1.0 + math.log(cnt)
        if idf:
            w *= idf.get(tok, 1.0)           # 乘上逆文档频率
        vec[idx] += w                        # 哈希冲突时累加到同一个桶
    norm = np.linalg.norm(vec)               # 求向量长度（L2 范数）
    return vec / norm if norm > 0 else vec   # 除以长度 -> 单位向量


class VectorStore:
    """内存向量库，接口对齐 Chroma 的 add/query。"""

    def __init__(self):
        self.ids = []
        self.texts = []
        self.vectors = None
        self.idf = {}

    def build(self, rows):
        """建索引：把所有语料变成向量矩阵。只在 ingest.py 里跑一次。

        rows 形如 [{id, question, keywords, ...}]，来自 corpus.json
        """
        self.ids = [r['id'] for r in rows]
        # 查询和文档都做同义词扩展，两边才能对齐：
        # 文档里有"腹泻"，用户问"拉稀"，扩展后都带"腹泻"这个词
        self.texts = [expand(r['question'] + ' ' + (r.get('keywords') or '')) for r in rows]

        # --- 计算 IDF（逆文档频率）---
        df = Counter()
        for t in self.texts:
            # set() 去重：一个词在同一篇文档出现 10 次，DF 只算 1
            df.update(set(tokenize(t)))
        n = len(self.texts)
        # 公式 log((N+1)/(df+1)) + 1，加 1 是平滑，防止除零或新词权重为 0
        self.idf = {tok: math.log((n + 1) / (c + 1)) + 1 for tok, c in df.items()}

        # np.stack 把 477 个一维向量摞成一个 477x512 的矩阵
        # 后面一次矩阵乘法就能算出查询和所有文档的相似度，非常快
        self.vectors = np.stack([embed(t, self.idf) for t in self.texts])
        return self   # 返回 self 支持链式调用：VectorStore().build(rows).save(path)

    def query(self, query_text, n_results=10):
        """检索：拿问题找最相似的 n 条语料。

        返回值外面套了两层列表 [[...]]，是为了对齐 Chroma 的接口格式。
        """
        # 查询也要用建索引时那套 idf，否则权重口径不一致
        q = embed(expand(query_text), self.idf)
        # 矩阵 @ 向量 = 批量点积，一次算出和 477 条语料各自的相似度
        # 因为都归一化过，点积 = 余弦相似度
        sims = self.vectors @ q
        # argsort 默认升序；取负号变成降序，再取前 n 个下标
        idx = np.argsort(-sims)[:n_results]
        return {
            'ids': [[self.ids[i] for i in idx]],
            # 这里名字叫 distances 其实是相似度（越大越相关），历史遗留命名
            'distances': [[float(sims[i]) for i in idx]],
        }

    def save(self, path):
        """把索引存成 .npz（numpy 的压缩格式），下次直接 load，不用重建。"""
        Path(path).parent.mkdir(parents=True, exist_ok=True)
        # savez_compressed 可以一次存多个数组；idf 是字典，先转成 JSON 字符串
        np.savez_compressed(path, ids=np.array(self.ids), vectors=self.vectors,
                            idf=json.dumps(self.idf, ensure_ascii=False))
        return self

    @classmethod       # 类方法：用 VectorStore.load(path) 调用，不用先 new
    def load(cls, path):
        """从磁盘读回索引，服务启动时调用。"""
        o = cls()
        # allow_pickle=True 是因为存 id 时用了 np.array(字符串列表)
        d = np.load(path, allow_pickle=True)
        o.ids = list(d['ids'])              # numpy 数组转回 Python 列表
        o.vectors = d['vectors']
        o.idf = json.loads(str(d['idf']))   # JSON 字符串转回字典
        return o
