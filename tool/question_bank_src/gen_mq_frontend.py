# -*- coding: utf-8 -*-
"""补齐完全空白大类：消息中间件(mq)、前端开发(frontend)。"""
from qbank_lib import Pack

# ============================================================ 消息中间件
mq = Pack('tech-mq', '消息中间件', 'tech', 'RabbitMQ 3.12 / RocketMQ 5.x / Kafka 3.x')

# --- mq-basics ---
mq.q('mq','mq-basics','消息队列作用','recall','为什么使用消息队列？有哪些典型场景',
 '使用消息队列（MQ）的核心目的是**解耦、异步、削峰填谷**。\n\n- **解耦**：生产者只把消息投递到 MQ，无需知道有哪些消费者、消费者是否在线。新增消费者不需要改生产者代码。\n- **异步**：把非核心、耗时的操作（发短信、写日志、通知）放到消费者异步执行，缩短主流程响应时间。\n- **削峰填谷**：突发流量先写入 MQ，消费者按自身能力平稳消费，避免瞬时高峰压垮数据库。\n\n**典型场景**：订单创建后通知库存/优惠券/物流；日志采集（Kafka）；秒杀削峰；事件驱动架构；数据管道与流处理。\n\n**代价**：引入复杂度——消息丢失、重复消费、顺序性、最终一致性、运维成本等问题都需要处理。',
 '面试高频。记住三个关键词：解耦、异步、削峰。同时要能主动说出引入 MQ 带来的副作用，体现权衡思维。',
 ['解耦/异步/削峰填谷','事件驱动与日志采集','代价：丢失/重复/顺序/一致性']),

mq.q('mq','mq-basics','RabbitMQ 核心概念','recall','RabbitMQ 的核心概念有哪些？消息是如何流转的',
 '**核心概念**：\n- **Producer**：生产者，投递消息。\n- **Broker**：RabbitMQ 服务实例。\n- **Virtual Host**：虚拟主机，逻辑隔离，类似命名空间。\n- **Exchange（交换机）**：接收生产者消息，按路由规则转发到队列。\n- **Queue**：存储消息的队列。\n- **Binding**：Exchange 与 Queue 之间的绑定关系，带 Routing Key。\n- **Consumer**：消费者，从队列取消息。\n\n**流转**：Producer → Exchange →（按 routing key 与 binding 匹配）→ Queue → Consumer。\n\n注意：RabbitMQ 生产者**不直接投递到队列**，必须经过 Exchange；这是它与 Kafka 的重要区别。',
 '强调"消息先到 Exchange 再到 Queue"，这是 RabbitMQ 与 Kafka（直接写 Topic/Partition）的本质差异。',
 ['Producer→Exchange→Queue→Consumer','Virtual Host 做隔离','Binding + Routing Key 决定路由']),

mq.q('mq','mq-basics','RabbitMQ 交换机类型','single','RabbitMQ 中，哪种 Exchange 会忽略 Routing Key，把消息广播到所有绑定的队列',
 [('A','direct'),('B','fanout'),('C','topic'),('D','headers')], 'B',
 '- B 对：**fanout** 交换机不检查 routing key，把消息广播到所有绑定的队列，速度最快。\n- A 错：direct 按 routing key **完全匹配**路由。\n- C 错：topic 按 routing key **模式匹配**（`*` 匹配一个单词，`#` 匹配零或多个单词）。\n- D 错：headers 按消息头（headers 属性）匹配，较少使用。\n\n补充：还有 default exchange（空名 direct，routing key 即队列名）。',
 ['fanout=广播忽略routingkey','direct=精确匹配','topic=模式匹配 *与#'], difficulty=2),

mq.q('mq','mq-basics','Kafka 架构','recall','Kafka 的架构由哪些部分组成？Topic、Partition、Consumer Group 的关系是什么',
 '**核心组成**：\n- **Producer**：生产消息。\n- **Broker**：Kafka 服务器节点，一个集群由多个 Broker 组成。\n- **Topic**：消息的逻辑分类（主题）。\n- **Partition**：Topic 的物理分片，每个 Partition 是一个**有序、不可变**的追加日志，分布在不同 Broker 上。\n- **Consumer Group**：消费者组，组内消费者共同消费一个 Topic。\n- **Offset**：消费者在 Partition 中的消费位置。\n- **Controller / KRaft**：集群元数据管理（新版本用 KRaft 取代 Zookeeper）。\n\n**关系**：一个 Topic 有多个 Partition；**同一个 Partition 在同一时刻只能被同一 Consumer Group 中的一个消费者消费**（保证组内分区内有序）；不同 Consumer Group 之间互不影响，各自维护 offset。\n\n**存储**：Partition 分为多个 Segment（`.log` + `.index`），支持顺序写磁盘，性能高。',
 'Kafka 面试必考。核心结论：分区是并行度单位；组内一个分区只归一个消费者；不同组独立消费。',
 ['Topic→多个Partition','组内分区独占消费','Offset 由消费者维护','顺序写磁盘性能高'], difficulty=4, frequency=5),

mq.q('mq','mq-basics','Kafka 消费者组','single','关于 Kafka 消费者组（Consumer Group），下列说法正确的是',
 [('A','同一消费者组内，多个消费者可以同时消费同一个分区以提升吞吐'),
  ('B','同一分区在同一时刻只能被同一消费者组中的一个消费者消费'),
  ('C','消费者组的 offset 由 Broker 强制指定，消费者不能修改'),
  ('D','一个 Topic 只能被一个消费者组消费')], 'B',
 '- B 对：这是 Kafka 实现**分区内有序**的关键约束。\n- A 错：同组内一个分区只能被一个消费者消费；想提升吞吐应增加**分区数**。\n- C 错：offset 由消费者提交（可自动/手动），也可通过 `kafka-consumer-groups.sh` 重置。\n- D 错：多个消费者组可独立消费同一 Topic，各自维护 offset（发布/订阅语义）。',
 ['分区独占','消费者数>分区数会空闲','多组独立消费','offset可提交与重置'], difficulty=3, frequency=4),

mq.q('mq','mq-basics','RocketMQ 架构','recall','RocketMQ 的核心架构组件有哪些？与 Kafka 有何主要区别',
 '**核心组件**：\n- **NameServer**：轻量级的元数据/路由注册中心，无状态、节点间互不通信（对比 Kafka 依赖 Controller/ZK）。\n- **Broker**：消息存储与转发节点，分 Master/Slave。\n- **Producer / Consumer**：支持生产组、消费组。\n- **Topic / MessageQueue**：一个 Topic 在多个 Broker 上 distributed 为多个 MessageQueue（类似 Kafka 分区）。\n\n**与 Kafka 的主要区别**：\n- 路由中心：RocketMQ 用 NameServer（简单、无选举），Kafka 新版用 KRaft、旧版用 Zookeeper。\n- 事务消息：RocketMQ 原生支持**事务消息**（半消息 + 本地事务回查），Kafka 靠事务 API 实现较复杂。\n- 延迟消息：RocketMQ 支持**指定延迟级别**，Kafka 需自行实现。\n- 顺序消息：RocketMQ 支持分区顺序（MessageQueueSelector）与全局顺序。\n- 语言与生态：Kafka 生态（流处理）更强，RocketMQ 在电商/交易场景的可靠性特性更丰富。',
 '对比类问题要能说出"路由中心、事务消息、延迟消息"三个关键差异点。',
 ['NameServer 无状态','原生事务消息','延迟消息级别','对比Kafka流处理生态'], difficulty=4),

mq.q('mq','mq-basics','消息模型对比','recall','队列模型（RabbitMQ）与发布订阅模型（Kafka）有什么区别',
 '**队列模型（Queue）**：\n- 消息投递到队列，多个消费者竞争消费，**一条消息只被一个消费者消费**（点对点）。\n- 适合任务分发、工作队列场景。\n\n**发布/订阅模型（Topic）**：\n- 消息发布到 Topic，多个订阅者**各自收到一份完整消息**。\n- Kafka 用 Consumer Group 统一两种模型：\n  - 组内 = 队列模型（竞争消费，一条消息只给组内一个消费者）；\n  - 组间 = 发布订阅（每个组都收到全量）。\n\n**RabbitMQ** 通过不同类型的 Exchange（fanout/topic/direct）实现发布订阅；**Kafka** 天然基于 Topic + 分区日志模型。',
 'Kafka 用消费者组统一了队列与发布订阅两种模型，这是常被追问的点。',
 ['队列=点对点','发布订阅=多副本','Kafka用消费者组统一','RabbitMQ靠Exchange类型'], difficulty=3),

mq.q('mq','mq-basics','Pulsar 架构','recall','Apache Pulsar 的架构有什么特点？它与 Kafka 的核心差异是什么',
 '**Pulsar 特点**：\n- **存算分离**：Broker（无状态计算层）+ Apache BookKeeper（分布式存储层），扩容计算与存储互不影响。\n- **分层存储**：冷数据自动下沉到对象存储（S3 等），降低成本。\n- **多租户**：原生支持租户、命名空间隔离。\n- **统一模型**：同时支持队列（Shared/Key_Shared订阅）和流（Exclusive/Failover订阅）语义。\n- **Geo 复制**：原生跨地域复制。\n\n**与 Kafka 的核心差异**：Kafka 是**存算一体**（Broker 本地磁盘存储分区），扩容需要数据迁移（rebalance）；Pulsar 存算分离，扩容更灵活但架构更复杂、组件更多（Broker/BookKeeper/Zookeeper）。',
 'Pulsar 属于加分项。抓住"存算分离 + BookKeeper + 分层存储"三个关键词即可。',
 ['存算分离','BookKeeper 存储','分层存储降成本','多租户/Geo复制'], difficulty=4, frequency=2),

# --- mq-reliability ---
mq.q('mq','mq-reliability','消息丢失','recall','消息可能在哪些环节丢失？如何保证消息不丢失',
 '消息丢失可能发生在**三个阶段**：\n\n**1. 生产阶段**（Producer → Broker）\n- RabbitMQ：开启 **publisher confirm**（生产者确认）/ 事务机制。\n- Kafka：`acks=all` + `min.insync.replicas>=2` + 重试（`retries`）+ 幂等生产者。\n\n**2. 存储阶段**（Broker）\n- RabbitMQ：队列/交换机/消息设置**持久化**（durable），消息投递模式设为 persistent。\n- Kafka：副本机制（replication.factor>1），**刷盘策略**，关闭 `unclean.leader.election`。\n- 注意：RabbitMQ 仅持久化队列不够，消息本身也要持久化；且写入后未刷盘宕机仍可能丢（可用镜像队列/Quorum Queue）。\n\n**3. 消费阶段**（Broker → Consumer）\n- 关闭**自动 ACK**，改为业务处理成功后**手动 ACK**。\n- Kafka 关闭 `enable.auto.commit`，手动提交 offset。\n- 处理失败要重试或投递到死信队列，不能直接 ACK。',
 '三段论是标准答法：生产确认、存储持久化+副本、消费手动ACK。要能说出具体配置参数。',
 ['生产:confirm/acks=all','存储:持久化+副本','消费:手动ACK','失败重试/死信'], difficulty=4, frequency=5),

mq.q('mq','mq-reliability','重复消费与幂等','recall','为什么会出现消息重复消费？如何保证消费幂等',
 '**重复原因**：\n- 网络抖动导致 ACK 丢失，Broker 重投。\n- 消费者处理成功但宕机，offset 未提交，重启后重投。\n- 生产者重试（如未收到 confirm 而重发）。\n\n**幂等方案**：\n- **全局唯一消息 ID**：生产者为每条消息生成唯一 ID，消费者用 Redis `SETNX` 或数据库唯一索引去重，处理前先判断是否已消费。\n- **数据库唯一键约束**：利用业务主键/唯一索引，重复插入会失败（如订单号唯一）。\n- **状态机/条件更新**：`UPDATE ... WHERE status=预期状态`，只有状态匹配才处理（CAS 思想）。\n- **去重表**：记录已处理的消息 ID，与业务处理在**同一事务**中提交，保证原子性。\n- 数据库天然幂等操作：按主键查、按唯一键删。\n\n**关键点**：去重判断与业务处理必须**原子化**，否则并发下仍可能重复。',
 '重复消费不可避免（至少一次投递语义），重点是业务幂等。要强调"去重与业务在同一事务"。',
 ['重复因ACK丢失/重试','唯一消息ID+SETNX','唯一键/状态机/去重表','去重与业务同事务'], difficulty=4, frequency=5),

mq.q('mq','mq-reliability','消息顺序性','recall','如何保证消息的顺序性？局部有序与全局有序有何区别',
 '**顺序性保证**：\n\n**RabbitMQ**：单个队列天然 FIFO，但多个消费者并发消费会乱序。方案：\n- 把需要顺序的消息发到**同一个队列**，用**单一消费者**消费；\n- 或对消息按 key 分组，同一 key 路由到同一队列（类似分区）。\n\n**Kafka**：\n- **分区内有序**：同一 Partition 内消息有序。把同一业务 key（如订单 ID）的消息发到**同一 Partition**（指定 key 或自定义分区器），且分区内单消费者顺序处理。\n- **全局有序**：只能设置 **1 个 Partition**（牺牲并发度）。\n\n**注意**：一旦引入**失败重试**或**并发消费**，顺序可能被破坏——重试消息应保证仍进入同一分区/队列；消费端可用内存队列按 key 分发 + 单线程处理。\n\n**结论**：多数业务只需**局部有序**（同一订单、同一用户内有序），通过"业务 key 分区 + 分区内串行"实现。',
 '顺序性的核心是"业务 key 分区 + 分区内单线程"。全局有序=单分区，代价是低吞吐。',
 ['分区内有序','业务key定分区','全局有序=单分区','重试不破坏顺序'], difficulty=4),

mq.q('mq','mq-reliability','Kafka acks','single','Kafka 生产者 acks 参数，哪个设置可靠性最高（牺牲吞吐）',
 [('A','acks=0'),('B','acks=1'),('C','acks=all'),('D','acks=-1 表示不确认')], 'C',
 '- C 对：`acks=all`（等价于 `-1`）要求所有 ISR 副本都确认写入，可靠性最高，延迟也最高。\n- A 错：`acks=0` 不等待任何确认，吞吐最高但可能丢消息。\n- B 错：`acks=1` 只要 Leader 确认，Leader 宕机且副本未同步时会丢消息。\n- D 错：`acks=-1` 等价于 `all`，不是"不确认"。\n\n补充：应配合 `min.insync.replicas>=2` 使用，否则 ISR 只有 Leader 时 `acks=all` 退化为 `acks=1`。',
 ['acks=all最可靠','acks=0最快易丢','配合min.insync.replicas','-1等价all'], difficulty=3),

mq.q('mq','mq-reliability','可靠性多选题','multiple','下列关于消息可靠性的说法，正确的有哪些',
 [('A','RabbitMQ 开启 publisher confirm 可确认消息是否到达 Broker'),
  ('B','消费者使用自动 ACK 更可靠，能避免消息丢失'),
  ('C','Kafka 的 acks=all 配合 min.insync.replicas 可提升可靠性'),
  ('D','消费失败直接 ACK 会造成消息丢失')], ['A','C','D'],
 '- A 对：publisher confirm 是 RabbitMQ 的生产者确认机制。\n- B 错：自动 ACK 在业务处理失败时消息已被确认，会**丢消息**；应改为手动 ACK。\n- C 对：两者配合避免 ISR 退化的丢消息风险。\n- D 对：失败还 ACK，Broker 认为消费成功，消息无法重试，确实丢失。',
 ['自动ACK易丢消息','confirm/acks=all提升可靠','失败不ACK或进死信'], difficulty=3),

mq.q('mq','mq-reliability','RabbitMQ 持久化','recall','RabbitMQ 如何实现消息持久化？仅持久化队列够吗',
 '**不够。** RabbitMQ 要实现消息持久化需三要素同时满足：\n\n1. **Exchange 持久化**：声明时 `durable=true`。\n2. **Queue 持久化**：声明时 `durable=true`。\n3. **Message 持久化**：发布时 `delivery_mode=2`（persistent）。\n\n只持久化队列，消息本身仍是瞬时的，Broker 重启后消息丢失。\n\n**更深一层**：即使都持久化，消息写入后若未刷盘就宕机，仍可能丢失。解决方案：\n- 使用 **Quorum Queue**（仲裁队列，基于 Raft，替代老的镜像队列）；\n- 等待 confirm 后再认为写入成功；\n- 权衡性能：强制刷盘（`fsync`）降低吞吐。\n\n**结论**：持久化是"尽力而为"，配合生产者 confirm + 消费者手动 ACK + 集群副本，才能构建高可靠链路。',
 '常考陷阱："设了 durable=true 就不丢消息"是错的。要答出三要素和刷盘的局限。',
 ['Exchange/Queue/Message 三持久化','delivery_mode=2','Quorum Queue 副本','confirm+手动ACK'], difficulty=4),

mq.q('mq','mq-reliability','Exactly-Once','judge','消息中间件本身天然保证 Exactly-Once（恰好一次）投递，业务无需做任何处理',
 [('A','正确'),('B','错误')], 'B',
 '错误。主流 MQ 默认提供的是 **At-Least-Once（至少一次）**或 **At-Most-Once（至多一次）**语义：\n- Kafka 支持幂等生产者和事务，可实现**流处理层面**的 Exactly-Once；\n- RabbitMQ 不提供端到端 Exactly-Once。\n\n真正的业务 Exactly-Once 通常需要**业务层幂等**（唯一 ID/去重表/状态机）配合，且去重与业务处理要在同一事务中，才能保证效果上"恰好一次"。',
 '判断题高频陷阱。记住：MQ 不天然保证恰好一次，业务幂等是最后一公里。',
 ['默认至少一次','业务幂等是关键','Kafka事务仅流处理层面'], difficulty=3),

# --- mq-advanced ---
mq.q('mq','mq-advanced','消息积压','recall','线上出现消息积压（消费跟不上生产）如何处理',
 '**排查**：先定位是生产突增、消费变慢（下游 DB 慢、消费逻辑重），还是消费者挂了。\n\n**应急处理**：\n1. **扩容消费者**：增加消费者实例数（不超过分区数/队列数），提升并发。\n2. **扩容分区**：Kafka 增加 Topic 分区数（会触发重平衡，需评估）。\n3. **临时绕过**：把积压消息**转发到新 Topic**，用更多消费者"暴力"消费，原业务慢慢处理。\n4. **优化消费逻辑**：批量消费、批量写库、异步化处理、去掉非必要调用。\n5. **限流生产者**：必要时对生产端降级/限流，从源头减量。\n6. **跳过非关键消息**：对可丢失的消息（如日志）直接重置 offset 跳过。\n\n**事后**：监控 lag（消费延迟）设置告警，容量规划，消费幂等保证扩容安全。\n\n**注意**：扩容消费者时若消费逻辑非幂等，重复处理风险上升，务必先确认幂等。',
 '积压处理的核心思路："扩消费端 + 临时 Topics 分流 + 优化下游 + 生产端限流"。要提监控 lag。',
 ['扩消费者/分区','临时Topic分流','优化消费逻辑','生产限流+监控lag'], difficulty=4, frequency=4),

mq.q('mq','mq-advanced','死信队列','recall','什么是死信队列（DLX）？消息在哪些情况下会进入死信队列',
 '**死信（Dead Letter）**：消息因某种原因无法被正常消费，被投递到专门的交换机/队列（死信交换机 DLX + 死信队列 DLQ）。\n\n**进入死信的三种情况**：\n1. **消息被拒绝**：消费者 `basic.reject` / `basic.nack` 且 `requeue=false`。\n2. **消息过期**：消息或队列设置了 TTL，超时未被消费。\n3. **队列满**：队列达到最大长度（`x-max-length`），新消息被丢弃时进入死信。\n\n**典型应用**：\n- **延迟队列**：消息设置 TTL + 过期后进死信交换机，消费者监听死信队列实现延迟处理（如订单 30 分钟未支付取消）。\n- **异常隔离**：处理失败的消息进入死信队列，人工排查或专门补偿，避免阻塞主流程。\n\n**注意**：RocketMQ 用 `%DLQ%` 重试死信机制，Kafka 通常靠业务实现（重试 Topic + DLQ Topic）。',
 '死信三种原因要记牢：拒收、过期、队列满。延迟队列是死信队列的经典应用。',
 ['拒收nack/过期TTL/队列满','DLX+DLQ','延迟队列实现','异常隔离'], difficulty=4),

mq.q('mq','mq-advanced','延迟消息','recall','实现延迟消息有哪些方案？各自优缺点',
 '**常见方案**：\n\n1. **RabbitMQ：TTL + 死信交换机**\n   - 消息设 TTL，过期后进入 DLX，消费者监听死信队列。\n   - 缺点：队列级 TTL 会有**队头阻塞**（前面的长 TTL 消息挡住后面短 TTL 的）；要精确到每条消息需独立队列或用插件。\n\n2. **RabbitMQ：延迟消息插件**（rabbitmq-delayed-message-exchange）\n   - 支持按消息设置延迟时间，基于交换机实现，无队头阻塞。\n\n3. **RocketMQ：定时/延迟消息**\n   - 原生支持固定延迟级别（1s~2h），新版支持任意时间定时。实现：定时器扫描 + 投递到真实 Topic。\n   - 优点：简单可靠；缺点：延迟级别固定（旧版）。\n\n4. **Kafka：延迟 Topic + 时间轮**\n   - 写延迟 Topic，由定时任务/时间轮扫描到期后投递到业务 Topic。\n\n5. **Redis：ZSet（有序集合）**\n   - score = 到期时间戳，轮询 `ZRANGEBYSCORE` 取出到期任务。\n   - 简单但需自己实现可靠性与分布式。\n\n6. **数据库轮询**：扫描到期记录，简单但性能差。\n\n**选择**：RabbitMQ 场景用插件或 TTL+DLX；RocketMQ 原生最省心；Redis ZSet 适合中小规模定时任务。',
 '要能对比方案。关键区分：TTL+DLX 的队头阻塞问题、RocketMQ 延迟级别、Redis ZSet 轮询。',
 ['TTL+DLX有队头阻塞','延迟插件更精确','RocketMQ原生延迟级别','Redis ZSet轮询'], difficulty=4),

mq.q('mq','mq-advanced','事务消息','recall','RocketMQ 事务消息的原理是什么？如何解决本地事务与消息发送的一致性问题',
 '**要解决的问题**：本地事务执行成功但消息发送失败，或消息发出但本地事务回滚 —— 导致数据不一致。\n\n**RocketMQ 事务消息流程（两阶段提交 + 回查）**：\n1. **发送半消息（Half Message）**：消息先投递到 Broker，但对消费者**不可见**。\n2. **执行本地事务**： Producer 执行本地 DB 事务。\n3. **提交/回滚**：根据本地事务结果向 Broker 发送 Commit（消息变为可消费）或 Rollback（删除半消息）。\n4. **事务回查**：若 Producer 在第 3 步宕机，Broker 会**定时回查** Producer 本地事务状态（通过 TransactionListener.checkLocalTransaction），再决定提交或回滚。\n\n**关键点**：\n- 半消息对消费者不可见，避免本地事务未完成就被消费。\n- 回查机制保证宕机场景的一致性兜底。\n- 消费者仍需保证幂等（消息可能重复投递）。\n\n**适用**：分布式事务的最终一致性方案（如订单创建 + 扣库存通知）。',
 '事务消息 = 半消息 + 本地事务 + 提交/回滚 + 回查。回查机制是区别于普通两阶段的关键。',
 ['半消息对消费者不可见','本地事务后提交/回滚','Broker回查兜底','消费端仍需幂等'], difficulty=5, frequency=4),

mq.q('mq','mq-advanced','事务消息流程','single','RocketMQ 事务消息中，半消息（Half Message）的状态是',
 [('A','立即对消费者可见'),('B','对消费者不可见，等待本地事务结果后再决定提交或回滚'),
  ('C','直接丢弃'),('D','进入死信队列')], 'B',
 '- B 对：半消息投递后存储在 Broker，但对消费者**不可见**，直到生产者根据本地事务结果发送 Commit 才变为可消费。\n- A 错：若立即可见，本地事务未完成时就被消费，会导致不一致。\n- C、D 错：半消息既不会直接丢弃也不会进死信，需等待 Commit/Rollback 或回查。\n\n补充：若长时间未确认，Broker 会发起事务回查。',
 ['半消息不可见','Commit后才可消费','超时回查'], difficulty=3),

mq.q('mq','mq-advanced','死信队列判断','judge','RabbitMQ 中，消息被消费者 basic.nack 且 requeue=true 时，会直接进入死信队列',
 [('A','正确'),('B','错误')], 'B',
 '错误。消息进入死信队列的条件之一是被 `basic.reject`/`basic.nack` 且 **requeue=false**（不重新入队）。\n\n若 `requeue=true`，消息会被**重新放回原队列**，等待再次投递，不会进入死信队列。\n\n死信的三种条件：拒收且 requeue=false、TTL 过期、队列满。',
 'nack/reject 的 requeue 参数是关键：true 重回队列，false 才可能进死信。',
 ['requeue=false才进死信','requeue=true重新入队'], difficulty=3),

mq.q('mq','mq-advanced','顺序消息实现','recall','RocketMQ 如何保证顺序消息？全局顺序与分区顺序有何区别',
 '**分区顺序（默认说的顺序消息）**：\n- 生产端：实现 `MessageQueueSelector`，把**同一业务 key**（如订单 ID）的消息投递到**同一个 MessageQueue**。\n- 消费端：使用 `MessageListenerOrderly`（顺序监听）， RocketMQ 对同一队列加锁，保证单线程顺序消费。\n- 特点：不同队列之间并行，吞吐较高；同一 key 内有序。\n\n**全局顺序**：\n- 把 Topic 的**读写队列数都设为 1**，所有消息进入同一队列，消费端顺序消费。\n- 特点：严格全局有序，但吞吐极低（单分区），生产环境慎用。\n\n**注意**：\n- 顺序消费时，消费失败不能简单 requeue 到队尾（会乱序），RocketMQ 会挂起该队列等待重试。\n- 异步发送消息不保证顺序，要用同步发送。',
 '分区顺序=同key同队列+MessageListenerOrderly；全局顺序=单队列。要提顺序消费失败的处理差异。',
 ['同key同MessageQueue','MessageListenerOrderly','全局顺序=单队列','同步发送'], difficulty=4),

# ============================================================ 前端开发
fe = Pack('tech-frontend', '前端开发', 'tech', 'Vue 3 / ES2022 主流版本')

# --- fe-vue ---
fe.q('frontend','fe-vue','Vue2与Vue3响应式','recall','Vue 2 与 Vue 3 的响应式原理有何本质区别',
 '**Vue 2**：基于 `Object.defineProperty` 劫持对象属性的 getter/setter。\n- 局限：**无法监听对象属性的新增/删除**（需用 `$set`）；**无法监听数组下标赋值和长度变化**（重写了 7 个数组方法绕过）；初始化时要递归遍历所有属性，性能开销大。\n\n**Vue 3**：基于 `Proxy` 代理整个对象。\n- 优势：可监听属性**新增/删除**、数组下标与长度变化；**惰性代理**（访问时才递归），性能更好；能拦截更多操作（13 种）。\n- 配合 `Reflect` 完成默认行为；用 `reactive`（对象）/ `ref`（基本类型）创建响应式。\n\n**注意**：Proxy 无法监听对象**内部引用**的变化（如 `obj.a.b` 需深层代理，Vue 3 在 getter 中惰性创建）；`ref` 访问需 `.value`（模板中自动解包）。',
 '这是 Vue 面试第一题。核心：defineProperty 劫持属性 vs Proxy 代理对象；两者局限要能对比。',
 ['defineProperty劫持属性','Proxy代理整个对象','Vue2不能监听新增属性/数组下标','Vue3惰性代理性能更好'], difficulty=4, frequency=5),

fe.q('frontend','fe-vue','Composition API','recall','Vue 3 的 Composition API 解决了什么问题？与 Options API 有何区别',
 '**Options API（Vue 2）**：按选项（data、methods、computed、watch）组织代码。缺点：一个功能逻辑分散在不同选项里，组件复杂时难以阅读和维护；逻辑复用靠 mixin，存在命名冲突、来源不清的问题。\n\n**Composition API（Vue 3）**：按**功能逻辑**组织代码，相关的响应式变量、计算属性、方法、副作用集中在一起（setup 中）。\n\n**优势**：\n- 逻辑关注点聚合，复杂组件更易维护；\n- 逻辑复用通过 **composable 函数**（useXXX），来源清晰、无命名冲突；\n- 更好的 TypeScript 支持（类型推导更友好）；\n- 与 `ref`/`reactive`/`watch`/`computed` 等函数式 API 配合。\n\n**核心 API**：`setup`（或 `<script setup>`）、`ref`、`reactive`、`computed`、`watch/watchEffect`、`onMounted` 等生命周期钩子。',
 '答题主线：Options API 按选项分散 → Composition API 按逻辑聚合；复用从 mixin 到 composable。',
 ['按逻辑组织代码','composable替代mixin','TS支持更好','script setup语法糖'], difficulty=3, frequency=4),

fe.q('frontend','fe-vue','ref与reactive','single','关于 Vue 3 的 ref 和 reactive，下列说法错误的是',
 [('A','ref 可以定义基本类型响应式数据，访问时需要 .value'),
  ('B','reactive 用于定义对象类型的响应式数据'),
  ('C','reactive 重新赋值一个新对象后，响应式会丢失'),
  ('D','ref 不能用于定义对象类型数据')], 'D',
 '- D 错（本题选错误项）：`ref` **可以**定义对象，内部会通过 `reactive` 转换；只是访问时需 `.value`。\n- A 对：ref 常用于基本类型，模板中自动解包，JS 中需 `.value`。\n- B 对：reactive 直接返回对象的 Proxy。\n- C 对：`reactive` 直接替换整个对象（`state = {...}`）会失去响应式，因为 Proxy 代理的是原对象引用；应改用 `ref` 或 `Object.assign`。',
 ['ref可包对象需.value','reactive直接赋值丢响应','模板自动解包'], difficulty=3),

fe.q('frontend','fe-vue','computed与watch','recall','Vue 中 computed 和 watch 的区别是什么？各自的适用场景',
 '**computed（计算属性）**：\n- 基于依赖的响应式数据**派生**一个新值，带**缓存**：依赖不变时多次访问直接返回缓存结果。\n- 必须**同步 return** 一个值。\n- 适用：根据多个数据计算展示值（如全称、总价、过滤后的列表）。\n\n**watch（侦听器）**：\n- 监听数据变化后执行**副作用**（异步请求、DOM 操作、复杂逻辑）。\n- 无缓存，变化即触发。\n- 可获取新旧值；支持深度监听（`deep`）、立即执行（`immediate`）。\n- `watchEffect` 自动收集依赖，无需指定监听源。\n\n**核心区别**：computed 强调"派生一个值 + 缓存"，watch 强调"变化后做事（副作用）"。能用 computed 计算的就不要用 watch 同步赋值。',
 '经典对比题。抓住：computed 有缓存、返回值；watch 执行副作用、无缓存。',
 ['computed缓存派生值','watch执行副作用','watch支持deep/immediate','watchEffect自动收集依赖'], difficulty=3, frequency=4),

fe.q('frontend','fe-vue','组件通信','recall','Vue 组件之间有哪些通信方式',
 '**父子通信**：\n- **props**：父传子，单向数据流。\n- **emit**：子传父，`$emit` 触发父组件监听的事件（`defineEmits`）。\n- **v-model**：语法糖，本质是 `modelValue` prop + `update:modelValue` 事件。\n- **ref + expose**：父通过模板 ref 访问子组件暴露的方法。\n- **`$attrs` / `provide-inject`**：透传非 props 属性 / 跨层级依赖注入（祖先给后代）。\n\n**任意组件通信**：\n- **Pinia/Vuex**：全局状态管理（推荐）。\n- **事件总线（mitt）**：Vue 3 移除了 `$on/$bus`，改用第三方 mitt（小型项目，慎用）。\n\n**其他**：`slot` 插槽（父向子传递内容）、`teleport`（传送 DOM）。\n\n**选择原则**：就近用 props/emit，跨层用 provide/inject，全局共享状态用 Pinia。',
 '按"父子、跨层、全局"分类回答，条理清晰。注意 Vue 3 移除了事件总线内置 API。',
 ['props/emit父子','provide/inject跨层','Pinia全局','v-model是语法糖','mitt替代$bus'], difficulty=3),

fe.q('frontend','fe-vue','Vue生命周期','recall','Vue 3 组件的生命周期有哪些？setup 在哪个阶段执行',
 '**Vue 3 生命周期（组合式 API）**：\n- `setup`：组件创建前执行，是最早的钩子（在 `beforeCreate`/`created` 之前），用于初始化响应式数据与逻辑。\n- `onMounted`：组件挂载完成（DOM 就绪，可访问 DOM）。\n- `onUpdated`：数据更新导致 DOM 重新渲染后。\n- `onUnmounted`：组件卸载后（清理定时器、事件监听、订阅）。\n- `onBeforeMount` / `onBeforeUpdate` / `onBeforeUnmount`：对应阶段之前。\n- `onActivated` / `onDeactivated`：`keep-alive` 缓存组件激活/失活。\n- `onErrorCaptured`：捕获子组件错误。\n\n**执行顺序**：setup → beforeMount → mounted →（更新：beforeUpdate → updated）→ beforeUnmount → unmounted。\n\n**注意**：Vue 3 中 `beforeCreate`/`created` 被 setup 取代（选项中仍保留但很少用）。',
 '记住 setup 最早执行；清理副作用放在 onUnmounted，避免内存泄漏。',
 ['setup最早','onMounted访问DOM','onUnmounted清理副作用','keep-alive的activated'], difficulty=3),

fe.q('frontend','fe-vue','Pinia','recall','Pinia 与 Vuex 相比有哪些优势',
 '**Pinia** 是 Vue 3 官方推荐的下一代状态管理库，对比 Vuex：\n\n- **更简单的 API**：去掉了 Vuex 的 `mutations`，`state/getters/actions` 三类；actions 既支持同步也支持异步。\n- **更好的类型推导**：完整支持 TypeScript，无需复杂的泛型封装。\n- **无需嵌套模块**：多个 store 天然按文件/目录组织，不再有 `modules` 嵌套和命名空间。\n- **更轻量**：体积更小，性能更好。\n- **DevTools 支持**：仍支持时间旅行调试。\n- **组合式风格**：可用 `defineStore` 的选项式或组合式（setup store）写法。\n\n**核心概念**：`state`（数据）、`getters`（派生，等价 computed）、`actions`（修改状态的方法，可异步）。\n\n**注意**：Pinia 中可直接修改 state（`store.count++`），不再强制通过 mutation。',
 '答题要点：无 mutations、天然模块化、TS友好、actions 支持异步。这是 Vue 3 生态必考。',
 ['去掉mutations','天然模块化无namespace','TS类型友好','actions支持异步'], difficulty=3, frequency=4),

fe.q('frontend','fe-vue','虚拟DOM与key','recall','Vue 的 diff 算法中 key 的作用是什么？为什么不建议用 index 作为 key',
 '**key 的作用**：作为 vnode 的**唯一标识**，帮助 diff 算法在更新时**准确识别**新旧节点是否同一个，从而高效复用 DOM 节点、正确更新状态。\n\n**为什么不用 index 作为 key**：\n- 当列表进行**插入、删除、倒序**等操作时，元素的 index 会变化，导致 key 与元素的对应关系错乱。\n- 结果：diff 会错误地复用/移动节点，造成 **DOM 状态错位**（如输入框内容错位、组件内部状态跟随位置而非数据）。\n- 用**稳定唯一的业务 ID**（如 id）作为 key，可保证节点身份与数据一致。\n\n**diff 原理**：Vue 3 采用双端比较 + 最长递增子序列（LIS）算法，把不需要移动的节点找出，最小化 DOM 移动次数。\n\n**结论**：key 要**稳定、唯一、可预测**，不要用随机数或 index。',
 'key 的作用是必考题。核心：标识节点身份、正确复用；index 在增删/排序时会错位。',
 ['key标识vnode身份','index在增删排序时错位','用稳定业务id','diff用双端比较+LIS'], difficulty=4),

fe.q('frontend','fe-vue','nextTick','recall','Vue 的 nextTick 是什么？为什么修改数据后 DOM 不会立即更新',
 '**原因**：Vue 的 DOM 更新是**异步**的。修改响应式数据后，Vue 不会同步更新 DOM，而是把更新操作放到**异步队列**中，并在**同一事件循环内的多次修改合并**（批量更新），以减少重复渲染、提升性能。\n\n**nextTick**：接收一个回调，在**下次 DOM 更新循环结束后**执行，此时可以拿到最新的 DOM。\n\n**实现原理**：利用**微任务**（MicroTask）——优先 `Promise.then`，降级 `MutationObserver` / `setImmediate` / `setTimeout`。微任务在当前同步代码执行完、DOM 更新任务之后执行。\n\n**典型场景**：\n```js\nthis.msg = \"new\"\nawait this.$nextTick()\n// 此时 DOM 已更新，可获取最新内容/操作 DOM\n```\n如：获取更新后输入框焦点、读取更新后的 DOM 高度。',
 '要答出：异步批量更新 + 微任务实现 + 使用场景。这是理解 Vue 更新机制的关键。',
 ['DOM异步批量更新','nextTick在更新后执行','微任务Promise实现','获取更新后DOM'], difficulty=4),

fe.q('frontend','fe-vue','keep-alive','single','Vue 中关于 keep-alive 的说法，正确的是',
 [('A','keep-alive 会销毁包裹的组件'),
  ('B','被 keep-alive 缓存的组件，切换时不会重新执行 created/mounted'),
  ('C','keep-alive 只能缓存一个组件'),
  ('D','keep-alive 会阻止组件数据更新')], 'B',
 '- B 对：keep-alive 缓存组件实例，切出时触发 `deactivated`，切入时触发 `activated`，**不会重新创建**（created/mounted 只执行一次）。\n- A 错：恰恰相反，keep-alive 避免组件被销毁。\n- C 错：可缓存多个组件，通过 `include`/`exclude`/`max` 控制。\n- D 错：组件数据仍可正常更新，只是生命周期不同。\n\n补充：常用在 Tab 切换、路由页面缓存场景，配合 `activated` 刷新数据。',
 ['缓存组件实例','deactivated/activated','include/exclude/max','路由页面缓存'], difficulty=3),

# --- fe-basic ---
fe.q('frontend','fe-basic','事件循环','recall','JavaScript 的事件循环（Event Loop）机制是怎样的？宏任务和微任务有何区别',
 '**为什么需要**：JS 是单线程，为避免阻塞，用事件循环调度同步任务、异步任务。\n\n**执行顺序**：\n1. 执行**同步代码**（主线程调用栈），直到栈空。\n2. 清空**所有微任务队列**（Microtask Queue）。\n3. 取出**一个宏任务**执行。\n4. 重复 2-3。\n\n**宏任务（Macrotask）**：`setTimeout`、`setInterval`、I/O、script 整体代码、UI 渲染（浏览器中渲染时机在宏任务之间）。\n\n**微任务（Microtask）**：`Promise.then/catch/finally`、`MutationObserver`、`queueMicrotask`、`process.nextTick`（Node，优先级最高）。\n\n**关键点**：\n- **微任务优先级高于宏任务**：当前宏任务执行完后，会把微任务队列**全部清空**才执行下一个宏任务。\n- `async/await` 本质是 Promise + 生成器，`await` 之后的代码等价于 `.then` 回调（微任务）。\n\n**典型案例**：`setTimeout(fn,0)` 永远在 `Promise.then` 之后执行。',
 '事件循环是 JS 面试必考。核心顺序：同步 → 微任务全清 → 一个宏任务 → 循环。',
 ['同步→微任务→宏任务','Promise.then是微任务','setTimeout是宏任务','await后是微任务'], difficulty=4, frequency=5),

fe.q('frontend','fe-basic','Promise','recall','Promise 有哪些状态？Promise.all、race、allSettled 的区别是什么',
 '**三种状态**：`pending`（进行中）→ `fulfilled`（成功）/ `rejected`（失败）。状态一旦改变**不可逆**。\n\n**组合方法**：\n- **`Promise.all([p1,p2])`**：全部成功才 resolve（结果数组按输入顺序）；**任一失败立即 reject**（fail-fast）。适合"全部成功才继续"。\n- **`Promise.race([p1,p2])`**：**第一个敲定**（无论成功失败）的那个 Promise 的结果/原因。适合超时控制（与 setTimeout 竞速）。\n- **`Promise.allSettled([p1,p2])`**：等全部结束，返回每个的**状态与结果**（不管成功失败），不会 reject。适合"都要知道结果"。\n- **`Promise.any`**：第一个**成功**的 resolve；全部失败才 reject（AggregateError）。\n\n**补充**：`finally` 无论成功失败都执行，常用于清理（如关闭 loading），但不改变链的结果。',
 '对比记忆：all 全成功、race 第一个敲定、allSettled 全部给结果、any 第一个成功。',
 ['三状态不可逆','all全成功否则失败','race第一个敲定','allSettled收集全部结果'], difficulty=3, frequency=4),

fe.q('frontend','fe-basic','跨域与CORS','recall','什么是跨域？浏览器为什么限制跨域？CORS 如何解决',
 '**跨域**：请求的**协议、域名、端口**三者任一不同，即跨域（同源策略限制）。\n\n**为什么要限制**：同源策略是浏览器的安全机制，防止恶意网站读取其他站点的敏感数据（如 Cookie、DOM），防范 CSRF/XSS 等攻击。\n\n**CORS（跨域资源共享）**：服务端通过设置响应头告知浏览器允许哪些源访问：\n- `Access-Control-Allow-Origin`：允许的源（`*` 或具体域名）。\n- `Access-Control-Allow-Methods`：允许的方法。\n- `Access-Control-Allow-Headers`：允许的请求头。\n- `Access-Control-Allow-Credentials: true`：允许携带 Cookie（此时 Origin 不能为 `*`）。\n\n**简单请求 vs 预检请求**：非简单请求（如 PUT、自定义头、application/json）会先发 `OPTIONS` **预检请求**，服务端同意后才发真实请求。\n\n**其他方案**：JSONP（仅 GET，已渐淘汰）、Nginx 反向代理、WebSocket、开发环境 proxy。',
 '跨域是前端必考。要答出同源定义、CORS 响应头、预检请求机制。注意"跨域限制是浏览器的，服务端之间无此限制"。',
 ['协议/域名/端口任一不同','同源策略安全','CORS响应头','OPTIONS预检请求'], difficulty=3, frequency=4),

fe.q('frontend','fe-basic','浏览器渲染','recall','浏览器从输入 URL 到页面渲染经历了哪些过程',
 '**1. 导航**：DNS 解析域名 → TCP 连接（三次握手）→ 若为 HTTPS 进行 TLS 握手 → 发送 HTTP 请求 → 服务器响应。\n\n**2. 解析与构建**：\n- 解析 HTML 构建 **DOM 树**；\n- 解析 CSS 构建 **CSSOM 树**；\n- DOM + CSSOM → **渲染树（Render Tree）**（不含 display:none 的节点）。\n\n**3. 布局（Layout/Reflow）**：计算每个节点的位置、尺寸。\n\n**4. 绘制（Paint）**：绘制像素（颜色、边框、阴影等）。\n\n**5. 合成（Composite）**：将各层合成显示在屏幕上（GPU 加速）。\n\n**关键优化点**：\n- **重排（Reflow）**：布局改变，代价大（改变宽度、位置、增删 DOM）。\n- **重绘（Repaint）**：样式改变但不影响布局（改颜色）。重排一定引起重绘，重绘不一定重排。\n- `transform`/`opacity` 只触发合成，不触发重排重绘，性能最好。\n- JS 是单线程且与渲染互斥，长任务会阻塞渲染。',
 '经典"从输入URL到页面显示"全流程。要点：DNS→TCP→HTTP→DOM/CSSOM→渲染树→布局→绘制→合成。',
 ['DNS/TCP/HTTP','DOM+CSSOM渲染树','布局/绘制/合成','重排重绘与transform优化'], difficulty=4, frequency=5),

fe.q('frontend','fe-basic','HTTP与HTTPS','recall','HTTP 与 HTTPS 的区别是什么？HTTPS 的加密过程是怎样的',
 '**区别**：\n- **端口**：HTTP 默认 80，HTTPS 默认 443。\n- **安全性**：HTTP 明文传输，HTTPS 通过 TLS/SSL 加密，防窃听、防篡改、防冒充。\n- **证书**：HTTPS 需要 CA 证书（验证服务器身份）；HTTP 不需要。\n- **性能**：HTTPS 有 TLS 握手开销（HTTP/2、TLS 1.3 已大幅优化）。\n\n**HTTPS 加密过程（混合加密）**：\n1. 客户端发起请求，服务端返回**数字证书**（含公钥、域名、颁发机构）。\n2. 客户端验证证书合法性（CA 签名、有效期、域名）。\n3. 客户端生成**随机数（预主密钥）**，用证书中的**公钥加密**后发给服务端。\n4. 服务端用**私钥解密**得到预主密钥，双方据此生成**对称密钥**。\n5. 后续通信用**对称加密**（高效）。\n\n**为什么混合**：非对称加密安全但慢（用于传密钥/验身份），对称加密快（用于传数据）。',
 'HTTPS=HTTP+TLS。核心：非对称加密协商密钥、对称加密传数据、CA证书验证身份。',
 ['端口80/443','CA证书验身份','非对称协商密钥','对称加密传数据'], difficulty=3),

fe.q('frontend','fe-basic','原型链','recall','JavaScript 的原型和原型链是什么？作用是什么',
 '**原型（prototype）**：\n- 每个**函数**都有一个 `prototype` 属性（对象），当它作为构造函数 `new` 出实例时，实例的 `__proto__` 指向该构造函数的 `prototype`。\n- 每个**对象**都有 `__proto__`（原型），指向其构造函数的原型对象。\n\n**原型链**：访问对象属性时，先在自身查找，找不到就沿 `__proto__` 向上查找，直到 `Object.prototype`（其 `__proto__` 为 `null`），这条链就是原型链。\n\n**作用**：实现**继承与属性共享**——所有实例共享原型上的方法，避免每个实例重复创建函数，节省内存；子类可通过原型链继承父类方法。\n\n**相关**：\n- `instanceof`：检查右边函数的 prototype 是否在左边对象的原型链上。\n- `hasOwnProperty`：判断属性是否为对象自身拥有（非原型链继承）。\n- ES6 的 `class` 是语法糖，底层仍基于原型。',
 '原型链是 JS 核心。核心：实例.__proto__ → 构造函数.prototype → ... → Object.prototype → null。',
 ['函数有prototype','实例__proto__指向原型','沿链查找属性','实现继承与共享'], difficulty=4),

fe.q('frontend','fe-basic','闭包','recall','什么是闭包？闭包有哪些应用场景和潜在问题',
 '**闭包**：函数与其**定义时的词法环境**的组合——即函数可以"记住"并访问其**外部作用域的变量**，即使外部函数已执行结束。\n\n**形成条件**：内部函数引用了外部函数的变量，且内部函数被外部访问（返回、作为回调等）。\n\n**应用场景**：\n- **数据私有化/封装**：模块模式，隐藏内部变量，只暴露接口。\n- **函数柯里化**：`fn(a)(b)(c)`，固定部分参数。\n- **防抖节流**：保存 timer 状态。\n- **循环中创建独立作用域**：经典 `for` 循环 + `var` 问题，用闭包或 `let` 解决。\n\n**潜在问题**：\n- 闭包会**持有外部变量的引用**，导致变量无法被垃圾回收，**内存占用增加**；不再使用时注意解除引用。\n- 不当使用可能造成变量共享（如循环中引用同一个变量）。',
 '闭包是 JS 高频题。定义 + 应用（私有化/柯里化）+ 内存问题，三层回答最完整。',
 ['函数记住外部作用域','数据私有化/柯里化','防抖节流','内存无法回收需谨慎'], difficulty=4),

fe.q('frontend','fe-basic','防抖与节流','single','关于防抖（debounce）和节流（throttle），下列说法错误的是',
 [('A','防抖：事件停止触发 n 秒后才执行，常用于搜索框输入'),
  ('B','节流：单位时间内只执行一次，常用于滚动/resize'),
  ('C','防抖适合按钮防重复点击，节流适合实时搜索减少请求'),
  ('D','两者都可以通过闭包保存定时器状态实现')], 'C',
 '- C 错（本题选错误项）：说反了。**防抖**适合搜索框（停止输入后再请求）和按钮防重复点击；**节流**适合滚动/resize（持续触发但降频）。\n- A、B 对：描述正确。\n- D 对：两者都可用闭包保存 timer / 时间戳实现。\n\n**核心区别**：防抖=等停下来才做（合并为最后一次）；节流=固定频率做（稀释次数）。',
 ['防抖停下来才执行','节流固定频率','搜索用防抖滚动用节流'], difficulty=3),

fe.q('frontend','fe-basic','ES6常用特性','recall','ES6 及之后常用的新特性有哪些',
 '**常用特性**：\n- `let`/`const`：块级作用域，解决 `var` 的变量提升和重复声明问题。\n- **箭头函数**：简洁语法、词法绑定 `this`（无自己的 this，不能作构造函数）。\n- **模板字符串**：`` `hello ${name}` `` 支持插值与多行。\n- **解构赋值**：`const {a,b} = obj`、`const [x,y] = arr`。\n- **默认参数 / 剩余参数**：`function f(a=1, ...rest)`。\n- **扩展运算符**：`{...obj}`、`[...arr]` 浅拷贝/合并。\n- **Promise / async-await**：异步编程。\n- **class / extends**：语法糖式面向对象。\n- **Module**：`import`/`export` 模块化。\n- **Symbol**：唯一标识符，作对象 key 防冲突。\n- **Map / Set**：新的数据结构。\n- **可选链 `?.` 与空值合并 `??`**（ES2020）：安全访问、默认值。\n- **Proxy / Reflect**：元编程。\n- **生成器 Generator / Iterator**。',
 '不必全部展开，重点讲 let/const、箭头函数、解构、Promise、模块、可选链等常用项及解决的问题。',
 ['let/const块级作用域','箭头函数词法this','解构/扩展运算符','Promise/async','可选链?.与??'], difficulty=3),

if __name__ == '__main__':
    mq.write()
    fe.write()
