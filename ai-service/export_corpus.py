# -*- coding: utf-8 -*-
"""阶段1：把宠物项目的真实知识库导出成统一语料 JSON。

数据源（全部来自 cloud_seed/，不改动原文件）：
  - yezsk.json          养宠知识库 336 条（bzq=标准问, bzda=标准答, gjc=关键词）
  - shkfzsk.json        售前客服 12 条（wt=问题, hd=回答）
  - sqkfzsk.json        售中客服 19 条
  - szkfzsk.json        售后客服 10 条
  - spxx.json + spcf.json  商品 100 条（名称/规格/成分，作为商品知识）

输出：data/corpus.json，统一字段：
  id, question, answer, keywords, source, category
"""
import json                      # 读写 JSON 文件（Python 自带，不用装）
from pathlib import Path         # 用面向对象的方式拼路径，跨平台不出错

# __file__ 是"当前这个 py 文件"的位置；.parent 就是 ai-service 目录
ROOT = Path(__file__).resolve().parent
# .. 回到项目根目录，再进 cloud_seed —— 原项目的数据仓库，只读不改
SRC = ROOT.parent / 'cloud_seed'
# 输出统一语料到 ai-service/data/corpus.json
OUT = ROOT / 'data' / 'corpus.json'


def load(name):
    """读一个 cloud_seed 下的 JSON 文件，返回列表。
    注意 encoding='utf-8' 必须写：Windows 默认 GBK，不写会中文乱码。
    """
    p = SRC / name
    if not p.exists():          # 文件不存在就当空表，不报错中断
        return []
    return json.loads(p.read_text(encoding='utf-8'))


def export():
    """主流程：把 4 类不同格式的数据，统一成同一种结构。
    统一结构很重要——后面向量化、检索的代码就不用关心数据原来长什么样。
    """
    rows = []   # 所有语料最终都塞进这个列表

    # 1) 养宠知识库（336 条）
    # yezsk.json 的字段是缩写：bzq=标准问题, bzda=标准答案, gjc=关键词, ztfl=主题分类
    # enumerate 同时拿到下标 i 和每行数据 r，i 用来造唯一 id
    for i, r in enumerate(load('yezsk.json')):
        # .get(key) 比 r[key] 安全：字段不存在时返回 None 而不是报错
        # 'or ""' 把 None 变成空串，.strip() 去掉首尾空格
        q = (r.get('bzq') or '').strip()
        a = (r.get('bzda') or '').strip() 
        if not q or not a:      # 问题或答案有一个为空就跳过，避免脏数据
            continue
        # f'{i:04d}' 把数字补成 4 位，比如 7 -> 0007，id 看起来整齐
        rows.append({
            'id': f'yez-{i:04d}',                  # yez = 养幼知识拼音首字母
            'question': q,                        # 统一叫 question（不管原来叫 bzq 还是 wt）
            'answer': a,                          # 统一叫 answer
            'keywords': r.get('gjc', '') or '',   # 关键词，检索时有用
            'source': '养宠知识库',                # 标来源，方便统计和展示出处
            'category': r.get('ztfl', '') or '养宠',
        })

    # 2) 三阶段客服知识库
    # 三张表字段一样（wt=问题, hd=回答），只是阶段不同，所以放一个循环里处理
    for fname, source in [('shkfzsk.json', '售前客服'),
                          ('sqkfzsk.json', '售中客服'),
                          ('szkfzsk.json', '售后客服')]:
        for i, r in enumerate(load(fname)):
            q = (r.get('wt') or '').strip()
            a = (r.get('hd') or '').strip()
            if not q or not a:
                continue
            rows.append({
                'id': f'{fname[:2]}-{i:04d}',
                'question': q,
                'answer': a,
                'keywords': r.get('gjc', '') or '',
                'source': source,
                'category': r.get('wtlb', '') or source,
            })

    # 3) 商品知识（100 条，名称 + 规格 + 成分）
    # 商品信息拆在两张表：spxx=基础信息，spcf=详情成分，靠 spid 关联
    # 这里先把 spxx 转成字典：{商品ID: 整行数据}，后面按 ID 查就是 O(1)，不用每次遍历
    products = {str(p.get('spid')): p for p in load('spxx.json') if p.get('spid')}
    # 注意 str()：spid 在 JSON 里可能是数字也可能是字符串，统一成字符串才好匹配
    for c in load('spcf.json'):
        # 优先用 spid 关联。这里踩过坑：cfid 是详情表自己的编号(2001...)，
        # 用它去匹配商品 ID(1001...) 会一个都匹配不上，所以 spid 必须放前面
        pid = str(c.get('spid') or c.get('cfid') or '')
        p = products.get(pid)      # 找不到就跳过，不硬凑
        if not p:
            continue
        name = p.get('spmc', '')
        if not name:
            continue
        parts = [name]
        for k in ('gg', 'gys'):
            if p.get(k):
                parts.append(str(p[k]))
        for k in ('cfgy', 'gjy', 'bzq'):
            if c.get(k):
                parts.append(str(c[k]))
        rows.append({
            'id': f'sp-{pid}',
            'question': f'{name} 的介绍与成分',
            'answer': '；'.join(parts),
            'keywords': f'{name},{p.get("fl", "")},{c.get("ztfl", "")}',
            'source': '商品资料',
            'category': str(p.get('fl', '') or '商品'),
        })

    # 写文件前先确保父目录存在；exist_ok=True 表示目录已存在也不报错
    OUT.parent.mkdir(parents=True, exist_ok=True)
    # ensure_ascii=False 很关键：不然中文会被写成 \uXXXX 转义序列
    OUT.write_text(json.dumps(rows, ensure_ascii=False, indent=2), encoding='utf-8')

    # Counter 快速统计每个 source 各有多少条，验证导出结果对不对
    from collections import Counter
    print(f'导出完成：{len(rows)} 条 → {OUT}')
    print('按来源：', dict(Counter(r['source'] for r in rows)))


if __name__ == '__main__':
    export()
