# 代码导读 · 怎么读懂这 9 个 Python 文件

> 别按文件名顺序读。按下面这条线读，每个文件都能接上一个，读起来像故事不是像天书。
> 所有文件都已经加了注释，注释讲的是「为什么这么写」，不是「这行是什么」。

---

## 先建立一个总印象

这套代码就干了四件事，对应四步：

```
① 导出数据   export_corpus.py   →  corpus.json
② 变成向量   ingest.py + vector_store.py  →  vectors.npz
③ 能查能答   evaluate.py + app.py  →  HTTP 接口
④ 能调工具   tools.py + agent.py   →  带决策的回答
⑤ 框架适配   langchain_adapter.py  →  /lc-chat（只借标准抽象）
```

`synonyms.py` 是个小工具，被 ②③ 反复调用——它管"拉稀=腹泻"这类口语翻译。

你就记一句话：**把知识库变成向量，用户问问题时把问题也变成向量，找最像的几条，拿它们的答案回话。**

---

## 第 1 站：export_corpus.py（看懂"数据长什么样"）

**先读它，因为其他所有文件都在处理它产出的 `corpus.json`。**

带着三个问题读：
1. 它从哪读数据？（答案：`../cloud_seed/`，原项目的仓库，只读不改）
2. 它把几种数据统一成一种格式？（答案：4 种 → 统一成 `id / question / answer / keywords / source`）
3. 为什么 `pid = str(c.get('spid') or c.get('cfid') or '')` 要把 spid 放前面？（答案：cfid 是详情表自己的编号 2001…，拿它匹配商品 ID 1001… 会一个都匹配不上，这是我踩过的坑）

读完你应该能打开 `data/corpus.json`，随便指一条说清每个字段的意思。

---

## 第 2 站：synonyms.py（最短，5 分钟看完）

整个文件就一张词典 + 一个函数。

重点理解 `expand()`：它把"狗狗拉稀了"变成"狗狗拉稀了 腹泻 幼犬 成犬 毛孩子"。

**为什么两边都要扩展**：文档里有"腹泻"，用户问"拉稀"，两边都扩一遍才都带上"腹泻"这个词，才能匹配上。这是整个项目"浅语义"的核心把戏。

---

## 第 3 站：vector_store.py（最值得花时间，这是技术核心）

按这个顺序读文件里的函数：

| 函数 | 它在干什么 | 你要抓住的点 |
|---|---|---|
| `tokenize()` | 切词 | 用相邻两个字当单位，不用装分词器 |
| `_hash()` | 把词扔进 512 个桶 | 为什么不用 Python 自带 `hash()`（随机盐导致每次不一样） |
| `embed()` | 文本 → 向量 | TF × IDF，最后除以长度归一化 |
| `VectorStore.build()` | 477 条文档 → 矩阵 | `np.stack` 摞成 477×512，为一次矩阵乘法做准备 |
| `VectorStore.query()` | 问题 → 最像的几条 | `self.vectors @ q` 一行算完所有相似度 |
| `save/load()` | 存盘和读回 | 建一次索引反复用，不用每次重算 |

**这一段是面试被问最多的部分**。读完后你该能用自己的话说出："embedding 就是把文字变成 512 个数字，意思近的数字分布也近，然后用余弦算相似度。"

如果想动手验证：在 PyCharm 的 Python 控制台里跑

```python
from vector_store import VectorStore
s = VectorStore.load('data/vectors.npz')
s.query('狗狗拉稀了要紧吗', n_results=3)
```

看看返回的 id 是不是腹泻相关的那几条。

---

## 第 4 站：ingest.py（很短，串起前两站）

这个文件只有 10 行有效代码，作用是把 `corpus.json` 喂给 `vector_store`，产出 `vectors.npz`。

看两个点：
- 链式调用 `VectorStore().build(rows).save(INDEX)` 为什么能连着写（因为 `build()` 返回 `self`）
- 末尾的自检为什么拿第 0 条自己的问题去查（验证向量没算错）

---

## 第 5 站：evaluate.py（理解"怎么证明有效"）

分两块读：

**上半：两种检索方法**
- `retrieve_legacy()` — 旧方法，字符覆盖度，复刻原项目
- `retrieve_hybrid()` — 新方法，向量 + BM25，用 RRF 融合

RRF 那段多读两遍。核心洞察是：**余弦分数和 BM25 分数不是一个量纲，不能直接加**，所以只看排名 `1/(60+排名)`。

**下半：评测逻辑**
- `recall_at_k()` — 期望答案出现在前 5 条就算命中
- `build_auto_eval()` — 生成口语化标注集

这里有个必记的教训：**不能用原题当查询测旧方法**，那样它直接 100%，测不出差异。

跑一下 `python evaluate.py --hybrid`，看到 83.3% → 100%，这俩数字要刻在脑子里。

---

## 第 6 站：app.py（看懂"怎么变成一个服务"）

这是个 FastAPI 文件，结构上就是"全局变量 + 几个函数 + 装饰器"。

读的顺序：

1. **顶部的初始化**（模块级代码）：服务一启动就加载语料和索引，后面每次请求直接用，这是性能考虑。
2. **`ChatRequest` 类**：定义请求格式，FastAPI 自动校验。
3. **`/search` 函数**：整个判定逻辑都在这——三级过滤（领域词 → 绝对分数 → 相对优势）。**这段是全项目最值得细读的业务逻辑**，注释里写了踩坑经过。
4. **`/chat` 函数**：复用 `/search`，命中就答，不命中就兜底。
5. **`_llm_rewrite()`**：可选的大模型润色，失败会降级。

理解 decorator：`@app.post('/chat')` 意思是"把下面这个函数暴露成 POST 接口"，不用你自己写 HTTP 解析。

---

## 第 7 站：tools.py 和 agent.py（最后读，建立在前面之上）

`tools.py`：
- 顶部 `TOOL_DEFINITIONS` 是给模型看的工具说明书，格式是 OpenAI 规定的
- 中间三个函数是真干活的
- 底部 `TOOL_MAP` 是"工具名 → 函数"的对照表
- 注意 `search_knowledge()` 里 `import app` 写在函数内部——为了防止循环导入

`agent.py`（最难，放最后）：
- `_audit()` — 记日志
- `_llm()` — 调模型
- `_rule_route()` — 没 Key 时的降级决策
- `run_agent()` — 主循环。**画个流程图对着读**：问模型 → 它说要调工具 → 执行 → 结果塞回对话 → 再问模型 → 直到它给出最终回答

关键理解：**Agent 和普通 API 调用的区别就是那个"循环"**。普通调用一次结束，Agent 能自己决定查几次、查什么。

---

## 第 8 站：langchain_adapter.py（最后加分用）

这个文件最短、最好读，重点是搞懂「为什么只接这一层」：

- `ChatPromptTemplate.from_messages([...])` —— 把 system / human 提示词统一管起来，顺手帮你校验变量有没有漏传
- `@tool` —— 贴在函数上，自动生成 `name`、`description`、`args_schema`（参数校验表），比手写工具字典规范
- `lc_tool.invoke(c['arguments'])` —— 走 LangChain 标准工具调用协议
- `run_langchain()` 里决策那一步复用了 `agent._rule_route()`，所以不配 API Key 也能跑

**注意一个工程细节**：`app.py` 的 `/lc-chat` 里把 `from langchain_adapter import run_langchain` 写在函数体内，而 `langchain_adapter.py` 顶层又 `import app`——两边都顶层导入就循环了。这是真实会踩的坑，面试很爱问。

设计取舍看 `LangChain-A档接入说明.md`，不用死记。

---

## 怎么自己验证读懂了

按这个清单自测，每个都能答上来算过关：

- [ ] `corpus.json` 里一条数据有哪些字段？4 种来源分别是什么？
- [ ] 为什么向量要除以长度（归一化）？
- [ ] 为什么哈希函数不用 Python 自带的 `hash()`？
- [ ] BM25 和向量各擅长什么？RRF 解决了什么问题？
- [ ] 为什么评测不能用原题当查询？
- [ ] `/search` 的三级判定是哪三级？为什么要加领域词这一级？
- [ ] Agent 循环里，工具结果是怎么回到模型那里的？
- [ ] 为什么工具调用要限制最多 3 轮？
- [ ] `@tool` 相比手写工具字典，多帮你做了哪些事？
- [ ] `/lc-chat` 里为什么要把 import 写在函数内部？

答不上来的回去看对应文件的注释，都有。

---

## 在 PyCharm 里怎么读得更顺

1. **开着 Python 控制台边读边试**。任何函数都可以单独调用看输出，比如 `tokenize('狗狗拉稀')`、`expand('拉稀')`、`search_products('猫粮')`。
2. **用断点**。在 `retrieve_hybrid()` 里打断点，用 Debug 模式跑 `evaluate.py --hybrid`，看 `bm_ids` 和 `vec_ids` 各是什么，非常直观。
3. **改参数试**。把 `DIM = 512` 改成 128 再跑评测，看分数怎么变；把 `THRESHOLD = 0.30` 调高看兜底行为。改坏了不要紧，有备份。
4. **先跳过 `agent.py`**。它最难，前面 6 站读懂了再回来，会轻松很多。

---

## 一句话总结每条线

| 文件 | 一句话 |
|---|---|
| export_corpus.py | 把乱七八糟的原始数据统一格式 |
| synonyms.py | 教电脑"拉稀"就是"腹泻" |
| vector_store.py | 把文字变成数字，算谁跟谁像 |
| ingest.py | 把 477 条先算好存起来 |
| evaluate.py | 证明新方法真的比老方法好 |
| app.py | 把能力包装成网址，别人能调用 |
| tools.py | 给 AI 三件工具：查商品、查订单、查知识 |
| agent.py | 让 AI 自己决定什么时候用哪件工具 |
| langchain_adapter.py | 只借 LangChain 的提示词模板和工具规范，不动主链路 |
