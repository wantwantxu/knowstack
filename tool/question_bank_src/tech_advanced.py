# -*- coding: utf-8 -*-
"""高价值技术题包：Redis/缓存、RAG、Agent、分布式。输出 4 个题包。"""
import json, os

DATE = '2026-12-10'
SRC = 'KnowStack 原创（依据官方文档与公开技术资料整理改编）'

def mk(pack_id, name, applicable):
    def q(id, title, cat, kp, qtype, question, *args,
          difficulty=3, frequency=4, options=None, tags=None):
        a = list(args)
        if a and a[0] is None:
            a.pop(0)
        if a and isinstance(a[0], list) and qtype in ('single', 'multiple', 'judge'):
            options = a.pop(0)
        answer, analysis = a[0], a[1]
        lists = [x for x in a[2:] if isinstance(x, list)]
        keypoints = lists[0] if lists else (a[2] if len(a) > 2 else [])
        d = {
            'id': f'{pack_id}-{id}', 'title': title, 'categoryId': cat,
            'knowledgePoint': kp, 'questionType': qtype,
            'difficulty': difficulty, 'frequency': frequency,
            'tags': tags or [name, kp], 'question': question,
            'answer': answer, 'analysis': analysis, 'keyPoints': keypoints,
            'sourceName': SRC, 'sourceType': 'aiGenerated',
            'applicableVersion': applicable, 'reviewStatus': 'pending',
        }
        if options is not None:
            d['options'] = [{'key': k, 'text': t} for k, t in options]
        return d
    return q

# ==================== Redis ====================
rq = mk('tech-redis', 'Redis 与缓存', 'Redis 7.x')
REDIS = []
REDIS.append(rq('001','缓存穿透、击穿、雪崩的区别','redis','缓存三大问题','recall',
  '缓存穿透、缓存击穿、缓存雪崩分别是什么？各自如何应对？',
  '**缓存穿透**：查询一个**根本不存在**的数据，缓存和数据库都没有，每次请求都穿透到 DB。\n- 应对：布隆过滤器（Bloom Filter）预先拦截；缓存空值（设置较短过期时间）；接口参数校验。\n\n**缓存击穿**：某个**热点 Key 过期**的瞬间，大量并发请求同时打到 DB。\n- 应对：热点 Key 永不过期（逻辑过期）；互斥锁/分布式锁，只让一个线程回源重建缓存；多级缓存。\n\n**缓存雪崩**：**大量 Key 同时过期**或缓存服务宕机，导致大量请求涌向 DB。\n- 应对：过期时间加随机值（打散）；多级缓存；缓存预热；熔断降级；Redis 高可用（哨兵/Cluster）。',
  '三大问题是 Redis 面试最高频。区分要点：穿透=数据不存在；击穿=单个热点过期；雪崩=大面积过期/宕机。',
  ['穿透=查不存在(布隆过滤)','击穿=热点Key过期(加锁)','雪崩=大面积过期(随机过期时间)'], frequency=5)),

REDIS.append(rq('002','Redis 数据类型与底层结构','redis-ds','数据结构','recall',
  'Redis 有哪些基本数据类型？各自典型的底层实现是什么？',
  '**五种基本类型**：String、List、Hash、Set、Sorted Set（ZSet）。\n\n**底层结构**：\n- **String**：SDS（简单动态字符串），编码可为 int/embstr/raw；\n- **List**： quicklist（Redis 3.2+，双向链表+ziplist 结合）；\n- **Hash**：ziplist（元素少且小）或 hashtable；\n- **Set**：intset（整数集合）或 hashtable；\n- **ZSet**：ziplist 或 skiplist（跳表）+ hashtable。\n\n**高级类型**：Bitmap、HyperLogLog、Geo、Stream。\n\n**为何用跳表**：ZSet 用跳表实现有序性，查询/插入/删除都是 O(logN)，实现比红黑树简单，且支持范围查询。',
  '常考"为什么 ZSet 用跳表而不用红黑树"——跳表实现简单、范围查询友好、性能相当。SDS 相比 C 字符串：O(1) 获取长度、二进制安全、杜绝缓冲区溢出。',
  ['String/List/Hash/Set/ZSet','ZSet=跳表','SDS','quicklist'], frequency=4)),

REDIS.append(rq('003','Redis 持久化 RDB 与 AOF','redis-persistence','持久化','single',
  '关于 Redis 的 RDB 和 AOF 持久化，下列说法正确的是？',
  [('A','RDB 记录每条写命令，AOF 是内存快照'),
   ('B','RDB 是某一时刻的内存快照，文件小、恢复快；AOF 记录写命令，数据安全性更高'),
   ('C','两者不能同时使用'),
   ('D','AOF 恢复速度一定比 RDB 快')],
  'B',
  '- B 对：**RDB** 是某一时刻的内存数据快照（二进制文件），文件紧凑、恢复快，但可能丢失最后一次快照后的数据；**AOF** 以日志形式记录每个写操作，数据安全性高（可配置 fsync 策略：always/everysec/no），但文件较大、恢复较慢。\n- A 错：说反了。\n- C 错：可同时使用（Redis 4.0+ 混合持久化，优先用 AOF 恢复）。\n- D 错：RDB 恢复通常更快。',
  ['RDB=快照恢复快','AOF=日志更安全','可混合持久化'], difficulty=3, frequency=5)),

REDIS.append(rq('004','缓存与数据库一致性','redis-consistency','缓存一致性','recall',
  '如何保证缓存与数据库的数据一致性？有哪些方案与注意点？',
  '**常用方案**：\n\n1. **Cache Aside（旁路缓存，最常用）**：\n- 读：先读缓存，未命中读 DB 并回填缓存；\n- 写：**先更新 DB，再删除缓存**（而非更新缓存）。\n\n2. **先删缓存再更新 DB**：可能导致脏数据（读线程回填旧值），一般不推荐。\n\n3. **延迟双删**：删除缓存 → 更新 DB → 延迟再删一次缓存，缓解并发脏数据。\n\n4. **基于 binlog 订阅**（如 Canal）：异步同步，解耦但存在延迟。\n\n**为何"更新 DB 后删缓存"而非"更新缓存"**：避免并发写导致缓存被旧值覆盖；删除比更新简单幂等。\n\n**注意**：强一致性需引入分布式锁或消息队列；多数业务接受**最终一致性**。设置合理的缓存过期时间作为兜底。',
  'Cache Aside 是面试标准答案。核心：读缓存未命中回填；写时先更新 DB 再删缓存。要能说清为何不更新缓存、为何不先删缓存。',
  ['Cache Aside','先更新DB再删缓存','最终一致性','延迟双删/binlog'], difficulty=4, frequency=5)),

REDIS.append(rq('005','分布式锁实现','redis-lock','分布式锁','recall',
  '如何用 Redis 实现分布式锁？需要注意哪些问题？Redlock 是什么？',
  '**基本实现**：`SET key value NX EX timeout`——NX 保证互斥（key 不存在才设置），EX 设置过期时间防止死锁，value 用唯一值（如 UUID）用于安全释放。\n\n**释放锁**：必须用 Lua 脚本保证原子性——先比对 value 是否是自己的，是才删除（防止误删他人的锁，因锁可能已过期被他人持有）。\n\n**注意问题**：\n- **死锁**：必须设置过期时间；\n- **误删**：value 唯一标识 + Lua 原子校验删除；\n- **锁过期但业务未完成**：Redisson 的"看门狗"机制自动续期；\n- **主从切换**：锁信息丢失问题。\n\n**Redlock**：在多个独立 Redis 主节点上加锁，超过半数成功才算成功，用于解决单节点故障问题（实现复杂，业界有争议）。\n\n**更稳妥选择**：生产环境优先考虑 Redisson 或 etcd/ZooKeeper 实现的锁。',
  '手写 SETNX 分布式锁的三大坑：死锁（加过期）、误删（唯一 value + Lua 校验）、锁超时（看门狗续期）。要能说出 Redisson 更好。',
  ['SET NX EX','Lua原子释放','看门狗续期','Redlock'], difficulty=4, frequency=5)),

# ==================== RAG ====================
rag = mk('tech-rag', 'RAG 检索增强生成', 'LLM 应用 / RAG 系统')
RAG = []
RAG.append(rag('001','RAG 整体流程','ai-rag','RAG流程','recall',
  'RAG（检索增强生成）的完整流程是怎样的？它解决了大模型的什么问题？',
  '**RAG 解决的问题**：缓解大模型**知识陈旧**（训练数据有截止日期）、**幻觉**（编造事实）、**缺乏领域/私有知识**的问题，无需重新训练即可注入新知识。\n\n**离线索引流程（Indexing）**：\n1. **文档解析**：PDF/Word/HTML 等解析为纯文本；\n2. **切分（Chunking）**：按语义/固定长度切成片段，设置重叠（overlap）保持上下文；\n3. **向量化（Embedding）**：用 Embedding 模型把每个 chunk 转为向量；\n4. **存入向量数据库**：建立索引（HNSW/IVF 等）加速检索。\n\n**在线查询流程（Retrieval + Generation）**：\n1. **Query 处理**：可改写（Query Rewrite）、多查询扩展（Multi-Query）、HyDE；\n2. **检索**：用户问题向量化，在向量库做相似度检索（可结合 BM25 关键词检索做**混合检索**）；\n3. **重排序（Rerank）**：用 Reranker 模型对召回结果精排；\n4. **上下文组装**：把 Top-K 相关片段拼入 Prompt；\n5. **生成**：LLM 基于检索到的上下文生成答案，并可标注引用来源。',
  'RAG 是 AI 应用面试必考。记住两大阶段：离线建索引（解析→切分→向量化→入库）、在线检索生成（查询处理→检索→重排→拼 Prompt→生成）。',
  ['解决幻觉/知识陈旧','离线索引+在线检索','Chunking','Embedding','混合检索+Rerank'], frequency=5)),

RAG.append(rag('002','Chunking 策略','ai-rag','文档切分','single',
  '关于 RAG 中的文档切分（Chunking），下列说法错误的是？',
  [('A','切分块过大可能引入噪声并增加 token 成本'),
   ('B','切分块过小可能丢失上下文语义'),
   ('C','设置适当的重叠（overlap）有助于保持跨块的上下文连续性'),
   ('D','切分块越小越好，因为没有缺点')],
  'D',
  '- D 错误（本题选错误项）：切分块并非越小越好，过小会割裂语义、丢失上下文，降低检索与生成质量。\n- A、B、C 都是正确的：需要在"太大引入噪声"与"太小丢失上下文"之间权衡；适当 overlap 可保持连续性。\n\n**实践建议**：按语义边界（段落、标题）切分优于固定长度；常见 256~1024 tokens；结构化文档可用 Parent-Child 检索（用小块检索、返回大块上下文）。',
  ['切分需权衡大小','overlap保持上下文','语义切分优于固定长度','Parent-Child'], difficulty=3, frequency=4)),

RAG.append(rag('003','混合检索与 RRF','ai-rag','混合检索','recall',
  '什么是混合检索（Hybrid Search）？RRF 的作用是什么？',
  '**混合检索**：结合**稠密向量检索**（语义相似，能理解同义/语义相近）与**稀疏关键词检索**（如 BM25，精确匹配关键词、专有名词效果好），取长补短，提升召回质量。向量检索擅长语义但可能漏掉精确术语，BM25 擅长精确匹配但不懂语义。\n\n**RRF（Reciprocal Rank Fusion，倒数排名融合）**：一种融合多路检索结果排序的方法。对每个文档在各路结果中的排名 r，累加 1/(k+r)（k 为常数，通常 60）作为融合得分，据此重新排序。优点：无需归一化不同检索器的分数，简单鲁棒。\n\n**重排序（Reranker）**：在召回后，用 Cross-Encoder 等模型对 query 与候选文档做更精细的相关性打分并重新排序，提升 Top-K 精度（但增加延迟）。',
  '混合检索=向量+BM25；RRF 融合排名不需分数归一化；Rerank 用 Cross-Encoder 精排。三者常组合使用。',
  ['向量检索+BM25','RRF倒数排名融合','Reranker精排','Cross-Encoder'], difficulty=4, frequency=4)),

RAG.append(rag('004','RAG 评估指标','ai-rag','RAG评估','recall',
  '如何评估 RAG 系统的效果？有哪些关键指标和框架？',
  'RAG 评估需分**检索**与**生成**两方面：\n\n**检索质量**：\n- **Recall@K**：相关文档是否被召回；\n- **Precision@K**：召回文档中相关的比例；\n- **MRR/MAP/NDCG**：排序质量指标。\n\n**生成质量**：\n- **忠实度（Faithfulness）**：答案是否基于检索到的上下文（有无幻觉）；\n- **答案相关性（Answer Relevancy）**：答案是否切题；\n- **上下文相关性/精确率**：检索内容的相关程度。\n\n**评估框架**：RAGAS、ARES、TruLens 等，可用 LLM 作为评审（LLM-as-a-Judge）自动打分。\n\n**实践**：构建**黄金测试集**（问题-标准答案-参考文档），定期回归评测；人工评估兜底。',
  'RAG 评估核心：检索看 Recall/NDCG，生成看 Faithfulness（抗幻觉）与 Relevancy。RAGAS 是常用框架。',
  ['Recall@K检索','忠实度抗幻觉','答案相关性','RAGAS框架'], difficulty=4, frequency=3)),

# ==================== Agent ====================
ag = mk('tech-agent', 'Agent 与大模型应用', 'LLM Agent / 大模型应用')
AGENT = []
AGENT.append(ag('001','Agent 的核心组成','ai-agent','Agent原理','recall',
  '一个 LLM Agent 通常由哪些核心组件构成？Agent 与工作流（Workflow）有何区别？',
  '**Agent 核心组件**：\n1. **大模型（LLM）**：作为"大脑"，负责推理、规划与决策；\n2. **规划（Planning）**：任务分解、制定计划、反思（Reflection/ReAct）；\n3. **记忆（Memory）**：短期记忆（上下文窗口）与长期记忆（向量库存储）；\n4. **工具（Tools）**：Function Calling / Tool Calling，调用外部 API、数据库、代码执行器；\n5. **行动（Action）**：执行工具调用并与环境交互。\n\n**主流范式**：ReAct（推理+行动交替）、Plan-and-Execute（先规划再执行）、Reflection（自我反思迭代）。\n\n**Agent vs Workflow**：\n- **Workflow**：流程由人预先**硬编码**定义，路径固定、可预测；\n- **Agent**：由 LLM **动态决定**调用哪些工具、执行顺序，自主性更强但不确定性更高。\n\n**实践**：优先用简单方案，能用 Workflow 解决就不必用 Agent；Agent 适合路径难以预定义的开放任务。',
  'Agent 五要素：LLM+规划+记忆+工具+行动。ReAct 是经典范式。Agent 更自主但更难控，工程上"能简单不复杂"。',
  ['LLM+规划+记忆+工具+行动','ReAct','Agent vs Workflow','自主性vs可控性'], frequency=5)),

AGENT.append(ag('002','Function Calling 机制','ai-agent','工具调用','recall',
  'Function Calling（工具调用）的工作原理是什么？',
  '**工作原理**：\n1. **定义工具**：向 LLM 提供工具的 JSON Schema 描述（名称、参数、用途）；\n2. **模型决策**：LLM 理解用户意图后，不直接生成文本回答，而是输出一个**结构化的工具调用请求**（工具名 + 参数 JSON）；\n3. **执行工具**：应用侧解析该请求，实际调用对应函数/API，获得结果；\n4. **结果回填**：把工具执行结果作为消息回传给 LLM；\n5. **生成回答**：LLM 基于工具结果生成最终自然语言回答。\n\n**关键点**：LLM 本身**不执行**函数，它只是"决定调用哪个函数及参数"，真正的执行在应用侧。工具描述的质量直接影响调用准确率。',
  '易错点：很多人以为 LLM 直接执行函数。正确理解是 LLM 输出调用意图（结构化参数），应用执行后回填结果。工具 Schema 描述要清晰。',
  ['LLM输出结构化调用','应用侧执行函数','结果回填生成回答','Schema描述质量'], difficulty=3, frequency=4)),

AGENT.append(ag('003','MCP 协议','ai-agent','MCP','single',
  'MCP（Model Context Protocol）的主要作用是什么？',
  [('A','一种大模型微调方法'),
   ('B','一种向量数据库索引算法'),
   ('C','标准化大模型应用与外部工具/数据源之间连接的开放协议'),
   ('D','一种提示词工程技巧')],
  'C',
  '- C 对：**MCP（模型上下文协议）**是 Anthropic 提出的**开放协议**，标准化了 AI 应用（客户端）与外部工具、数据源（服务器）之间的通信方式，让不同 LLM 应用能以统一方式接入各种能力（文件、数据库、API 等），类似"AI 应用的 USB-C 接口"。\n- A 错：微调是训练方法（LoRA/SFT 等）。\n- B 错：索引算法如 HNSW/IVF。\n- D 错：提示词工程是另一领域。\n\n**核心概念**：MCP Server（提供工具/资源/提示）、MCP Client（宿主应用）、传输层（stdio/SSE）。',
  ['MCP=标准化连接协议','AI应用的USB-C','MCP Server/Client','Tools/Resources/Prompts'], difficulty=3, frequency=4)),

AGENT.append(ag('004','ReAct 范式','ai-agent','ReAct','recall',
  'ReAct 范式是什么？它解决了什么问题？',
  '**ReAct = Reasoning + Acting（推理 + 行动）**。\n\n**核心思想**：让 LLM 以"思考（Thought）→ 行动（Action）→ 观察（Observation）"的循环方式工作：\n1. **Thought**：模型推理当前状况、下一步该做什么；\n2. **Action**：调用工具执行操作；\n3. **Observation**：获取工具执行结果；\n4. 重复循环，直到得出最终答案。\n\n**解决的问题**：\n- 让模型能**与外部工具交互**获取实时信息（纯推理无法访问外部世界）；\n- 通过显式推理链提升决策的可解释性与准确性；\n- 相比纯 Action（无推理）更稳健，相比纯 Reasoning（CoT，无法行动）能力更强。\n\n**应用**：是主流 Agent 框架的基础范式（如 LangChain Agent）。',
  'ReAct = 边想边做，Thought/Action/Observation 循环。它让模型既能推理又能用工具，是 Agent 的经典范式。',
  ['Reasoning+Acting','Thought→Action→Observation','可解释性','Agent基础范式'], difficulty=3, frequency=4)),

# ==================== 分布式 ====================
dist = mk('tech-distributed', '分布式与系统设计', '分布式系统')
DIST = []
DIST.append(dist('001','CAP 定理','dist-theory','CAP定理','single',
  'CAP 定理中的 C、A、P 分别指什么？分布式系统在分区容错时如何选择？',
  [('A','C=一致性，A=可用性，P=分区容错；网络分区时必须在 C 和 A 间取舍'),
   ('B','C=缓存，A=认证，P=性能'),
   ('C','三者可同时满足'),
   ('D','C=一致性，A=可用性，P=性能')],
  'A',
  '- A 对：**CAP 定理**——**C（Consistency）一致性**：所有节点看到相同数据；**A（Availability）可用性**：每次请求都能获得响应（不保证最新）；**P（Partition tolerance）分区容错**：网络分区时系统仍能运行。分布式系统必须容忍分区（P 必然），因此只能在 **C 和 A 之间二选一**：CP 系统（如 ZooKeeper、HBase）保证一致性，分区时拒绝服务；AP 系统（如 Cassandra、Eureka）保证可用性，可能返回旧数据。\n- B、D 错：定义错误。\n- C 错：三者不可同时满足。\n\n**BASE 理论**是 AP 的延伸：基本可用（Basically Available）、软状态（Soft state）、最终一致性（Eventually consistent）。',
  ['C一致性/A可用性/P分区容错','分区时C与A二选一','CP vs AP','BASE=最终一致'], difficulty=3, frequency=5)),

DIST.append(dist('002','分布式事务方案','dist-transaction','分布式事务','recall',
  '分布式事务有哪些常见解决方案？各自适用什么场景？',
  '**常见方案**：\n\n1. **2PC（两阶段提交）**：协调者主导的准备+提交两阶段，强一致但阻塞、性能差、协调者单点。\n2. **3PC（三阶段提交）**：增加 CanCommit 阶段，减少阻塞，但仍复杂。\n3. **TCC（Try-Confirm-Cancel）**：业务层面实现三个操作，性能好但代码侵入大、需实现补偿逻辑。\n4. **Saga**：长事务拆分为多个本地事务，每个配一个补偿事务，失败时逆向补偿；适合长流程。\n5. **本地消息表 / 事务消息**（如 RocketMQ）：把消息与本地事务绑定，异步保证最终一致性，解耦、性能好。\n6. **Seata AT 模式**：基于 undo_log 自动生成补偿，对业务侵入小。\n\n**选择**：强一致用 2PC/XA；高并发最终一致用消息队列/事务消息；复杂业务用 TCC/Saga。多数互联网场景选择**最终一致性**（BASE）而非强一致。',
  '面试常问"如何保证分布式事务"，要能对比 2PC/TCC/Saga/消息事务的优缺点。核心权衡：一致性强度 vs 性能 vs 复杂度。',
  ['2PC强一致','TCC业务补偿','Saga长事务','消息事务最终一致','Seata'], difficulty=4, frequency=5)),

DIST.append(dist('003','限流算法','dist-design','限流','recall',
  '常见的限流算法有哪些？滑动窗口和令牌桶的区别是什么？',
  '**常见限流算法**：\n1. **固定窗口计数**：单位时间内计数，超过阈值拒绝；简单但有"临界突变"问题（窗口边界瞬间流量翻倍）。\n2. **滑动窗口计数**：把窗口细分小格，滑动统计，缓解临界问题，精度更高。\n3. **漏桶（Leaky Bucket）**：请求如水流注入桶，桶以固定速率漏出，超出容量溢出；**强制恒定速率**，平滑流量。\n4. **令牌桶（Token Bucket）**：以固定速率往桶里放令牌，请求需取令牌才能通过；**允许一定突发**（桶内可积累令牌），更灵活。\n\n**区别**：漏桶严格控制输出速率（平滑但不允许突发）；令牌桶允许突发流量（只要桶内有令牌），更适合互联网场景。\n\n**分布式限流**：基于 Redis + Lua 实现原子计数，或用 Sentinel 等组件。',
  '高频考点：令牌桶允许突发、漏桶强制平滑；固定窗口有临界问题。Guava RateLimiter 用的是令牌桶。',
  ['固定/滑动窗口','漏桶恒定速率','令牌桶允许突发','Redis+Lua分布式限流'], difficulty=3, frequency=4)),

DIST.append(dist('004','一致性哈希','dist-design','一致性哈希','recall',
  '一致性哈希解决了什么问题？它的原理是什么？虚拟节点有何作用？',
  '**解决的问题**：普通哈希取模（hash(key) % N）在节点数量 N 变化时，会导致几乎所有数据重新映射，缓存大面积失效。一致性哈希使节点增减时**只有少量 key 需要迁移**。\n\n**原理**：把整个哈希值空间组织成一个**环**（0~2^32-1），节点按哈希值映射到环上；数据 key 也映射到环上，**顺时针找到的第一个节点**即为其存储节点。当增加/删除一个节点时，只影响该节点在环上逆时针相邻区间的数据，其他数据不受影响。\n\n**虚拟节点**：为解决**数据倾斜**（节点分布不均导致负载不均），为每个物理节点生成多个虚拟节点映射到环上，使数据分布更均匀。\n\n**应用**：Redis Cluster、Memcached 客户端分片、分布式存储（如 Dynamo）等。',
  '一致性哈希核心：哈希环+顺时针寻址；增减节点只影响相邻区间；虚拟节点解决数据倾斜。这是分布式缓存必考题。',
  ['哈希环','顺时针寻址','节点增减少迁移','虚拟节点解决倾斜'], difficulty=4, frequency=4)),

def build(pack_id, name, questions, applicable):
    return {
        'schemaVersion': 1, 'packId': pack_id, 'name': name, 'module': 'tech',
        'version': 1, 'updatedAt': DATE,
        'source': {'name': '官方文档与公开技术资料', 'url': '',
                   'license': '依据公开知识原创整理改编'},
        'questions': questions,
    }

if __name__ == '__main__':
    root = os.path.dirname(os.path.dirname(os.path.dirname(os.path.abspath(__file__))))
    packs = os.path.join(root, 'assets', 'question_bank', 'packs')
    for pid, name, qs, applicable in [
        ('tech-redis', 'Redis 与缓存', REDIS, 'Redis 7.x'),
        ('tech-rag', 'RAG 检索增强生成', RAG, 'LLM 应用 / RAG 系统'),
        ('tech-agent', 'Agent 与大模型应用', AGENT, 'LLM Agent / 大模型应用'),
        ('tech-distributed', '分布式与系统设计', DIST, '分布式系统'),
    ]:
        out = os.path.join(packs, f'{pid}.json')
        with open(out, 'w', encoding='utf-8') as f:
            json.dump(build(pid, name, qs, applicable), f, ensure_ascii=False, indent=2)
            f.write('\n')
        print(f'wrote {out}: {len(qs)} questions')
