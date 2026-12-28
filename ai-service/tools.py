# -*- coding: utf-8 -*-
"""Agent 工具集：查商品 / 查订单 / 查知识库。

每个工具返回结构化 dict，供 Agent 回填到上下文。
数据来自 cloud_seed 真实业务数据，不改动原文件。
"""
import json
from pathlib import Path

ROOT = Path(__file__).resolve().parent
SEED = ROOT.parent / 'cloud_seed'   # 原项目的数据目录，只读

# --- 工具定义 ---
# 这段是 OpenAI Function Calling 的标准格式，模型读 description 来决定
# 「这个问题该调哪个工具」。description 写得好不好，直接决定 Agent 准不准。
# 注意：name、description、parameters 这几个键名是协议规定的，不能改。
TOOL_DEFINITIONS = [
    {
        'type': 'function',
        'function': {
            'name': 'search_products',
            'description': '按关键词查询在售商品，返回名称、规格、价格、库存。用于选品、比价、推荐。',
            'parameters': {
                'type': 'object',
                'properties': {
                    'keyword': {'type': 'string', 'description': '商品名称或品类关键词，如「猫粮」「尿垫」'},
                    'limit': {'type': 'integer', 'description': '返回条数，默认 3'},
                },
                'required': ['keyword'],
            },
        },
    },
    {
        'type': 'function',
        'function': {
            'name': 'query_order',
            'description': '查询订单状态与商品明细。需要订单号；没有订单号时返回用户最近订单。',
            'parameters': {
                'type': 'object',
                'properties': {
                    'order_id': {'type': 'string', 'description': '订单号，如 MB20261113019，可为空'},
                },
                'required': [],
            },
        },
    },
    {
        'type': 'function',
        'function': {
            'name': 'search_knowledge',
            'description': '检索养宠知识库与客服政策，回答饲养、健康、退换货等问题。',
            'parameters': {
                'type': 'object',
                'properties': {
                    'query': {'type': 'string', 'description': '用户问题原文'},
                },
                'required': ['query'],
            },
        },
    },
]

# 数据缓存：JSON 文件读一次进内存就行，别每次调工具都读磁盘
_CACHE = {}


def _load(name):
    """读 cloud_seed 下的 JSON，带缓存。"""
    if name not in _CACHE:    # 不在缓存里才去读文件
        p = SEED / name
        _CACHE[name] = json.loads(p.read_text(encoding='utf-8')) if p.exists() else []
    return _CACHE[name]


def search_products(keyword='', limit=3, **kwargs):
    """工具1：查商品。模型传 keyword 进来，返回商品列表。

    **kwargs 的作用是「吃掉」模型可能多传的未知参数，防止报错。
    """
    rows = _load('spxx.json')
    # 列表推导式：在商品名(spmc)/分类(fl)/品牌(ppmc)里找关键词
    hits = [r for r in rows if keyword in (r.get('spmc', '') + r.get('fl', '') + r.get('ppmc', ''))]
    if not hits:
        # 精确匹配没有，就宽松匹配：关键词里任意一个字出现就算
        # 这是为了让"猫粮"这类词在名字里略有出入时也能找到东西
        hits = [r for r in rows if any(c in (r.get('spmc', '') + r.get('fl', '')) for c in keyword)]
    # 字段改名：原始缩写(spid/spmc)转成好懂的名字(id/name/price)
    out = [{
        'spid': r.get('spid'),
        'name': r.get('spmc'),
        'spec': r.get('gg'),
        'price': r.get('jg'),
        'stock': r.get('kc'),
        'category': r.get('fl'),
    } for r in hits[:limit]]     # 切片 [:limit] 限制返回条数
    # 统一返回结构：tool / 输入参数 / 条数 / 数据，方便 Agent 记录审计
    return {'tool': 'search_products', 'keyword': keyword, 'count': len(out), 'items': out}


def query_order(order_id='', **kwargs):
    """工具2：查订单。不传订单号时返回最近一笔（演示用）。

    真实系统这里必须做用户鉴权，不然能查到别人的订单——
    演示项目省略了，面试被问到要主动说明。
    """
    rows = _load('ddb.json')
    if order_id:
        # 用 in 而不是 ==：订单号可能只输入了一部分
        hits = [r for r in rows if order_id in r.get('ddbh', '')]
    else:
        hits = rows[:1]  # 没给单号就取第一条当「最近订单」
    out = [{
        'order_id': r.get('ddbh'),
        'status': r.get('ddzt'),
        'amount': r.get('je'),
        'items': r.get('spmx'),
        'date': r.get('xdrq'),
        'address': r.get('shdz'),
    } for r in hits]
    return {'tool': 'query_order', 'order_id': order_id or '(最近订单)',
            'count': len(out), 'items': out}


def search_knowledge(query='', **kwargs):
    """工具3：查知识库。直接复用 app.py 的检索接口，不重复造轮子。

    import 写在函数内部（而不是文件顶部）是为了避免循环导入：
    app.py 会 import agent.py，agent.py 又 import tools.py，
    如果 tools.py 顶部再 import app 就绕成环了。
    """
    # 复用 app.py 的检索链路，避免重复实现
    import app
    r = app.search(app.ChatRequest(query=query, top_k=3))
    hits = [{
        'id': h['id'],
        'question': h['question'],
        'answer': h['answer'][:160],   # 截断到160字，避免上下文太长
        'source': h['source'],         # 出处，回答时要带上
        'similarity': h['similarity'],
    } for h in r['results']]
    return {'tool': 'search_knowledge', 'query': query, 'hit': r['hit'],
            'count': len(hits), 'items': hits}


# 工具名 -> 真实函数 的映射表。
# 模型返回的是字符串（比如 "search_products"），靠这张表找到该调哪个函数
TOOL_MAP = {
    'search_products': search_products,
    'query_order': query_order,
    'search_knowledge': search_knowledge,
}


def call_tool(name, arguments):
    """Agent 的统一调用入口：给工具名和参数字典，执行对应函数。

    这里统一做异常处理很重要——一个工具出错不能让整个 Agent 崩掉，
    而是把错误当结果返回给模型，让它自己决定下一步。
    """
    fn = TOOL_MAP.get(name)
    if not fn:
        return {'tool': name, 'error': f'未知工具: {name}'}
    try:
        # ** 是「字典解包」：{'keyword':'猫粮'} 变成 keyword='猫粮'
        return fn(**(arguments or {}))
    except Exception as e:
        # 把异常转成普通结果返回，Agent 循环可以继续
        return {'tool': name, 'error': f'{type(e).__name__}: {e}'}


if __name__ == '__main__':
    print(json.dumps(search_products('猫粮'), ensure_ascii=False, indent=2))
    print(json.dumps(query_order(), ensure_ascii=False, indent=2))
