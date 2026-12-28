# -*- coding: utf-8 -*-
"""LangChain 轻量适配层（A 档接入）。

设计原则：只借 LangChain 的标准抽象，不推翻已验证的自研链路。

用到了 langchain_core 的什么：
  1. ChatPromptTemplate —— 统一管理 system/human 提示词模板
  2. @tool 装饰器       —— 把现有业务函数包装成 LangChain Tool
                          自动生成 name / description / args_schema
  3. Tool.invoke()      —— 通过 LangChain 的标准调用协议执行工具

没动什么：
  - vector_store.py / evaluate.py / app.py 原有检索与三级判定逻辑
  - 83.3% -> 100% 的评测结果
  - /chat /search /agent 三个原有接口

为什么这样写（而不是全量迁移到 LangChain/LangGraph）：
  1. 风险隔离：新文件独立，出错不影响已跑通的主链路
  2. 可验证：评测数字、接口行为完全不变，随时可回退
  3. 面试可讲：真实使用了 LangChain 的核心组件，且能说清「为什么只接这一层」
  4. 离线可跑：不依赖外部模型 API Key，用规则路由代替模型做工具决策

版本：langchain-core 1.x（注意 1.x 与 0.2/0.3 的 API 差异很大）
"""
import json

from langchain_core.prompts import ChatPromptTemplate
from langchain_core.tools import tool

# 复用已有的业务函数，不重复实现检索与工具逻辑
import app
import tools as biz_tools
from agent import _rule_route

# ------------------------------------------------------------------
# 1) 提示词模板：LangChain 的 ChatPromptTemplate
# ------------------------------------------------------------------
# 好处：提示词和代码分离，改话术不用改逻辑；格式由框架校验，
#       不会出现「忘了传某个变量」的低级错误。
# 注意：system 文本里不要出现花括号，否则会被误认成模板变量。
PROMPT = ChatPromptTemplate.from_messages([
    ('system',
     '你是萌宠优选助手。回答必须基于工具返回的真实数据，不要编造。'
     '涉及宠物疾病或用药时，提示咨询宠物兽医。'),
    ('human', '{query}'),
])


# ------------------------------------------------------------------
# 2) 工具定义：@tool 装饰器
# ------------------------------------------------------------------
# @tool 会自动从函数名、docstring 和类型注解生成：
#   name / description / args_schema（Pydantic 模型，带参数校验）
# 这正是 LangChain 相对「手写字典」的价值——工具描述规范化、参数自动校验。
@tool
def lc_search_products(keyword: str, limit: int = 3) -> str:
    """按关键词查询在售商品，返回名称、规格、价格与库存。"""
    r = biz_tools.search_products(keyword=keyword, limit=limit)
    return json.dumps(r, ensure_ascii=False)


@tool
def lc_query_order(order_id: str = '') -> str:
    """查询订单状态与商品明细；不传订单号时返回最近一笔订单。"""
    r = biz_tools.query_order(order_id=order_id)
    return json.dumps(r, ensure_ascii=False)


@tool
def lc_search_knowledge(query: str) -> str:
    """从宠物知识库与客服政策中检索答案，返回带出处的条目。"""
    r = biz_tools.search_knowledge(query=query)
    return json.dumps(r, ensure_ascii=False)


# LangChain Tool 列表。每个对象都有 .name / .description / .args_schema
LC_TOOLS = [lc_search_products, lc_query_order, lc_search_knowledge]
LC_TOOL_MAP = {t.name: t for t in LC_TOOLS}


def _format_tool_result(name, raw):
    """把 LangChain Tool 返回的 JSON 字符串整理成可读回答。"""
    r = json.loads(raw)
    if name == 'lc_search_products':
        items = r.get('items', [])
        if items:
            lines = [f"- {i['name']}（{i['spec']}）¥{i['price']}，库存 {i['stock']}" for i in items]
            return '为你找到这些商品：\n' + '\n'.join(lines)
        return '暂时没找到匹配的商品，换个关键词试试。'
    if name == 'lc_query_order':
        items = r.get('items', [])
        if items:
            o = items[0]
            return f"订单 {o['order_id']} 状态：{o['status']}，金额 ¥{o['amount']}。\n商品：{o['items']}"
        return '没查到对应订单，请确认订单号。'
    if name == 'lc_search_knowledge':
        if r.get('hit') and r.get('items'):
            return r['items'][0]['answer']
        return '资料里没找到相关内容，建议换个问法或咨询人工客服。'
    return raw


def run_langchain(query):
    """走一遍 LangChain 适配链路，返回答案与完整轨迹。

    流程：
      1. ChatPromptTemplate 组装标准消息（system + human）
      2. 用规则路由决定调哪个 Tool（无 Key 时的决策替代）
      3. 通过 Tool.invoke() 执行，LangChain 自动做参数校验
      4. 把 Tool 返回结果格式化成回答
    """
    # 第 1 步：LangChain 模板生成消息列表
    messages = PROMPT.format_messages(query=query)

    # 第 2 步：决定调用哪个工具。
    # 这里复用 agent._rule_route 返回的业务工具名，映射到 LangChain Tool 名
    biz_calls = _rule_route(query)
    name_map = {
        'search_products': 'lc_search_products',
        'query_order': 'lc_query_order',
        'search_knowledge': 'lc_search_knowledge',
    }

    steps = []
    answers = []
    for c in biz_calls:
        lc_name = name_map.get(c['name'])
        lc_tool = LC_TOOL_MAP.get(lc_name)
        if not lc_tool:
            continue
        # 第 3 步：标准 Tool.invoke() 调用，参数由 args_schema 校验
        raw = lc_tool.invoke(c['arguments'])
        steps.append({
            'tool': lc_name,
            'description': lc_tool.description,
            'arguments': c['arguments'],
            'args_schema': str(lc_tool.args_schema.model_json_schema()),
            'result': json.loads(raw),
        })
        answers.append(_format_tool_result(lc_name, raw))

    return {
        'answer': '\n\n'.join(answers) if answers else '抱歉，暂时无法回答这个问题。',
        'mode': 'langchain-core-adapter',
        'prompt_messages': [{'role': m.type, 'content': m.content} for m in messages],
        'available_tools': [
            {'name': t.name, 'description': t.description} for t in LC_TOOLS
        ],
        'steps': steps,
    }


if __name__ == '__main__':
    import sys
    q = sys.argv[1] if len(sys.argv) > 1 else '推荐几款猫粮'
    print(json.dumps(run_langchain(q), ensure_ascii=False, indent=2))
