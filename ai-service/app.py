# -*- coding: utf-8 -*-
"""阶段2：FastAPI RAG 服务。

接口：
  GET  /health          健康检查
  POST /chat            检索增强问答（返回命中切片 + 可选模型回答）
  POST /search          纯检索（不调模型，方便调试召回）
  POST /agent           Agent 工具调用（Function Calling / 规则路由）
  POST /lc-chat         LangChain A 档适配（ChatPromptTemplate + @tool）

启动：
  python -m uvicorn app:app --host 127.0.0.1 --port 8767

说明：
  - 不配 API Key 也能用：返回检索到的标准答案（知识库命中优先，与原项目策略一致）
  - 配了 API Key（环境变量 LLM_API_KEY）则调用大模型，走 OpenAI 兼容协议
  - 相似度低于阈值时拒绝编造，返回兜底话术（对应 PRD 的 R3-6）
"""
import json         # 读写 JSON
import os           # 读环境变量（API Key 从这里取）
from pathlib import Path

from fastapi import FastAPI              # Web 框架：把函数变成 HTTP 接口
from fastapi.responses import StreamingResponse   # 流式返回（本版未启用，留作扩展）
from pydantic import BaseModel           # 用类定义请求体，自动做参数校验

# 下面三个是我们自己写的模块
from vector_store import VectorStore     # 向量检索
from synonyms import expand              # 同义词扩展
from evaluate import retrieve_hybrid     # 混合召回（复用评测脚本的实现）

ROOT = Path(__file__).resolve().parent
CORPUS = ROOT / 'data' / 'corpus.json'
INDEX = ROOT / 'data' / 'vectors.npz'
# 相似度绝对门槛：低于 0.30 基本就是乱命中了
# 注意它要配合后面的「领域过滤」和「相对优势」一起看，单独用不够
THRESHOLD = 0.30

# 创建 FastAPI 应用实例。访问 /docs 能看到自动生成的接口文档
app = FastAPI(title='宠物知识库 RAG 服务', version='1.0')

# --- 服务启动时执行一次的初始化 ---
# 这几行写在模块顶层，import app 的时候就会跑，只跑一次。
# 好处：每次请求不用重新读 477 条语料和向量，速度快。
ROWS = json.loads(CORPUS.read_text(encoding='utf-8'))
BY_ID = {r['id']: r for r in ROWS}   # 建 id->整行数据 的字典，按 id 取数据 O(1)
STORE = VectorStore.load(INDEX) if INDEX.exists() else None
if STORE is None:
    # 直接抛异常让服务启动失败，比带着空索引悄悄给出错误答案好
    raise RuntimeError('缺少向量索引，请先运行 python ingest.py')

# 初始化 BM25（供 retrieve_hybrid 复用）
import evaluate as _eval
_eval._STORE = STORE
try:
    from rank_bm25 import BM25Okapi
    _eval._BM25 = BM25Okapi([list(expand(r['question'] + (r.get('keywords') or ''))) for r in ROWS])
    _eval._BM_IDS = [r['id'] for r in ROWS]
except ImportError:
    _eval._BM25 = None


class ChatRequest(BaseModel):
    """请求体格式。FastAPI 会自动校验：
    query 必须是字符串、top_k 必须是整数，不合法直接返回 422。
    """
    query: str                 # 用户问题
    top_k: int = 3             # 返回几条结果，默认 3
    use_llm: bool = False      # 是否让大模型润色，默认不用


@app.get('/health')     # 装饰器：把函数绑定到 GET /health
def health():
    """健康检查。浏览器访问 http://127.0.0.1:8767/health 能看到状态。"""
    return {'status': 'ok', 'corpus_size': len(ROWS), 'indexed': STORE is not None}


@app.post('/search')
def search(req: ChatRequest):
    """纯检索：返回召回结果及相似度，用于调试和展示。"""
    # 第一步：混合召回，拿到前 top_k 条的 id
    ids = retrieve_hybrid(req.query, ROWS, k=req.top_k) or []
    # RRF 融合后只有排名没有相似度，所以另外取 Top-50 的向量相似度
    # 建一个 {id: 相似度} 的字典，方便按 id 查分数
    vec = STORE.query(expand(req.query), n_results=50)
    sim_map = dict(zip(vec['ids'][0], vec['distances'][0]))
    hits = []
    for rid in ids:
        r = BY_ID.get(rid, {})
        sim = round(float(sim_map.get(rid, 0.0)), 4)
        hits.append({
            'id': rid,
            'question': r.get('question', ''),
            'answer': r.get('answer', ''),
            'source': r.get('source', ''),
            'similarity': sim,
        })
    top_sim = max([h['similarity'] for h in hits], default=0)

    # --- 相对判定 ---
    # 光看绝对分数不够：任何问题在宠物语料里都能找到「相对最像」的一条。
    # 所以还要看 Top-1 是否明显领先于候选池的平均水平。
    # 踩坑：中位数要用「召回的 50 条候选池」，不能用全库 477 条——
    # 全库里大量商品条目相似度是 0，会把中位数拉到 0，判定就失效了。
    candidate_sims = sorted(float(x) for x in vec['distances'][0])
    median = candidate_sims[len(candidate_sims) // 2] if candidate_sims else 0
    margin = top_sim - median      # 领先幅度

    # --- 三级判定，全部满足才算命中 ---
    # 第 1 级：领域过滤。问"怎么写快速排序"根本没有宠物词，直接拒。
    #         这是实际调试发现的——只靠相似度阈值挡不住无关问题。
    from synonyms import SYNONYMS
    domain_terms = set(SYNONYMS.keys())   # 同义词词典里的口语词也算领域词
    # |= 是集合并集运算：把更多领域词加进去
    domain_terms |= {'宠物', '猫', '狗', '毛孩子', '订单', '客服', '退款', '发货', '券',
                     '发票', '商品', '会员', '店', '养', '宠', '幼', '成宠'}
    has_domain = any(t in req.query for t in domain_terms)   # 有一个就算通过

    # 第 2 级绝对分数 + 第 3 级相对优势
    hit = bool(hits) and has_domain and top_sim >= THRESHOLD and margin >= 0.12
    return {
        'query': req.query,
        'expanded': expand(req.query),
        'threshold': THRESHOLD,
        'top_similarity': round(top_sim, 4),
        'median_similarity': round(float(median), 4),
        'margin': round(float(margin), 4),
        'has_domain_term': has_domain,
        'hit': hit,
        'results': hits,
    }


@app.post('/agent')
def agent_endpoint(req: ChatRequest):
    """Agent 工具调用：模型决定调哪个工具，执行后回填并生成回答。
    返回完整调用轨迹（步骤、参数、结果、耗时）供审计与演示。
    """
    from agent import run_agent
    return run_agent(req.query)


@app.post('/lc-chat')
def lc_chat(req: ChatRequest):
    """LangChain A 档适配接口：只借 ChatPromptTemplate 与 @tool，不改主链路。

    这里的 import 故意写在函数里面（懒加载），有两个原因：
      1. langchain_adapter.py 顶层 import app，若在这里顶层 import 会形成循环导入；
      2. 没装 langchain-core 时，/chat /search /agent 仍然能正常提供服务。
    """
    from langchain_adapter import run_langchain
    return run_langchain(req.query)


@app.post('/chat')
def chat(req: ChatRequest):
    """RAG 问答：检索命中则基于标准答案回答；未命中则兜底。"""
    # 复用 /search 的判定逻辑，不重复写一遍检索代码
    s = search(req)
    if not s['hit'] or not s['results']:
        # 兜底：宁可说不知道，也不让模型编造（宠物用药编错了要出事）
        return {
            'answer': '抱歉，资料中未找到相关内容。你可以换个问法，或联系人工客服。',
            'mode': 'fallback',        # 标明这是兜底回答，方便前端区分
            'source': None,
            'results': s['results'],
        }

    # 命中了：直接用知识库的标准答案（保证不编造）
    top = s['results'][0]
    answer = top['answer']

    # 可选：如果请求要求用大模型、且配了 Key，就让模型把答案说得更自然
    # os.getenv 读不到环境变量时返回 None，不配也能正常跑
    key = os.getenv('LLM_API_KEY')
    if req.use_llm and key:
        answer = _llm_rewrite(req.query, top, key)

    return {
        'answer': answer,
        'mode': 'llm' if (req.use_llm and key) else 'knowledge',
        'source': {'id': top['id'], 'question': top['question'], 'source': top['source']},
        'similarity': top['similarity'],
        'results': s['results'],
    }


def _llm_rewrite(query, top, key):
    """用大模型润色答案，但材料只给知识库内容——这本身就是防幻觉手段。

    函数开头下划线表示「内部函数」，不是对外接口。
    """
    import urllib.request    # Python 自带的 HTTP 客户端，不用装 requests
    # getenv 第二个参数是默认值：没配置就用 DeepSeek 的公开地址
    base = os.getenv('LLM_BASE_URL', 'https://api.deepseek.com/v1/chat/completions')
    model = os.getenv('LLM_MODEL', 'deepseek-chat')
    prompt = (
        '你是萌宠优选客服。请基于以下知识库内容回答用户问题，不要编造。\n'
        f'知识库：{top["answer"]}\n用户问题：{query}\n'
        '要求：口语化、不超过120字、不添加知识库没有的信息。'
    )
    body = json.dumps({
        'model': model,
        'messages': [{'role': 'system', 'content': prompt},
                     {'role': 'user', 'content': query}],
        'temperature': 0.2,
    }).encode('utf-8')
    req = urllib.request.Request(
        base, data=body,
        headers={'Content-Type': 'application/json', 'Authorization': f'Bearer {key}'},
    )
    try:
        # timeout=20 必须有：网络卡住时不能让请求一直挂着
        with urllib.request.urlopen(req, timeout=20) as resp:
            data = json.loads(resp.read())
            # OpenAI 兼容协议的返回结构：choices[0].message.content
            return data['choices'][0]['message']['content']
    except Exception as e:
        # 降级：模型挂了就返回原始知识库答案，服务不中断
        return top['answer'] + f'\n[模型调用失败，已降级为标准答案: {type(e).__name__}]'


if __name__ == '__main__':
    import uvicorn
    uvicorn.run(app, host='127.0.0.1', port=8767)
