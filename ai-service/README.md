# ai-service · 宠物知识库 RAG 服务（阶段 1–4 + LangChain A 档）

这是为「AI 应用开发实习生」面试准备的可运行项目，全部代码在 `宠物电商/ai-service/` 下，**不改动原电商项目的任何文件**。

## 三步跑起来

```bash
cd 宠物电商/ai-service
pip install -r requirements.txt       # 已装可跳过
python export_corpus.py               # 阶段1：导出 477 条语料
python ingest.py                      # 阶段2：建向量索引
python evaluate.py --hybrid           # 阶段3：跑新旧方法对照
python agent.py "推荐几款猫粮"         # 阶段4：演示 Agent 工具调用
python langchain_adapter.py "推荐几款猫粮"  # LangChain A 档适配演示
python -m uvicorn app:app --port 8767 # 启动服务
```

打开 `http://127.0.0.1:8767/docs` 可看到 Swagger 接口文档。

## 实测结果（真实跑出来的数字）

| 指标 | 数值 |
|---|---|
| 语料规模 | 477 条（养宠知识 336 + 客服 41 + 商品 100） |
| 旧方法（字符覆盖度）Recall@5 | **83.3%** |
| 新方法（向量 + BM25 混合）Recall@5 | **100%**（+16.7 个百分点） |
| 向量维度 | 512（字符 bigram + TF-IDF 哈希） |
| 检索延迟 | 本地毫秒级 |

## 目录说明

| 文件 | 作用 | 对应 PRD |
|---|---|---|
| `export_corpus.py` | 从 cloud_seed 导出统一语料，不改原文件 | 阶段1 |
| `vector_store.py` | 纯 NumPy 向量引擎（ TF-IDF + 特征哈希），接口对齐 Chroma | R3-2 / R4 |
| `synonyms.py` | 宠物领域同义词词典（浅语义增强） | R3 增强 |
| `ingest.py` | 建索引 + 自检 | R3-2 |
| `evaluate.py` | 新旧方法 Recall@5 对照 | D3-2 |
| `app.py` | FastAPI 服务，`/chat` `/search` `/agent` `/lc-chat` `/health` | D2 / R3-6 |
| `tools.py` | 三个工具（查商品/查订单/查知识库）+ Function Calling 定义 | R5-1 |
| `agent.py` | ReAct 循环，最多 3 轮，调用审计 | R5-2 / R5-3 / R5-4 |
| `langchain_adapter.py` | LangChain A 档适配：`ChatPromptTemplate` + `@tool` | A1（了解框架） |
| `LangChain-A档接入说明.md` | 为什么只接这一层、好处、面试话术与升级路径 | A1 |
| `data/tool_audit.jsonl` | 工具调用审计日志（运行时追加） | R5-4 |
| `面试问答稿-RAG与Agent.md` | 面试直接背的问答稿，含追问速答 | 全部 |
| `data/corpus.json` | 477 条语料 | — |
| `data/eval_set.json` | 12 条语义改写标注集 | D3-1 |
| `data/vectors.npz` | 向量索引（可重建） | — |

## 三级判定逻辑（面试重点）

`/chat` 的命中判定不是简单阈值，而是三级：

1. **领域过滤**：查询必须含宠物/交易领域词，否则兜底（拒绝回答领域外问题）
2. **绝对分数**：Top-1 相似度 ≥ 0.30
3. **相对优势**：Top-1 比候选池中位数高 ≥ 0.12

未命中时返回"资料中未找到"，**不让模型编造**（对应 PRD 的 R3-6）。

实测：
- 「狗狗拉稀了要紧吗」→ 命中腹泻知识（口语与术语字面不同，靠同义词增强）
- 「优惠券能叠加使用吗」→ 命中平台券规则（相似度 0.68）
- 「如何用Python写快速排序」→ 兜底（领域外）

## 接口示例

```bash
curl -X POST http://127.0.0.1:8767/chat \
  -H "Content-Type: application/json" \
  -d '{"query":"狗狗拉稀了要紧吗","top_k":3}'
```

返回含 `answer`、`mode`（knowledge / fallback / llm）、`source`（出处）、`results`（Top-K 及相似度）。

## Agent 接口示例（阶段4）

```bash
curl -X POST http://127.0.0.1:8767/agent \
  -H "Content-Type: application/json" \
  -d '{"query":"推荐几款猫粮"}'
```

返回 `answer`、`mode`（function-calling / rule-based）、`steps`（每步的工具名、参数、结果、耗时）、`stop_reason`。

三个工具：`search_products`（查商品）、`query_order`（查订单）、`search_knowledge`（查知识库）。
无 API Key 时用规则路由模拟模型决策，保证离线可演示；有 Key 时走真 Function Calling。
单轮最多 3 次工具调用，超限返回 `max_steps_reached`。

## LangChain A 档接口示例

```bash
curl -X POST http://127.0.0.1:8767/lc-chat \
  -H "Content-Type: application/json" \
  -d '{"query":"推荐几款猫粮"}'
```

只借 `langchain-core` 的 `ChatPromptTemplate` 与 `@tool`，独立文件、独立接口，主链路和评测结果不变。
返回 `answer`、`mode`（`langchain-core-adapter`）、`prompt_messages`、`available_tools`、`steps`。
设计取舍与面试话术见 `LangChain-A档接入说明.md`。

## 可选：接大模型

设置环境变量后，`/chat` 传 `"use_llm": true` 会用大模型把知识库答案改写成口语化回答：

```bash
export LLM_API_KEY=你的key
export LLM_BASE_URL=https://api.deepseek.com/v1/chat/completions
export LLM_MODEL=deepseek-chat
```

不设也能用，直接返回知识库标准答案（与原项目策略一致）。

## 面试怎么讲（诚实版）

**可以讲**：
- 我把真实业务知识库（477 条）迁移成向量库，做了完整的「导出 → 切片向量化 → 混合召回 → RRF 融合 → 阈值兜底」链路
- 做了标注评测集，用真实数字证明改进（83.3% → 100%）
- 用领域过滤 + 相对分数解决"无关查询误命中"问题，这是实际调试中发现的 bug
- 检索层接口对齐 Chroma，生产环境可直接替换
- 用 `langchain-core` 做了轻量适配：`ChatPromptTemplate` 管提示词、`@tool` 规范化工具定义，独立文件接入 `/lc-chat`，主链路零改动

**要说实话**：
- embedding 用的是 TF-IDF + 字符哈希 + 同义词词典，**不是预训练语义模型**。原因：试装 `chromadb` 时依赖体积过大，且安装过程被沙箱的批量删除保护拦截，耗时 17 分钟后失败；`torch`/`transformers` 同样过重。所以改用零依赖方案保证可运行。生产环境应换 `text-embedding-v3` 或 `bge-small-zh`，并用 pgvector / Milvus 存向量
- 目前是 12 条标注集，正式评测应扩到 50–100 条并做人工校验
- 已实现 Function Calling Agent（`/agent`）与 LangChain-core A 档适配（`/lc-chat`），但没用 LangGraph / LlamaIndex 做多智能体编排；无 API Key 时用规则路由代替模型决策

这样讲的好处：每个技术点都能落地到代码，被追问细节不会露馅，同时清楚生产化的正确路径。
