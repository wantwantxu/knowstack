# -*- coding: utf-8 -*-
"""大幅补齐 RAG 与 Agent（子分类 ai-rag / ai-agent），产品高价值领域。"""
from qbank_lib import Pack

ai = Pack('tech-rag-agent-ext', 'RAG 与 Agent 进阶', 'tech', 'LLM 应用 / RAG / Agent 主流实践')

# ============================================================ RAG (ai-rag)
# --- 文档解析与切分 ---
ai.q('ai','ai-rag','文档解析','recall','RAG 中文档解析（Parsing）的难点与方案',
 '**难点**：文档格式多样（PDF/Word/HTML/扫描件），版式复杂（表格、图片、多栏、页眉页脚），扫描件需 OCR，数学公式/代码块易丢失。\n\n**方案**：\n- **PDF**：PyMuPDF、pdfplumber（文本+坐标）；扫描件用 OCR（PaddleOCR、Tesseract）。\n- **版面分析**：用 LayoutLM、Nougat、MinerU 等识别标题/段落/表格结构，按阅读顺序还原。\n- **表格**：专门解析（camelot、表格结构模型）转 Markdown/HTML。\n- **图片**：多模态模型（GPT-4V）直接理解，或 OCR + 图注。\n\n**要点**：解析质量决定 RAG 上限——"垃圾进，垃圾出"（GIGO）。保留标题层级、章节结构，对后续切分和召回至关重要。',
 '文档解析是 RAG 第一步，常被忽视但极其关键。要答出格式多样、版面分析、OCR、表格处理，并强调"GIGO"。',
 ['格式多样PDF/Word/扫描件','版面分析还原结构','表格/公式/OCR处理','解析质量决定上限GIGO'], difficulty=4, frequency=3),

ai.q('ai','ai-rag','Chunking策略','recall','RAG 中 Chunk 切分有哪些策略？如何选择合适的 chunk_size',
 '**切分策略**：\n1. **固定长度切分**：按 token 数切（如 512），简单但易切断语义。可加 **overlap**（重叠 50-100 token）缓解。\n2. **按结构切分**：按标题/段落/章节切，保持语义完整（推荐）。\n3. **递归切分（Recursive）**：按分隔符层级递归（"\n\n" → "\n" → "。" → 字符），LangChain RecursiveCharacterTextSplitter。\n4. **语义切分（Semantic Chunking）**：用 Embedding 相似度找语义断裂点切分。\n5. **父子切分（Parent-Child）**：小块用于检索，命中后返回其所属大块给 LLM。\n\n**chunk_size 选择**：\n- 太小：语义不完整、上下文不足，检索噪声多。\n- 太大：包含无关信息、稀释语义、token 成本高。\n- 经验值：256-1024 token，视文档类型和模型窗口而定；**语义完整优先于固定字数**。\n- 加 overlap 防跨块信息丢失。\n\n**关键**：切分没有万能值，需结合文档结构和评估迭代。',
 'Chunking 是 RAG 效果核心。要能列举策略（固定/结构/递归/语义/父子）、讲清 chunk_size 权衡、强调语义完整。',
 ['固定/结构/递归/语义/父子切分','overlap防断裂','chunk_size权衡','语义完整优先'], difficulty=4, frequency=5),

ai.q('ai','ai-rag','Embedding模型选择','recall','RAG 中如何选择 Embedding 模型',
 '**选择要点**：\n1. **中文/多语言能力**：中文场景选支持中文的模型（bge-large-zh、text-embedding-3、gte、m3e），避免用纯英文模型。\n2. **维度**：维度越高表达力越强但存储和检索成本越高（768/1024/1536 常见）。\n3. **检索任务适配**：选专为**检索**训练的模型（如 bge 系列），注意 query 和 passage 是否需用不同前缀指令。\n4. **上下文长度**：模型支持的输入 token 上限，需覆盖 chunk_size。\n5. **性能与成本**：API 模型（OpenAI）vs 本地模型（bge，可私有化、无数据外泄）。\n6. **MTEB 榜单**：参考公开评测排名。\n\n**关键原则**：**embedding 与 reranker 要匹配**、query/doc 用同一模型空间、注意是否需要归一化。\n\n**注意**：换 embedding 模型需**全量重建索引**（向量空间变了）。',
 'Embedding 选型要点：中文能力、维度、检索适配、私有化、MTEB。要强调换模型需重建索引。',
 ['中文能力bge/text-embedding-3','维度与成本权衡','检索专用模型','MTEB榜单','换模型需重建索引'], difficulty=3, frequency=4),

# --- 检索与召回 ---
ai.q('ai','ai-rag','RAG完整流程','recall','描述一个完整 RAG 系统的端到端流程',
 '**离线索引阶段（Indexing）**：\n1. 文档加载（Loader）→ 2. 文档解析（解析PDF/HTML等）→ 3. 切分（Chunking）→ 4. Embedding → 5. 存入向量库（+ 元数据）。\n\n**在线查询阶段（Retrieval + Generation）**：\n1. 用户 Query → **Query 改写/扩展**（可选）。\n2. Query Embedding → 向量库**召回** TopK（可叠加 BM25 混合检索）。\n3. **Rerank 重排**（Cross-Encoder）筛出最相关的少数块。\n4. **上下文构建**：把检索块 + 指令 + 问题组装成 Prompt（注意 token 预算）。\n5. LLM **生成**答案（要求基于上下文、标注来源）。\n6. 后处理：引用溯源、置信度判断。\n\n**评估**：检索侧（Recall@K、NDCG）+ 生成侧（忠实度、答案相关性），常用 RAGAS。\n\n**优化闭环**：根据 bad case 迭代切分、召回、Prompt。',
 '端到端流程是 RAG 面试必问。要能清晰讲离线索引 + 在线检索生成两阶段，并提评估闭环。',
 ['离线:加载→解析→切分→Embedding→存库','在线:召回→Rerank→构建Prompt→生成','混合检索','评估闭环RAGAS'], difficulty=4, frequency=5),

ai.q('ai','ai-rag','Rerank重排','recall','RAG 中为什么需要 Rerank？Cross-Encoder 与 Bi-Encoder 的区别',
 '**为什么需要 Rerank**：向量检索（Bi-Encoder）为了速度牺牲了精度，召回的 TopK 中可能混入不相关块、遗漏相关块。Rerank 在召回后用更精确的模型**重新排序**，筛出真正相关的内容，显著提升喂给 LLM 的上下文质量。\n\n**Bi-Encoder（双编码器）**：\n- Query 和 Doc **分别**编码成向量，离线算好 Doc 向量，查询时算相似度。\n- 优点：可预计算、速度快，适合**海量召回**。\n- 缺点：交互晚（只在向量点积时交互），精度较低。\n\n**Cross-Encoder（交叉编码器）**：\n- Query 和 Doc **拼在一起**输入模型，直接输出相关性分数。\n- 优点：早期交互、注意力充分，**精度高**。\n- 缺点：无法预计算，Query-Doc 两两算，慢，只适合**小候选集重排**。\n\n**典型架构**：Bi-Encoder 召回 Top50-100 → Cross-Encoder 重排取 Top3-5 → 送 LLM。常用 reranker：bge-reranker、Cohere Rerank。',
 'Rerank 是 RAG 提质关键。核心：Bi-Encoder快而粗（分别编码可预计算）、Cross-Encoder慢而准（拼接交互），召回后重排。',
 ['Bi-Encoder分别编码可预计算快','Cross-Encoder拼接精度高','召回粗排+重排精排','bge-reranker'], difficulty=4, frequency=5),

ai.q('ai','ai-rag','Query改写','recall','RAG 中常见的 Query 处理技巧有哪些',
 '**Query 改写/增强技巧**：\n\n1. **Multi-Query**：让 LLM 把原问题改写成多个不同表述，分别检索后合并结果——缓解单一表述召回不全。\n2. **Query Rewrite**：用 LLM 把口语化/模糊的问题改写成更适合检索的清晰问题。\n3. **HyDE（Hypothetical Document Embeddings）**：让 LLM 先生成一个"假想答案"，用它（而非原 query）去检索——假想答案与真实文档语义更接近。\n4. **Step-back Prompting**：把具体问题抽象成更宏观的问题，先检索背景知识。\n5. **Query 分解**：复杂多跳问题拆成多个子问题，分别检索再综合。\n6. **上下文补全**：多轮对话中，把指代（"它"、"这个"）用历史补全成完整问题。\n\n**目的**：解决用户 query 与文档表述不一致、太短、口语化、多跳等问题，提升召回率。',
 'Query 技巧高频。要能说出 Multi-Query、HyDE、Query分解、多轮补全等，并解释各自解决什么问题。',
 ['Multi-Query多角度','HyDE假想文档','Step-back抽象','多跳分解','多轮指代补全'], difficulty=4, frequency=4),

ai.q('ai','ai-rag','混合检索与RRF','recall','RAG 中如何做混合检索？RRF 融合的原理',
 '**混合检索**：同时使用**稠密向量检索（语义）**和**稀疏关键词检索（BM25）**，取长补短——向量懂语义但精确匹配弱，BM25 擅长专有名词/型号/精确词但不懂语义。\n\n**RRF（Reciprocal Rank Fusion，倒数排名融合）**：\n- 不直接融合分数（不同检索器分数尺度不同，难对齐），而是融合**排名**。\n- 公式：`RRF(d) = Σ 1/(k + rank_i(d))`，其中 k 是常数（通常 60），rank_i 是文档 d 在第 i 路结果中的排名。\n- 对每路的每个文档算倒数排名分，累加后按总分重排。\n- **优点**：无需归一化分数、对分数分布不敏感、简单鲁棒。\n\n**流程**：Query → 向量召回 TopK + BM25 召回 TopK → RRF 融合 →（可选 Rerank）→ 送 LLM。',
 '混合检索+RRF 是现代 RAG 标配。核心：语义+关键词互补；RRF按排名倒数融合而非分数，免归一化。',
 ['稠密向量+BM25稀疏','取长补短','RRF倒数排名融合','免分数归一化k=60'], difficulty=4, frequency=4),

# --- 检索策略进阶 ---
ai.q('ai','ai-rag','Parent-Child检索','recall','什么是 Parent-Child（父子块）检索？解决什么问题',
 '**问题**：小块（chunk）检索精度高（语义聚焦），但上下文可能不完整；大块上下文完整但检索精度低（语义被稀释）。\n\n**Parent-Child 方案**：\n- **索引时**：把文档切成**大块（Parent）**，再细切成**小块（Child）**；只把**小块**的向量存入向量库，记录每个 child 所属的 parent。\n- **检索时**：用 query 匹配**小块**（精度高），命中后不返回小块，而是返回其**所属的大块（Parent）**给 LLM（上下文完整）。\n\n**收益**：兼得"小块精准召回"与"大块完整上下文"。\n\n**变体**：\n- **Small-to-Big**：类似思想，嵌入小单元、返回大单元。\n- **Sentence Window**：嵌入单句、返回其前后相邻句子窗口。\n\n**注意**：Parent 内容不能太大（受 token 预算限制）。',
 'Parent-Child 是检索策略高频。核心：存小块向量精准召回、返回大块保证上下文完整。要能说清索引和检索两阶段。',
 ['小块召回精度高','返回父块上下文完整','记录child→parent映射','Small-to-Big/Sentence Window'], difficulty=4),

ai.q('ai','ai-rag','多跳检索','recall','RAG 如何处理多跳（Multi-hop）复杂问题',
 '**多跳问题**：需要综合多个文档/多次推理才能回答（如"A公司CEO的妻子的母校在哪"）。单次检索往往找不到全部信息。\n\n**处理方案**：\n1. **Query 分解**：用 LLM 把复杂问题拆成多个子问题，逐个检索，综合答案。\n2. **迭代检索（Iterative RAG）**：检索→生成中间答案→用中间答案构造新 query→再检索，循环多轮。\n3. **GraphRAG**：构建知识图谱，沿实体关系图做多跳遍历，适合实体关系密集的场景。\n4. **Agentic RAG**：让 Agent 自主决定何时检索、检索什么、是否继续（结合工具调用与反思）。\n5. **RAG-Fusion**：多视角查询 + 倒数排名融合。\n\n**挑战**：错误累积（第一步检索错，后面全错）、推理链长导致延迟高、需要判断"何时停止"。',
 '多跳是 RAG 进阶话题。要点：Query分解、迭代检索、GraphRAG、Agentic RAG；以及错误累积等挑战。',
 ['Query分解','迭代检索','GraphRAG知识图谱','Agentic RAG','错误累积挑战'], difficulty=5),

ai.q('ai','ai-rag','GraphRAG','recall','GraphRAG 与传统向量 RAG 有何区别',
 '**传统向量 RAG**：把文档切成块存向量，按相似度召回。擅长**局部语义匹配**，但对跨文档的**全局主题、实体关系**归纳能力弱（如"这个语料库的五大主题是什么"）。\n\n**GraphRAG（微软提出）**：\n- **索引阶段**：用 LLM 从文档抽取**实体与关系**，构建**知识图谱**，并用社区检测（Leiden）划分社区，为每个社区生成摘要。\n- **查询阶段**：\n  - **局部查询**：从实体出发，沿图遍历相关实体与邻居（细节问题）。\n  - **全局查询**：聚合社区摘要回答全局性问题（"整体主题"、"跨文档趋势"）。\n\n**优势**：能回答传统 RAG 做不好的**全局性、关系推理**问题；抗信息分散。\n\n**代价**：构建图谱成本高（大量 LLM 调用）、更新复杂。\n\n**适用**：实体关系密集、需要全局洞察的场景（舆情分析、研究综述、企业知识图谱）。',
 'GraphRAG 是前沿热点。核心：构建知识图谱+社区摘要，局部查询与全局查询，擅长全局主题问题，但构建成本高。',
 ['抽取实体关系建图','社区检测+摘要','局部/全局查询','擅长全局主题','构建成本高'], difficulty=5, frequency=3),

# --- 评估与优化 ---
ai.q('ai','ai-rag','RAG评估','recall','如何评估 RAG 系统的效果？RAGAS 有哪些指标',
 '**分两层评估**：\n\n**检索层**：\n- **Recall@K**：相关文档是否被召回（最关键——没召回住，生成再好也没用）。\n- **NDCG、MRR**：排序质量。\n- 需标注 query→相关文档 的数据集。\n\n**生成层（RAGAS 框架）**：\n- **Faithfulness（忠实度）**：答案是否**忠于检索到的上下文**（有无编造）→ 衡量幻觉。\n- **Answer Relevancy（答案相关性）**：答案是否切题。\n- **Context Precision（上下文精确性）**：检索上下文中相关内容的占比（噪音多少）。\n- **Context Recall（上下文召回率）**：真实答案所需信息是否被检索到。\n\n**其他**：端到端人工评估、答案正确性（与标准答案比）、引用准确率。\n\n**实践**：先定位是**检索问题**还是**生成问题**（分开评估），再针对性优化——这是 RAG 调试的关键思路。',
 'RAG 评估必考。要点：检索层Recall、生成层RAGAS四指标（忠实度/相关性/上下文精确率/召回率）；强调分层定位问题。',
 ['检索层Recall@K','RAGAS忠实度/相关性','上下文精确率/召回率','分层定位检索vs生成问题'], difficulty=4, frequency=4),

ai.q('ai','ai-rag','RAG幻觉治理','recall','RAG 系统如何降低幻觉和"答非所问"',
 '**问题根因**：检索不到相关内容、检索到但不相关、LLM 无视上下文自行编造、上下文冲突。\n\n**治理手段**：\n1. **提升检索质量**：混合检索、Rerank、Query 改写——保证喂给 LLM 的是真正相关的内容。\n2. **Prompt 约束**：明确要求"仅基于给定上下文回答，上下文没有就说不知道"，提供引用格式。\n3. **置信度阈值**：检索相似度低于阈值时，不生成答案，直接回复"未找到相关信息"。\n4. **引用溯源**：要求答案标注来源块，便于核验。\n5. **后处理校验**：用 NLI 模型/另一个 LLM 检查答案是否蕴含于上下文（Self-RAG / CRAG）。\n6. **CRAG（Corrective RAG）**：检索质量差时，触发网络搜索等纠正动作。\n7. **处理上下文冲突**：多来源矛盾时，提示 LLM 指出分歧而非强行综合。\n\n**核心**：检索准 + Prompt 约束 + 兜底拒答 + 可溯源。',
 'RAG 幻觉治理要点：从检索质量、Prompt约束、置信度拒答、引用溯源、CRAG纠错多角度答。',
 ['提升检索质量','Prompt仅基于上下文','置信度低拒答','引用溯源/CRAG纠错'], difficulty=4),

ai.q('ai','ai-rag','RAG优化手段','multiple','下列哪些手段可以提升 RAG 系统的检索效果',
 [('A','混合检索（向量+BM25）'),('B','引入 Rerank 重排模型'),
  ('C','优化 Chunk 切分策略并加 overlap'),('D','把 temperature 调高到 2.0')], ['A','B','C'],
 '- A、B、C 对：混合检索、Rerank、优化切分都是提升检索/上下文质量的有效手段。\n- D 错：调高 temperature 只增加生成随机性，**与检索效果无关**，且通常加剧幻觉；RAG 场景一般用较低温度保证稳定。\n\n**补充**：Query 改写、HyDE、父子块检索、Embedding 模型升级也是常见优化手段。注意区分"检索侧优化"与"生成侧参数"。',
 ['混合检索/Rerank/切分优化有效','temperature属生成侧且高温度加剧幻觉'], difficulty=3),

ai.q('ai','ai-rag','上下文窗口管理','single','当检索到的相关内容总量超过 LLM 上下文窗口时，不恰当的做法是',
 [('A','对检索结果做 Rerank，只取 Top-N 最相关的'),
  ('B','压缩/摘要每个检索块，减少 token'),
  ('C','直接把所有块无差别塞进 Prompt，让模型自己挑'),
  ('D','扩大上下文预算或升级长上下文模型')], 'C',
 '- C 错（本题选不恰当做法）：把海量块无差别塞进 Prompt 会**超出窗口报错**或稀释关键信息（Lost in the Middle），且成本高。\n- A 对：Rerank 后只取最相关的少数块。\n- B 对：压缩摘要减少 token。\n- D 对：合理扩大预算或用长上下文模型。\n\n**补充**：还可用 Map-Reduce（分块总结再汇总）、父子块（返回适中大小）等策略。',
 ['超窗口需Rerank/压缩/长上下文','无差别塞入会稀释信息且报错'], difficulty=3),

# ============================================================ Agent (ai-agent)
# --- Agent 基础 ---
ai.q('ai','ai-agent','Agent核心概念','recall','什么是 AI Agent？它与普通 LLM 调用有何区别',
 '**AI Agent**：以 LLM 为"大脑"，具备**感知、推理、规划、调用工具、记忆、行动**能力的智能体，能自主完成多步骤任务。\n\n**与普通 LLM 调用的区别**：\n- 普通 LLM：单次输入→输出，被动回答，无行动能力，无法与外界交互。\n- Agent：能**自主决策**下一步做什么，**调用外部工具**（搜索、数据库、API、代码执行）获取信息或改变环境，**多轮循环**直到完成任务。\n\n**核心组成**：\n- **LLM（推理核心）**：理解任务、规划、决策。\n- **工具（Tools）**：Function Calling / API，扩展能力边界。\n- **记忆（Memory）**：短期（对话上下文）+ 长期（向量库）。\n- **规划（Planning）**：任务分解、反思、自我修正。\n- **行动（Action）**：执行工具调用并观察结果，循环迭代。\n\n**典型框架**：LangChain/LangGraph、AutoGPT、ReAct、MetaGPT、CrewAI。',
 'Agent 定义必考。核心：LLM大脑+工具+记忆+规划+行动，区别于单次LLM调用的关键是"自主决策+调工具+多轮循环"。',
 ['LLM大脑+工具+记忆+规划+行动','自主决策多轮循环','区别于单次调用','LangChain/ReAct'], difficulty=3, frequency=5),

ai.q('ai','ai-agent','Function Calling','recall','Function Calling（工具调用）的机制与流程',
 '**Function Calling**：让 LLM 能输出**结构化的工具调用请求**（而非文本），应用据此执行真实函数，把结果再喂回 LLM。\n\n**流程**：\n1. **定义工具**：向 LLM 提供工具列表（名称、描述、参数 JSON Schema）。\n2. **LLM 决策**：用户提问后，LLM 判断是否需要调工具，若需要则输出工具名 + 参数（结构化 JSON，而非回答文本）。\n3. **执行工具**：应用解析调用请求，执行真实函数（查数据库、调 API）。\n4. **结果回灌**：把工具执行结果作为消息追加到对话。\n5. **生成回答**：LLM 基于工具结果生成最终自然语言回答。\n\n**关键点**：\n- 工具**描述（description）**写得清晰准确，LLM 才能正确选择。\n- 参数 schema 要明确类型、必填项。\n- LLM 可能"幻觉"调用不存在的工具或参数，需校验。\n- 支持**并行调用**多个工具。',
 'Function Calling 是 Agent 基础。要能讲清5步流程，强调工具描述质量和参数校验。',
 ['定义工具JSON Schema','LLM输出结构化调用','执行工具+结果回灌','工具描述质量关键','校验幻觉调用'], difficulty=4, frequency=4),

ai.q('ai','ai-agent','MCP协议','recall','MCP（Model Context Protocol）是什么？解决了什么问题',
 '**MCP**：Anthropic 提出的**开放协议**，标准化 LLM 应用与外部工具/数据源的连接方式，被称为"AI 界的 USB-C 接口"。\n\n**解决的问题**：\n- 以前每个 AI 应用要为每个工具/数据源单独写集成（M×N 问题：M个应用 × N个工具）。\n- MCP 提供统一协议：工具方按 MCP 标准暴露能力，应用方按 MCP 标准接入，**一次集成、处处可用**（M+N）。\n\n**架构**：\n- **Host**：AI 应用（如 Claude Desktop、IDE）。\n- **Client**：Host 内的 MCP 客户端，与 Server 建立连接。\n- **Server**：暴露工具（Tools）、资源（Resources）、提示模板（Prompts）的服务。\n\n**传输**：stdio（本地进程）或 SSE/HTTP（远程）。\n\n**意义**：生态互操作——任何遵循 MCP 的工具都能被任何支持 MCP 的应用使用。',
 'MCP 是当下热点。核心：标准化LLM与工具连接的开放协议、解决M×N集成问题、Host/Client/Server架构。',
 ['开放协议标准化连接','解决M×N集成','Host/Client/Server架构','Tools/Resources/Prompts','stdio/SSE传输'], difficulty=4, frequency=5),

ai.q('ai','ai-agent','ReAct模式','recall','ReAct（Reasoning + Acting）模式的原理',
 '**ReAct**：让 LLM **交替进行推理（Thought）和行动（Action）**，并观察结果（Observation），形成循环，直到得出答案。\n\n**循环结构**：\n```\nThought（思考下一步该做什么）\n→ Action（调用某个工具）\n→ Observation（观察工具返回结果）\n→ Thought（根据结果继续推理）\n→ ... 循环 ...\n→ Final Answer（得出最终答案）\n```\n\n**优势**：\n- **可解释**：推理过程显式展示，便于调试。\n- **纠错能力**：根据 Observation 调整后续行动，而非一条路走到黑。\n- **与外部工具结合**：通过 Action 调用工具获取实时信息。\n\n**对比**：\n- 纯 CoT（Chain of Thought）：只推理不行动，无法获取外部信息。\n- 纯 Act：只行动无推理，缺乏规划。\n- ReAct：两者结合，兼顾推理规划与环境交互。\n\n**实现**：通过 Prompt 模板引导 LLM 按 Thought/Action/Observation 格式输出，解析并驱动工具调用循环。',
 'ReAct 是 Agent 经典范式。核心：Thought-Action-Observation 循环，可解释+可纠错，对比纯CoT/纯Act。',
 ['Thought/Action/Observation循环','可解释可纠错','对比CoT和Act','Prompt模板驱动'], difficulty=4, frequency=4),

ai.q('ai','ai-agent','规划与任务分解','recall','Agent 中的任务规划（Planning）有哪些方法',
 '**为什么需要规划**：复杂任务无法一步完成，需拆解成可执行的子步骤序列。\n\n**方法**：\n1. **任务分解（Task Decomposition）**：\n   - **Plan-and-Solve**：先让 LLM 制定完整计划，再逐步执行。\n   - **零样本/少样本分解**："把任务拆成步骤"的提示。\n2. **ReAct**：边推理边规划（反应式规划），根据每步观察动态调整。\n3. **Plan-and-Execute**：先规划后执行，规划器与执行器分离（如 PlanAgent + ExecutorAgent）。\n4. **反思（Reflection/Reflexion）**：执行后自我评估，失败则修正计划重试。\n5. **Tree of Thoughts（ToT）**：维护多候选推理路径，搜索/回溯选最优。\n6. **Graph of Thoughts（GoT）**：更复杂的图结构推理。\n\n**权衡**：\n- 反应式（ReAct）灵活、能纠错，但可能目光短浅、绕弯路。\n- 预先规划（Plan-and-Solve）目标清晰、高效，但对变化的适应性差。\n- 混合方案（先规划 + 执行中反思调整）最实用。',
 'Agent 规划方法要点：任务分解、ReAct反应式、Plan-and-Execute、反思、ToT；以及反应式vs预规划的权衡。',
 ['任务分解/Plan-and-Solve','ReAct反应式规划','Plan-and-Execute','反思Reflexion','ToT/反应式vs预规划'], difficulty=4),

ai.q('ai','ai-agent','Agent记忆','recall','Agent 的记忆（Memory）如何设计',
 '**记忆类型**：\n- **短期记忆**：当前对话上下文（messages 列表）。受上下文窗口限制，长对话会溢出。\n- **长期记忆**：跨会话持久化的知识/偏好，通常存向量库，按需检索注入。\n\n**短期记忆管理**：\n- **滑动窗口**：只保留最近 N 轮。\n- **摘要压缩**：把历史对话总结成摘要，滚动更新（保留要点，省 token）。\n- **重要性过滤**：保留关键信息，丢弃寒暄。\n\n**长期记忆**：\n- 把值得记住的信息（用户偏好、事实）**写入向量库**，下次对话时**检索相关记忆**注入 Prompt。\n- MemGPT/LetterAI 等模拟"主上下文 + 外部存储"的分层记忆。\n\n**实现要点**：\n- 写入决策：什么值得记（LLM 判断 + 规则）。\n- 检索策略：按语义相似度 + 时间衰减 + 重要性排序。\n- 注意隐私与记忆更新/遗忘。',
 'Agent 记忆要点：短期(上下文/滑窗/摘要)+长期(向量库检索)、MemGPT分层、写入与检索决策。',
 ['短期上下文/滑窗/摘要','长期记忆存向量库','按需检索注入','MemGPT分层','写入/遗忘决策'], difficulty=4),

ai.q('ai','ai-agent','多Agent协作','recall','多 Agent 协作（Multi-Agent）有哪些常见模式',
 '**为什么需要多 Agent**：复杂任务需要不同角色分工（如软件公司：产品经理、架构师、开发、测试），单 Agent 难以兼顾。\n\n**协作模式**：\n1. **角色分工**：给每个 Agent 分配角色与职责（如 MetaGPT 的 SOP 标准化流程、CrewAI 的 Crew）。\n2. **管理者-执行者**：一个 Manager Agent 分解任务、分配给 Worker Agent、汇总结果。\n3. **辩论/讨论**：多个 Agent 各抒己见、互相质疑，达成更优结论（Debate）。\n4. **流水线（Pipeline）**：Agent 按顺序接力，前一个输出作为后一个输入。\n5. **群组讨论（GroupChat）**：AutoGen 的群聊模式，多个 Agent 在群内对话协作。\n\n**关键机制**：\n- **通信协议**：Agent 间如何传递消息（共享消息池 / 显式消息）。\n- **任务调度**：谁决定下一步由谁发言。\n- **终止条件**：何时任务完成、避免无限循环。\n\n**挑战**：通信开销大、错误级联、角色冲突、成本高（多次 LLM 调用），需权衡是否真的需要多 Agent。',
 '多Agent要点：角色分工、Manager-Worker、辩论、流水线、GroupChat；关键机制（通信/调度/终止）；挑战（成本/错误级联）。',
 ['角色分工SOP','Manager-Worker','辩论/流水线/GroupChat','通信与终止机制','成本与错误级联挑战'], difficulty=4, frequency=3),

ai.q('ai','ai-agent','Agent评估','recall','如何评估 Agent 的效果',
 '**评估维度**：\n1. **任务成功率**：是否最终完成目标（最核心）。\n2. **效率**：完成任务所需的步数、工具调用次数、token 成本、延迟。\n3. **正确性**：每步决策是否合理、工具参数是否正确、最终答案是否准确。\n4. **鲁棒性**：遇到工具失败、意外输入时能否恢复。\n\n**评估方法**：\n- **端到端基准**：WebArena、SWE-bench（代码）、ToolBench（工具调用）、GAIA。\n- **轨迹评估**：不只判最终结果，还检查推理/行动轨迹（过程是否合理）。\n- **LLM-as-Judge**：用强 LLM 当裁判打分。\n- **人工评估**：关键场景人工审核。\n- **回归测试集**：固定任务集持续跑，监控版本退化。\n\n**难点**：\n- 任务开放性强、成功标准难定义。\n- 执行有随机性（temperature），结果不稳定，需多次运行取统计。\n- 轨迹长、错误定位难。',
 'Agent评估要点：任务成功率/效率/正确性/鲁棒性、端到端基准、轨迹评估、LLM-as-Judge；难点是标准难定义+随机性。',
 ['任务成功率核心','效率/成本/步数','轨迹评估+LLM裁判','基准WebArena/SWE-bench','随机性挑战'], difficulty=4),

ai.q('ai','ai-agent','Agent框架选型','single','关于 LangChain 和 LangGraph，下列说法正确的是',
 [('A','LangChain 只适合单次 LLM 调用，不支持 Agent'),
  ('B','LangGraph 用图（节点+边）建模 Agent 工作流，支持循环和有状态执行'),
  ('C','LangGraph 无法定义条件分支'),
  ('D','LangChain 不能集成外部工具')], 'B',
 '- B 对：**LangGraph** 把 Agent 工作流建模成**图**——节点是函数/LLM调用，边定义流转（含条件边），天然支持**循环、分支、状态管理**，适合复杂、有状态的 Agent。\n- A 错：LangChain 支持 Agent、Chain、工具集成等。\n- C 错：LangGraph 支持条件边（conditional edges）实现分支。\n- D 错：LangChain 核心能力之一就是集成外部工具。\n\n**补充**：LangChain 适合线性 Chain 和快速开发；LangGraph 适合需要循环/人工介入/精细状态控制的复杂 Agent。',
 ['LangGraph图建模支持循环分支状态','LangChain支持Agent和工具','Graph适合复杂有状态Agent'], difficulty=3),

ai.q('ai','ai-agent','RAG与Agent关系','recall','RAG 与 Agent 有什么关系和区别',
 '**RAG（检索增强生成）**：\n- 核心是**检索**——从知识库找相关内容注入 Prompt，让 LLM 基于事实回答。\n- 流程相对**固定**（检索→生成），一次或少数几次交互。\n- 主要解决"知识/幻觉"问题。\n\n**Agent（智能体）**：\n- 核心是**自主决策与行动**——LLM 规划、调用工具、多轮循环完成任务。\n- 流程**动态**，由 LLM 决定下一步。\n- 主要解决"行动/自动化"问题。\n\n**关系**：\n- RAG 可作为 Agent 的**一个工具**——Agent 在需要知识时调用 RAG 检索（Agentic RAG）。\n- Agent 能增强 RAG——自主决定何时检索、如何改写 query、检索质量不好时重试或换策略。\n- **Agentic RAG** = 用 Agent 的自主决策能力驱动 RAG，实现自适应检索。\n\n**一句话**：RAG 让 LLM"知道得更多"，Agent 让 LLM"能做事"。',
 'RAG vs Agent 是常见对比题。核心：RAG重检索解决知识、流程固定；Agent重决策行动、流程动态；Agentic RAG结合二者。',
 ['RAG重检索解决知识幻觉','Agent重决策行动多轮','RAG可作为Agent工具','Agentic RAG结合二者'], difficulty=3, frequency=4),

if __name__ == '__main__':
    ai.write()
