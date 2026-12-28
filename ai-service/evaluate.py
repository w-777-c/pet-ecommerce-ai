# -*- coding: utf-8 -*-
"""阶段3：评测与新旧方法对照。

对比两种检索方法的 Recall@5：
  1) 旧方法：字符覆盖度评分（复刻宠物项目现有轻量检索思路）
  2) 新方法：向量相似度 + BM25 混合召回（需 chromadb / rank_bm25，可选）

标注集：data/eval_set.json。每条含 query 与 expected_ids（应命中的语料 id）。
若标注集不存在，脚本会生成一份"自动标注集"：从语料随机抽 50 条，
用其 question 当查询、自身 id 当期望命中——用于跑通流程，
正式面试请手工补充口语化问法（见 README）。

用法：
  python evaluate.py            # 只跑旧方法基线（无需第三方库）
  python evaluate.py --hybrid   # 跑新方法（需装好 chromadb/rank_bm25 并先 build_index）
"""
import json
import random
import sys
from pathlib import Path

ROOT = Path(__file__).resolve().parent
CORPUS = ROOT / 'data' / 'corpus.json'    # 语料（被检索的对象）
EVAL = ROOT / 'data' / 'eval_set.json'    # 标注集（问题和正确答案）
K = 5   # Recall@5：正确答案出现在前 5 条就算命中


def load_json(p):
    """小工具：读 JSON 文件。多个地方都要用，抽成一个函数。"""
    return json.loads(Path(p).read_text(encoding='utf-8'))


# ---------- 旧方法：字符覆盖度评分（项目现状复刻） ----------
def char_overlap_score(query, text):
    """旧方法：字符覆盖度。复刻原电商项目的检索思路。

    做法很朴素：把问题拆成单个字，看这些字有多少出现在文档里。
    比如"优惠券能用吗"有 7 个字，文档中出现了 5 个 -> 得分 5/7。
    缺点：不管顺序、不管语义，"券"字到处都是，容易误判。
    """
    q = set(query)          # set 去重：同一个字出现两次只算一次
    if not q:
        return 0.0
    hit = sum(1 for c in q if c in text)   # 有多少个字在文档里出现过
    return hit / len(q)     # 除以总字数得到比例


def retrieve_legacy(query, corpus, k=K):
    """用旧方法检索，返回前 k 条的 id。"""
    scored = []
    for r in corpus:
        # 把"问题 + 关键词"拼起来当作可匹配的文本
        text = r['question'] + ' ' + r.get('keywords', '')
        s = char_overlap_score(query, text)
        if s > 0:           # 得 0 分的直接丢掉，不参与排序
            scored.append((s, r['id']))
    # 按分数降序排（x[0] 是分数，取负号变降序）
    scored.sort(key=lambda x: -x[0])
    # 只要 id，不要分数
    return [rid for _, rid in scored[:k]]


# ---------- 新方法：混合召回（向量 + BM25，RRF 融合） ----------
# 这三个是模块级「缓存」。检索时每次都重新加载索引会很慢，
# 所以第一次初始化后存起来复用。None 表示"还没初始化"。
_STORE = None    # 向量库实例
_BM25 = None     # BM25 检索器
_BM_IDS = None   # BM25 结果的下标对应的 id


def _init_hybrid(corpus):
    """初始化新方法的两个检索器（只做一次）。"""
    # global 声明：函数内部要给模块级变量赋值，必须声明
    global _STORE, _BM25, _BM_IDS
    if _STORE is not None:    # 已经初始化过就直接返回，避免重复加载
        return True
    idx_path = ROOT / 'data' / 'vectors.npz'
    if not idx_path.exists():
        print('[跳过] 向量索引未建立，请先运行 ingest.py。')
        return False
    try:
        from vector_store import VectorStore
        from rank_bm25 import BM25Okapi
    except ImportError:
        print('[跳过] 需要 numpy 和 rank_bm25，请先 pip install。')
        return False
    from synonyms import expand
    _STORE = VectorStore.load(idx_path)
    # BM25 要的是「词的列表」，这里 list(字符串) 就是逐字符切开
    # 同样先做同义词扩展，保证和向量那一路口径一致
    docs = [list(expand(r['question'] + (r.get('keywords') or ''))) for r in corpus]
    _BM25 = BM25Okapi(docs)             # 建 BM25 索引
    _BM_IDS = [r['id'] for r in corpus] # 记住每个下标对应哪个 id
    return True


def retrieve_hybrid(query, corpus, k=K):
    """新方法：向量检索 + BM25，两路结果用 RRF 融合。

    为什么要混合？两路各有盲区：
      - 向量擅长语义（拉稀≈腹泻），但对精确编号不敏感
      - BM25 擅长精确匹配，但搞不定同义词
    """
    if not _init_hybrid(corpus):
        return None

    # --- 第一路：向量召回 Top-20 ---
    vec_res = _STORE.query(query, n_results=20)
    vec_ids = vec_res['ids'][0]

    # --- 第二路：BM25 召回 Top-20 ---
    from synonyms import expand
    scores = _BM25.get_scores(list(expand(query)))
    # argsort 的替代品：按下标排序，取分数最高的 20 个下标
    order = sorted(range(len(_BM_IDS)), key=lambda i: -scores[i])[:20]
    bm_ids = [_BM_IDS[i] for i in order]

    # --- RRF 融合 ---
    # 难点：余弦分数和 BM25 分数不是一个量纲，不能直接相加。
    # RRF 的巧思：只看「排名」，不看「分数」。
    # 公式 1/(60+排名)，排第 1 得 1/61，排第 2 得 1/62……差距平缓。
    # 一条文档如果两路都靠前，分数会叠加，自然排到最前。
    RRF_K = 60        # 经验常数，业界常用取值
    rank = {}
    for i, rid in enumerate(bm_ids):
        rank[rid] = rank.get(rid, 0.0) + 1.0 / (RRF_K + i + 1)
    for i, rid in enumerate(vec_ids):
        rank[rid] = rank.get(rid, 0.0) + 1.0 / (RRF_K + i + 1)
    # 按融合分数降序，取前 k 条
    final = sorted(rank.items(), key=lambda x: -x[1])
    return [rid for rid, _ in final[:k]]


def recall_at_k(retrieve, eval_set, corpus, k=K):
    """计算 Recall@K：期望的答案里，有多少被检索到了。

    retrieve 是一个函数（旧方法或新方法都行），这叫「策略模式」——
    同一个评测函数可以测不同算法，不用改代码。
    """
    hit = 0
    for item in eval_set:
        got = retrieve(item['query'], corpus, k)
        if got is None:          # 检索器没初始化成功，整个评测作废
            return None
        # set 交集：只要期望的任一 id 出现在结果里，就算命中
        # 不用列表比较是因为顺序不重要
        if set(got) & set(item['expected_ids']):
            hit += 1
    return hit / len(eval_set)


def build_auto_eval(corpus, n=50, seed=42):
    """生成口语化改写标注集。

    直接用标准问当查询会让旧方法拿 100%，测不出差异。
    这里做三种口语化改写，模拟真实用户提问（这才是向量检索的优势场景）。
    正式使用仍建议手工补充更自然的问法。
    """
    random.seed(seed)
    pool = [r for r in corpus if len(r['question']) > 8 and r['source'] != '商品资料']
    picked = random.sample(pool, min(n, len(pool)))

    # 同义/口语替换表：把书面词换成用户常说的口语
    paraphrase = [
        ('怎么选', '如何挑选'), ('怎么做才合适', '该怎么办'),
        ('可以一起用吗', '能同时用不'), ('多久', '多长时间'),
        ('怎么办', '该怎么弄'), ('是什么', '啥意思'),
        ('注意什么', '要注意哪些'), ('为什么', '为啥'),
    ]
    prefixes = ['我想问下', '请问一下', '帮忙看看', '']

    out = []
    for i, r in enumerate(picked):
        q = r['question'].rstrip('？?')
        # 随机做 1-2 处同义替换
        for a, b in random.sample(paraphrase, k=min(2, len(paraphrase))):
            if a in q:
                q = q.replace(a, b, 1)
        # 加口语前缀
        q = random.choice(prefixes) + q
        out.append({'id': f'eval-{i:03d}', 'query': q,
                    'expected_ids': [r['id']], 'type': 'auto-paraphrased',
                    'original': r['question']})
    return out


def main():
    corpus = load_json(CORPUS)
    if EVAL.exists():
        eval_set = load_json(EVAL)
        print(f'标注集：{EVAL.name}，{len(eval_set)} 条')
    else:
        eval_set = build_auto_eval(corpus)
        EVAL.write_text(json.dumps(eval_set, ensure_ascii=False, indent=2), encoding='utf-8')
        print(f'自动标注集已生成：{EVAL.name}，{len(eval_set)} 条（请手工补充口语化问法）')

    # 先跑旧方法拿基线（baseline）。没有对比，新方法再好也没说服力。
    legacy = recall_at_k(retrieve_legacy, eval_set, corpus, K)
    print(f'旧方法（字符覆盖度） Recall@{K}: {legacy:.1%}')

    # sys.argv 是命令行参数列表；加了 --hybrid 才跑新方法（它更慢）
    if '--hybrid' in sys.argv:
        hybrid = recall_at_k(retrieve_hybrid, eval_set, corpus, K)
        if hybrid is not None:
            print(f'新方法（向量+BM25混合） Recall@{K}: {hybrid:.1%}')
            # 百分点 = 两个百分比直接相减，不要写成相对增长率
            print(f'提升: {(hybrid - legacy) * 100:+.1f} 个百分点')


if __name__ == '__main__':
    main()
