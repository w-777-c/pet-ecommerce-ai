# -*- coding: utf-8 -*-
"""阶段4：Function Calling Agent（ReAct 循环）。

流程：用户问题 -> 模型决定调工具 -> 执行工具 -> 结果回填 -> 继续推理 -> 最终回答

两种模式：
  1. 有 LLM_API_KEY：真 Function Calling，模型输出 tool_calls，按 OpenAI 协议执行
  2. 无 Key：规则路由（intent -> tool），保证离线可演示完整 Agent 循环

约束（对应 PRD R5-3 / R5-4）：
  - 单轮最多 MAX_STEPS=3 次工具调用，超过则终止并说明
  - 每次调用记录工具名、参数、结果、耗时到审计日志
"""
import json
import os
import re           # 正则：规则路由里匹配用户意图
import time
import urllib.request
from pathlib import Path

from tools import TOOL_DEFINITIONS, call_tool

ROOT = Path(__file__).resolve().parent
AUDIT_LOG = ROOT / 'data' / 'tool_audit.jsonl'   # 审计日志（JSONL 格式）
# 最多调用 3 轮工具。防止模型陷入死循环，也防止烧掉太多 token
MAX_STEPS = 3


def _audit(query, step, name, args, result, elapsed_ms):
    """记录每一次工具调用，写入 JSONL（每行一个 JSON 对象）。

    JSONL 的好处：可以一直往后面追加，不用每次重写整个文件。
    面试讲「可追溯」的时候，指的就是这个日志。
    """
    AUDIT_LOG.parent.mkdir(parents=True, exist_ok=True)
    rec = {
        'ts': time.strftime('%Y-%m-%d %H:%M:%S'),   # 时间戳
        'query': query,          # 原始问题
        'step': step,            # 第几轮
        'tool': name,            # 调了哪个工具
        'arguments': args,       # 传了什么参数
        'result_summary': str(result)[:200],   # 结果摘要，截短免得日志爆炸
        'elapsed_ms': round(elapsed_ms, 1),    # 耗时
    }
    # 'a' = append 追加模式；不是 'w'（会覆盖）
    with AUDIT_LOG.open('a', encoding='utf-8') as f:
        f.write(json.dumps(rec, ensure_ascii=False) + '\n')


def _llm(messages, tools=True):
    """调用大模型，返回它的消息（里面可能带着 tool_calls）。

    messages 是对话历史列表，每条有 role（system/user/assistant/tool）和 content。
    这就是 Function Calling 的核心：模型不直接回答，而是说「我要调 xx 工具」。
    """
    key = os.getenv('LLM_API_KEY')
    base = os.getenv('LLM_BASE_URL', 'https://api.deepseek.com/v1/chat/completions')
    model = os.getenv('LLM_MODEL', 'deepseek-chat')
    # temperature=0.2：越低越稳定，工具调用场景不希望模型太有创造性
    body = {'model': model, 'messages': messages, 'temperature': 0.2}
    if tools:
        body['tools'] = TOOL_DEFINITIONS       # 把可用工具清单告诉模型
        body['tool_choice'] = 'auto'           # 让模型自己决定调不调
    req = urllib.request.Request(
        base, data=json.dumps(body).encode('utf-8'),
        headers={'Content-Type': 'application/json', 'Authorization': f'Bearer {key}'},
    )
    with urllib.request.urlopen(req, timeout=30) as resp:
        return json.loads(resp.read())['choices'][0]['message']


# ---------- 无 Key 的规则路由（保证离线可演示） ----------
def _rule_route(query):
    """没有 API Key 时的降级方案：用关键词规则代替模型做「调哪个工具」的决策。

    注意顺序：订单关键词最明确，放最前面优先判断；
    都不命中就当作知识类问题，走 RAG 检索。
    返回的是「工具调用请求」的列表，格式故意和模型的 tool_calls 保持一致。
    """
    q = query
    # re.search 只要任意一处匹配就返回真；| 表示「或」
    # 订单类问题优先（有明确订单意图）
    if re.search(r'订单|物流|发货|快递|收到货|下单|买了|退款到', q):
        return [{'name': 'query_order', 'arguments': {}}]
    # 商品/选品/价格类
    if re.search(r'推荐|买哪|哪款|多少钱|价格|猫粮|狗粮|尿垫|零食|商品|性价比|便宜', q):
        # 从问题里抠出具体品类词当 keyword，找不到就传空串（查全部）
        kw = ''
        for k in ['猫粮', '狗粮', '犬粮', '尿垫', '零食', '湿巾', '玩具', '推车']:
            if k in q:
                kw = k
                break              # 找到第一个就够了
        return [{'name': 'search_products', 'arguments': {'keyword': kw, 'limit': 3}}]
    # 都不命中 -> 知识/政策类，交给 RAG
    return [{'name': 'search_knowledge', 'arguments': {'query': q}}]


def _rule_final(query, steps):
    """无 Key 时，把工具返回的字典「翻译」成人能读的回答。

    真 Function Calling 模式下，这步由大模型完成；
    这里用 if-else 手写，所以回答格式比较固定——这是降级方案的代价。
    """
    parts = []       # 收集每一轮工具结果的文字版
    for s in steps:
        r = s['result']
        tool = s['tool']
        if tool == 'search_products':
            items = r.get('items', [])
            if items:
                lines = [f"- {i['name']}（{i['spec']}）¥{i['price']}，库存 {i['stock']}" for i in items]
                parts.append('为你找到这些商品：\n' + '\n'.join(lines))
            else:
                parts.append('暂时没找到匹配的商品，换个关键词试试。')
        elif tool == 'query_order':
            items = r.get('items', [])
            if items:
                o = items[0]
                parts.append(f"订单 {o['order_id']} 状态：{o['status']}，金额 ¥{o['amount']}。\n商品：{o['items']}")
        elif tool == 'search_knowledge':
            if r.get('hit'):
                items = r.get('items', [])
                if items:
                    parts.append(items[0]['answer'])
            else:
                parts.append('资料里没找到相关内容，建议换个问法或咨询人工客服。')
    return '\n\n'.join(parts) if parts else '抱歉，暂时无法回答这个问题。'


def run_agent(query):
    """Agent 主入口：决定模式 -> 跑循环 -> 返回答案和完整轨迹。

    「轨迹」指每一步做了什么，面试演示时把 steps 展开给人看，
    就能直观说明「这不是一次性调 API，而是有决策过程的」。
    """
    steps = []
    # 有没有 Key 决定走哪条路：有 Key 让模型决策，没 Key 用规则兜底
    mode = 'function-calling' if os.getenv('LLM_API_KEY') else 'rule-based'

    if mode == 'rule-based':
        # --- 降级模式：规则路由 ---
        calls = _rule_route(query)
        # enumerate(..., 1) 让编号从 1 开始，日志里看着自然
        for i, c in enumerate(calls, 1):
            if i > MAX_STEPS:     # 硬上限，防止无限循环
                break
            t0 = time.time()
            result = call_tool(c['name'], c['arguments'])   # 真正执行工具
            dt = (time.time() - t0) * 1000                  # 秒转毫秒
            _audit(query, i, c['name'], c['arguments'], result, dt)  # 记一笔
            # 把这一步完整记录下来，最后一起返回给前端展示
            steps.append({'step': i, 'tool': c['name'], 'arguments': c['arguments'],
                          'result': result, 'elapsed_ms': round(dt, 1)})
        return {
            'answer': _rule_final(query, steps),
            'mode': mode,
            'steps': steps,
            'stop_reason': 'completed' if steps else 'no_tool',
        }

    # --- 真 Function Calling 循环 ---
    # messages 是对话历史。system 消息定规矩，user 消息是问题。
    messages = [
        {'role': 'system', 'content': '你是萌宠优选助手。需要查数据时调用工具，不要编造。数据类问题必须调用工具。'},
        {'role': 'user', 'content': query},
    ]
    stop_reason = 'completed'
    # 最多循环 MAX_STEPS 轮，每轮：问模型 -> 执行工具 -> 结果塞回对话
    for i in range(1, MAX_STEPS + 1):
        msg = _llm(messages, tools=True)   # 带着工具清单问模型
        calls = msg.get('tool_calls') or []
        if not calls:
            # 模型决定不再调工具了，直接给出最终回答
            return {'answer': msg.get('content', ''), 'mode': mode,
                    'steps': steps, 'stop_reason': 'model_final'}
        messages.append(msg)   # 把模型的「我要调工具」这条也记进历史
        for c in calls:
            name = c['function']['name']
            # 模型给的参数是 JSON 字符串，要 json.loads 转成字典
            args = json.loads(c['function'].get('arguments') or '{}')
            t0 = time.time()
            result = call_tool(name, args)
            dt = (time.time() - t0) * 1000
            _audit(query, i, name, args, result, dt)
            steps.append({'step': i, 'tool': name, 'arguments': args,
                          'result': result, 'elapsed_ms': round(dt, 1)})
            # 关键一步：把工具结果作为 role=tool 的消息塞回对话历史，
            # 模型下一轮才能看到结果并据此回答。tool_call_id 用来对上是哪次调用。
            messages.append({'role': 'tool', 'tool_call_id': c['id'],
                             'content': json.dumps(result, ensure_ascii=False)})
        if i == MAX_STEPS:
            # 轮次用完了，标记原因，别假装正常结束
            stop_reason = 'max_steps_reached'
            break
    # 循环结束后再问一次模型，让它基于所有工具结果给出总结
    final = _llm(messages, tools=False).get('content', '')
    return {'answer': final, 'mode': mode, 'steps': steps, 'stop_reason': stop_reason}


if __name__ == '__main__':
    import sys
    q = sys.argv[1] if len(sys.argv) > 1 else '推荐几款猫粮'
    print(json.dumps(run_agent(q), ensure_ascii=False, indent=2))
