# -*- coding: utf-8 -*-
"""阶段2第一步：把语料向量化并建索引。

用法：
  python ingest.py
输出：
  data/vectors.npz   （向量索引）
"""
import json
from pathlib import Path
from vector_store import VectorStore   # 复用我们自己写的向量引擎

ROOT = Path(__file__).resolve().parent
CORPUS = ROOT / 'data' / 'corpus.json'   # 输入：export_corpus.py 的产物
INDEX = ROOT / 'data' / 'vectors.npz'    # 输出：向量索引


def main():
    """这个脚本是「一次性」的：数据变了才需要重新跑。
    服务启动时只读向量文件，不会再算一遍。
    """
    rows = json.loads(CORPUS.read_text(encoding='utf-8'))
    # 链式调用：建空对象 -> 建索引 -> 存盘，一行搞定
    store = VectorStore().build(rows).save(INDEX)
    print(f'索引建立完成：{len(store.ids)} 条，向量维度 {store.vectors.shape[1]}')
    print(f'输出：{INDEX}')

    # --- 自检 ---
    # 拿第 0 条自己的问题去查，理应命中自己。
    # 如果命中了别的条目，说明向量化有问题（比如 idf 用错了）
    demo = rows[0]
    res = store.query(demo['question'], n_results=1)
    print(f'自检：查询「{demo["question"][:20]}」')
    print(f'  命中 {res["ids"][0][0]}，相似度 {res["distances"][0][0]:.4f}')


if __name__ == '__main__':
    main()
