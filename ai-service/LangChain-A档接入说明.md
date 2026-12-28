# LangChain A 档接入说明 · 为什么这样写、这样写有什么好处

> 一句话：**我只借了 LangChain 里最标准、最稳的两个零件（提示词模板 + 工具装饰器），没有把已经跑通的检索链路推翻重来。**

---

## 一、先说清楚：到底接了什么，没接什么

| 项目 | 状态 | 具体位置 |
|---|---|---|
| `ChatPromptTemplate` | ✅ 用了 | `langchain_adapter.py` 的 `PROMPT` |
| `@tool` 装饰器 | ✅ 用了 | `lc_search_products` / `lc_query_order` / `lc_search_knowledge` |
| `Tool.invoke()` 标准调用 | ✅ 用了 | `run_langchain()` 第 132 行 |
| `Tool.args_schema` 参数校验 | ✅ 用了 | 自动由类型注解生成，响应里能看到 |
| `/lc-chat` 接口 | ✅ 新增 | `app.py` |
| 自研向量引擎 `vector_store.py` | ❌ 没动 | 83.3% → 100% 的评测数字不受影响 |
| `evaluate.py` / `synonyms.py` / `ingest.py` | ❌ 没动 | 主链路一行未改 |
| `/chat` `/search` `/agent` | ❌ 没动 | 原有接口行为完全不变 |
| LangGraph / LlamaIndex / `create_agent` | ❌ 没用 | 面试时不说用过 |

版本说明：装的是 `langchain-core 1.9.7`。**1.x 和网上常见的 0.2 / 0.3 教程 API 差别很大**，别照抄旧博客里的 `AgentExecutor`、`initialize_agent` 之类写法。

---

## 二、为什么这么写（四个真实理由）

### 1. 不想为了「用框架」而把好东西拆掉

我的检索链路是花时间一点点调出来的：同义词两侧扩展、向量 + BM25 混合、RRF 融合、三级命中判定。这堆东西已经用 12 条标注集验证过，从 83.3% 提到 100%。

如果为了「全链路 LangChain」把 `vector_store.py` 换成 LangChain 的 VectorStore 抽象、把评测脚本也重写一遍，等于把自己最有说服力的证据推倒重建，**收益几乎为零，风险全在自己身上**。

所以我的原则是：**框架用来对齐标准，不用来替换已验证的核心。**

### 2. 风险隔离：新文件独立，坏了也不影响主链路

`langchain_adapter.py` 是一个单独的文件，`/lc-chat` 是单独的新接口。

有个细节值得说：`/lc-chat` 里 `from langchain_adapter import run_langchain` 故意写在函数体内，而不是文件顶部。原因是 `langchain_adapter.py` 顶层会 `import app`，两边都顶层导入就成循环导入了；而且万一没装 `langchain-core`，`/chat`、`/search`、`/agent` 照样能正常跑。

这种「懒加载 + 独立适配层」的写法，是很常见的工程保护手段。

### 3. 面试能讲清楚「为什么只接这一层」

面试官问「你用 LangChain 做了什么」，最忌讳两种回答：
- 只报名字说「用了 LangChain」，一追细节就露馅；
- 硬吹「全链路基于 LangChain 搭建」，但代码里其实不是。

A 档的好处是**每一句都经得起翻代码**：
- `ChatPromptTemplate` 把 system / human 提示词从代码里拿出来统一管理，改话术不用改逻辑，格式由框架校验；
- `@tool` 从函数签名和 docstring 自动生成 `name`、`description`、`args_schema`，比手写工具字典规范得多，参数还能自动校验；
- `Tool.invoke()` 走的是 LangChain 的标准工具调用协议，将来要换成真的大模型 Function Calling，工具这一层不用重写。

### 4. 离线可跑，不靠 API Key 也能演示

`run_langchain()` 里负责「决定调哪个工具」的，是复用 `agent._rule_route()` 的规则路由。所以没有 `LLM_API_KEY` 也能完整演示「提示词组装 → 工具选择 → 工具调用 → 结果格式化」这条链路。

等以后接上真模型，只需要把决策那一步换成模型输出，**提示词和工具定义都不用动**——这正是标准化抽象带来的价值。

---

## 三、这样写的好处（对着 JD 说）

| 好处 | 具体体现 | 对应 JD |
|---|---|---|
| **风险可控** | 原项目、原服务、评测数字零改动，随时可回退 | 工程稳健性 |
| **概念落地** | 真的用了提示词模板和工具抽象，不是纸上谈兵 | D1 / 大模型应用开发 |
| **可验证** | `/lc-chat` 响应里直接返回 `prompt_messages`、`available_tools`、`args_schema`、`steps` | D3 / 效果验证 |
| **可迁移** | 工具层符合 LangChain 标准，换模型或升级编排框架成本低 | A1 / 了解 Agent 框架 |
| **诚实边界** | 明确没用 LangGraph / LlamaIndex，被追问不慌 | 全部 |

---

## 四、怎么调用

```bash
curl -X POST http://127.0.0.1:8767/lc-chat \
  -H "Content-Type: application/json" \
  -d '{"query":"推荐几款猫粮"}'
```

返回示例（节选）：

```json
{
  "answer": "为你找到这些商品：\n- ...",
  "mode": "langchain-core-adapter",
  "prompt_messages": [
    {"role": "system", "content": "你是萌宠优选助手。回答必须基于工具返回的真实数据，不要编造。..."},
    {"role": "human", "content": "推荐几款猫粮"}
  ],
  "available_tools": [
    {"name": "lc_search_products", "description": "按关键词查询在售商品，返回名称、规格、价格与库存。"},
    {"name": "lc_query_order", "description": "查询订单状态与商品明细；不传订单号时返回最近一笔订单。"},
    {"name": "lc_search_knowledge", "description": "从宠物知识库与客服政策中检索答案，返回带出处的条目。"}
  ],
  "steps": [ ... ]
}
```

也可以在命令行单独跑：

```bash
python langchain_adapter.py "推荐几款猫粮"
```

---

## 五、面试怎么讲（说人话版）

> 「我了解过 LangChain，实际在项目里做了个轻量的接入。我没有把整套检索推翻重来，因为那套已经验证过效果了。我只用了 `langchain-core` 里两个最标准的抽象：一个是 `ChatPromptTemplate`，把提示词管起来；一个是 `@tool`，把已有的查商品、查订单、查知识库三个函数包装成标准工具，参数校验和描述都由框架自动生成。单独加了个 `/lc-chat` 接口跑这条链路，原来的接口和评测结果一点没动。
>
> 这么写主要是稳：新东西独立在一个文件里，随时能撤；同时简历上写的 LangChain 是真的落到代码里的，不是只听过名字。LangGraph 和 LlamaIndex 我了解是做什么的，但这个项目规模还用不上，就没硬塞。」

**别这么说**：
- ❌「我基于 LangChain 搭建了完整的 RAG 和 Agent 系统」——会被一问就穿。
- ❌「我用了 LangGraph 编排多智能体」——没用就是没用。

---

## 六、以后想升级怎么走

1. **B 档**：用 `langchain_core` 的 `BaseChatModel` 接真模型，让模型自己决定调哪个 `lc_*` 工具，替换掉现在的规则路由；
2. **C 档**：引入 LangGraph 做多步状态机，把写操作（下单、退款）加人工确认节点；
3. 检索层可以换真 embedding + 向量库，但 `tools.py` 和 `langchain_adapter.py` 的业务接口基本不用变。

这也是 A 档选得值的地方：**路留着，但现在不欠技术债。**
