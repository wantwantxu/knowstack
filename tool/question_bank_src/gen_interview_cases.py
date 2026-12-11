# -*- coding: utf-8 -*-
"""新增：真实故障案例复盘 / 大厂高频面试题 / 八股文高频考点。

运行：python tool/question_bank_src/gen_interview_cases.py
内容均为依据公开技术文章、面经与教材整理改编，具体公司/数值已脱敏。
"""
import sys

sys.path.insert(0, __import__('os').path.dirname(__file__))
from qbank_lib import Pack

CASE_SOURCE = 'KnowStack 原创（依据公开技术文章与故障复盘改编，细节已脱敏）'
INTERVIEW_SOURCE = 'KnowStack 原创（依据公开面经与官方文档整理改编）'


def scenario(pack, item):
    tags = ['故障复盘', '案例分析', item['domain']] + item.get('tags', [])
    pack.q(
        item['cat'], item['sub'], item['kp'], 'scenario',
        item['title'], item['expected'], item['answer'], item['analysis'], item['points'],
        difficulty=5, frequency=5, tags=tags,
        sourceName=item.get('source', CASE_SOURCE),
        scenarioBackground=item['bg'],
        projectType=item['domain'],
        projectScale=item['scale'],
        projectStage=item['stage'],
        constraints=item['constraints'],
        projectRoles=item['roles'],
        expectedActions=item['expected'],
        recommendedSolution=item['answer'],
        theoryReference=item['theory'],
        managementDomain=item['domain'],
        riskAnalysis=item['risk'],
        practicalTips=item['tips'],
    )


def recall(pack, cat, sub, kp, title, answer, analysis, points,
           diff=3, freq=4, tags=None, interview=None, source=None, **extra):
    pack.q(
        cat, sub, kp, 'recall', title, title, answer, analysis, points,
        difficulty=diff, frequency=freq,
        tags=tags or ['高频考点', kp],
        interviewAnswer=interview,
        sourceName=source,
        **extra,
    )


CASES = [
    {
        'cat': 'jvm', 'sub': 'jvm-tuning', 'kp': 'GC 停顿排查', 'domain': 'JVM/性能',
        'title': '大促期间频繁 Full GC 导致交易接口超时',
        'bg': '某电商交易服务在大促开始 20 分钟后出现接口 P99 从 80ms 飙升到 2s，监控显示每 30 秒一次 Full GC，单次停顿 1.8s。',
        'scale': '8 个实例，4C8G，堆 4GB，CMS 收集器，峰值 QPS 约 6000',
        'stage': '线上运行/流量高峰',
        'constraints': '不能停机扩容；发布需要灰度；大促仅剩 2 小时',
        'roles': 'SRE、后端开发、JVM 专家、业务方',
        'expected': '定位 Full GC 根因，给出 30 分钟内可执行的止血方案和长期优化方案',
        'answer': '''**1. 立刻止血**：先摘掉一台实例保留现场，导出 GC 日志与堆栈（`jstat -gcutil`、`jmap -dump:format=b,file=...`）。对其余实例先降低非核心定时任务流量，观察 CMS 是否因并发失败退化。
**2. 定位根因**：GC 日志显示并发标记阶段 promotion failed，老年代在并发期间被新晋升对象占满。结合堆栈发现一个缓存组件在高峰批量反序列化大对象，大部分对象直接进入老年代。
**3. 短期措施**：把大对象拆分/改为分页加载；临时降低该缓存批量任务频率；将 `-XX:CMSInitiatingOccupancyFraction` 从 90 调整为 70，留出更多浮动垃圾空间。
**4. 长期优化**：迁移到 G1，设置 `-XX:MaxGCPauseMillis=100`；对大对象路径增加压测用例；把缓存命中率与老年代增长速率纳入监控告警。
**5. 复盘结论**：不是堆不够大，而是对象生命周期与收集器假设不匹配；盲目加堆只会让单次停顿更长。''',
        'analysis': '考查 CMS 并发失败（Concurrent Mode Failure）的触发条件、晋升失败与浮动垃圾的关系，以及“先定位再调参”的排障纪律。',
        'points': ['CMS 并发失败', 'promotion failed', '大对象直接晋升', 'GC 日志', 'G1 迁移'],
        'theory': 'CMS 在并发标记/清理期间应用线程仍在分配对象，需预留老年代空间；预留不足会退化为 Serial Old Full GC。',
        'risk': '直接调大堆会延长停顿；不保留现场就重启会丢失根因证据；降低 CMS 触发阈值会增加 GC 频率。',
        'tips': 'GC 问题先拿到日志再下结论；区分“分配速率过高”和“对象过早晋升”两类根因。',
    },
    {
        'cat': 'jvm', 'sub': 'jvm-memory', 'kp': '元空间泄漏', 'domain': 'JVM/内存',
        'title': '服务运行数小时后 Metaspace OOM 排查',
        'bg': '某规则引擎服务启动后每 2 小时抛一次 `OutOfMemoryError: Metaspace`，重启后恢复。堆使用率长期只有 40%。',
        'scale': '单实例 8GB 物理内存，-Xmx2g，未设置 MaxMetaspaceSize',
        'stage': '稳定运行数小时后',
        'constraints': '不能频繁重启；规则由业务方在线编辑',
        'roles': '后端开发、规则引擎维护者、SRE',
        'expected': '解释为何堆不高仍 OOM，并给出定位类加载器泄漏的步骤',
        'answer': '''**1. 现象解释**：元空间使用本地内存，不受 `-Xmx` 限制；堆不高不能排除 Metaspace 溢出。
**2. 取证**：加上 `-XX:MaxMetaspaceSize=256m` 让问题更快复现；用 `jcmd <pid> GC.class_histogram` 观察类数量增长，用 `jmap -clstats` 查看类加载器实例数。
**3. 定位**：发现业务每保存一次规则就动态生成一个代理类，且自定义 ClassLoader 被静态缓存长期持有，导致类和加载器都无法卸载。
**4. 修复**：改用单例 ClassLoader + 版本化类名；移除静态缓存中的加载器引用；对生成类数量设置上限。
**5. 预防**：把类数量、加载器数量纳入监控，发布前用动态生成场景做长时间稳定性测试。''',
        'analysis': '本题考查元空间与堆的边界、类卸载条件（加载器可达则类不可卸载），以及动态代理/CGLib 场景的常见泄漏模式。',
        'points': ['Metaspace 不受 -Xmx 限制', '类加载器泄漏', 'jcmd class_histogram', '类卸载条件', 'MaxMetaspaceSize'],
        'theory': '类卸载需满足：该类所有实例已回收、加载它的 ClassLoader 已回收、Class 对象未被引用。',
        'risk': '仅调大 MaxMetaspaceSize 会推迟故障但不解决泄漏；不采集 clstats 无法区分“类多”与“加载器泄漏”。',
        'tips': '遇到 Metaspace OOM 先看类数量趋势，再看加载器数量趋势，最后才考虑参数。',
    },
    {
        'cat': 'jvm', 'sub': 'jvm-troubleshooting', 'kp': '堆外内存排查', 'domain': 'JVM/内存',
        'title': '容器频繁 OOMKilled 但堆使用率正常',
        'bg': '某网关服务在 K8s 中每隔数小时被 OOMKilled，容器 limit 2GB，JVM `-Xmx1g`，堆监控峰值仅 700MB，宿主机内存充足。',
        'scale': '12 个 Pod，每个 limit 2GB，Netty + 大量 DirectByteBuffer',
        'stage': '线上运行',
        'constraints': '不能简单调大 limit；需要解释 RSS 与堆的差值',
        'roles': 'SRE、网关开发',
        'expected': '说明 RSS 远超堆的原因，并给出定位与治理方案',
        'answer': '''**1. 拆解内存**：容器 RSS = 堆 + 元空间 + 线程栈 + 直接内存 + JIT 代码缓存 + JNI。用 `NMT`（`-XX:NativeMemoryTracking=summary`）查看各区域占用。
**2. 定位**：NMT 显示 Internal 区域持续增长，对应 NIO 直接内存。排查发现自研缓冲区在 channel 关闭后未调用 `release`，`Cleaner` 无法及时回收。
**3. 止血**：设置 `-XX:MaxDirectMemorySize=256m` 限制上限；重启释放已泄漏内存；降低并发连接数。
**4. 修复**：统一使用池化 ByteBuf 并确保引用计数归零；补充连接关闭路径的单元测试。
**5. 预防**：容器 limit 应大于 Xmx + 元空间 + 线程栈 + 直接内存预算；把 RSS 与堆的差值纳入监控。''',
        'analysis': '考查 JVM 进程内存构成、直接内存不受 Xmx 限制、NMT 工具使用，以及容器内存 limit 的容量规划。',
        'points': ['RSS 与堆差值', 'DirectByteBuffer', 'NMT', 'MaxDirectMemorySize', '容器 limit 规划'],
        'theory': '直接内存通过 Cleaner 间接回收，分配过多或引用未释放时表现为进程 RSS 增长而非堆 OOM。',
        'risk': '只调大容器 limit 会掩盖泄漏；设置过小的直接内存上限会把问题变成 Direct buffer memory OOM。',
        'tips': '排障顺序：先确认 OOM 是容器杀进程还是 JVM 抛异常，再拆解 RSS 构成。',
    },
    {
        'cat': 'jvm', 'sub': 'jvm-troubleshooting', 'kp': 'CPU 飙高排查', 'domain': 'JVM/性能',
        'title': '线上 CPU 100% 且响应变慢的线程定位',
        'bg': '某订单服务 CPU 长时间 100%，接口超时增多，日志无明显异常。值班同学需要 15 分钟内定位到具体代码。',
        'scale': '4C8G，单实例，Java 8',
        'stage': '线上运行',
        'constraints': '不能重新发布；现场只读',
        'roles': 'SRE、开发',
        'expected': '给出从系统指标到 Java 线程栈的完整定位链路',
        'answer': '''**1. 找进程**：`top` 找到高 CPU 的 Java PID。
**2. 找线程**：`top -H -p <pid>` 找到高 CPU 线程 TID，换算成 16 进制（`printf '%x\\n' <tid>`）。
**3. 看栈**：`jstack <pid> | grep -A 40 <hex-tid>`，确认线程状态与栈顶方法。
**4. 判断类型**：若是 RUNNABLE 且栈顶在正则/JSON 解析/循环，说明是计算密集；若大量 BLOCKED 等待锁，说明是锁竞争而非 CPU 计算。
**5. 本例结论**：栈顶在一个用 `String +=` 拼接大字符串的循环中，产生大量临时对象并触发频繁 Young GC。改为 StringBuilder 后 CPU 回落。
**6. 预防**：对循环内字符串拼接、正则预编译、大 JSON 解析加代码评审检查项。''',
        'analysis': '考查 Linux 线程与 JVM 线程的映射、jstack 使用，以及“CPU 高”不等于“代码算得多”的判断能力。',
        'points': ['top -H', 'TID 16 进制', 'jstack', 'RUNNABLE vs BLOCKED', 'GC 与 CPU'],
        'theory': 'Java 线程与 OS 线程一一映射，jstack 输出中的 nid 为 16 进制线程 ID。',
        'risk': '只看进程 CPU 不看线程栈会误判；在木块图中没有 sampled 方法时容易归咎于 GC。',
        'tips': '先用 TID 定位再谈优化；RUNNABLE 高 CPU 与 BLOCKED 高 CPU 的处理方向完全不同。',
    },
    {
        'cat': 'java-concurrent', 'sub': 'concurrent-pool', 'kp': '线程池资源耗尽', 'domain': '并发/可用性',
        'title': '线程池打满引发级联超时',
        'bg': '某 API 网关在下游接口变慢后，自身线程池迅速打满，队列堆积，健康检查失败，上游重试进一步放大流量，最终整体不可用。',
        'scale': '核心线程 50，最大线程 200，队列长度 10000，无超时设置',
        'stage': '故障期间',
        'constraints': '下游恢复时间未知；不能无限制扩线程',
        'roles': '网关开发、SRE、下游负责人',
        'expected': '解释雪崩链路并给出治理措施',
        'answer': '''**1. 直接原因**：下游 RT 从 50ms 涨到 3s，线程池中的任务长时间占用线程；队列无界堆积，请求等到超时才返回，上游重试又放大流量。
**2. 立即止血**：对下游调用设置 800ms 超时；开启熔断，失败率达到阈值后快速失败；限流保护核心接口。
**3. 参数治理**：使用有界队列；最大线程数按 CPU 密集/IO 密集分别估算；设置合理拒绝策略并返回明确错误，而不是静默丢弃。
**4. 隔离**：核心与非核心接口使用独立线程池，避免一个慢接口拖垮全局。
**5. 监控**：暴露 activeCount、queueSize、拒绝次数、任务执行时长 P99，队列超过阈值即告警。''',
        'analysis': '考查线程池参数与队列选择、超时/熔断/限流组合，以及故障放大（重试风暴）的识别。',
        'points': ['有界队列', '超时与熔断', '线程池隔离', '重试放大', '监控指标'],
        'theory': '线程池容量有限，下游变慢时任务持有线程的时间变长，队列成为积压缓冲区，最终转化为全局延迟。',
        'risk': '盲目把最大线程数调到几百会增加上下文切换和下游压力；无界队列会导致内存上涨。',
        'tips': '线程池不是越大越好；超时时间必须小于上游超时时间，避免层层等待。',
    },
    {
        'cat': 'java-concurrent', 'sub': 'concurrent-containers', 'kp': 'ThreadLocal 泄漏', 'domain': '并发/内存',
        'title': 'ThreadLocal 未清理导致用户数据串号与内存上涨',
        'bg': '某 Web 服务用 ThreadLocal 保存当前用户信息。上线后出现偶发“看到他人订单”的投诉，同时老年代缓慢增长。',
        'scale': 'Tomcat 线程池 200，峰值 QPS 3000',
        'stage': '上线后数天',
        'constraints': '不能回滚全部功能；需要快速消除数据串号风险',
        'roles': '后端开发、安全负责人',
        'expected': '解释 ThreadLocal 泄漏与串号的关系，给出修复与编码规范',
        'answer': '''**1. 现象解释**：ThreadLocalMap 的 key 是弱引用，value 是强引用。线程被池复用且不调用 `remove()` 时，key 被回收后 value 仍残留在 Entry 中，既泄漏内存，又可能被下一个请求误读。
**2. 立即修复**：在 Filter/拦截器 `finally` 中统一调用 `threadLocal.remove()`；禁止在异步子线程中透传 ThreadLocal 而不清理。
**3. 代码治理**：封装 `UserContext` 工具类，提供 `set/get/clear`，禁止业务直接操作 ThreadLocal 实例。
**4. 验证**：压测同一线程连续处理不同用户请求，断言上下文不串；观察老年代增长趋势。
**5. 预防**：把 ThreadLocal 使用列入代码评审清单；优先使用显式传参或框架提供的上下文机制。''',
        'analysis': '考查 ThreadLocalMap 弱引用设计、线程池复用导致的上下文污染，以及 finally 清理的工程习惯。',
        'points': ['弱引用 key', '强引用 value', '线程复用', 'remove()', '上下文串号'],
        'theory': 'ThreadLocalMap 用开放寻址法解决冲突；key 为弱引用，若不及时清理会产生 key=null 的脏 Entry。',
        'risk': '只在正常路径清理、异常路径不清理仍会泄漏；异步线程中忘记清理同样会串号。',
        'tips': '凡是在线程级容器里放对象，都要回答一个问题：谁在什么时机清理？',
    },
    {
        'cat': 'java-concurrent', 'sub': 'concurrent-design', 'kp': '死锁排查', 'domain': '并发/可用性',
        'title': '两个业务锁加锁顺序不一致引发死锁',
        'bg': '某转账服务并发处理时偶尔整体卡住，线程 dump 显示大量线程 BLOCKED，日志中没有异常。',
        'scale': '20 个线程，DB +  JVM 内锁混用',
        'stage': '高峰期偶发',
        'constraints': '不能停服；需保留现场',
        'roles': '后端开发、DBA、SRE',
        'expected': '说明如何用工具确认死锁，并给出避免方案',
        'answer': '''**1. 取证**：`jstack -l <pid>` 查看是否出现 `Found one Java-level deadlock`；DB 侧查 `information_schema.innodb_trx` 与锁等待。
**2. 根因**：A 线程先锁账户 1 再锁账户 2，B 线程顺序相反，形成环路等待；同时 DB 更新顺序也不一致。
**3. 止血**：终止其中一个事务/回滚一笔业务，打破环路；对热点账户降级为串行处理。
**4. 修复**：对账户 ID 排序后按固定顺序加锁；用 `tryLock(timeout)` 避免无限等待；DB 更新统一按主键升序。
**5. 预防**：把“加锁顺序”写入规范；增加死锁检测告警；压测覆盖并发交叉场景。''',
        'analysis': '考查死锁四个必要条件、jstack/DB 锁等待排查方法，以及通过固定加锁顺序打破环路等待。',
        'points': ['循环等待', 'jstack -l', 'innodb_trx', '固定加锁顺序', 'tryLock 超时'],
        'theory': '死锁需要互斥、占有且等待、不可剥夺、循环等待四个条件；破坏任一条件即可避免死锁。',
        'risk': '杀线程只能止血；不加超时会让故障长期潜伏；只改 JVM 锁不改 DB 顺序仍会死锁。',
        'tips': '涉及多资源加锁时，先定义全局顺序，再写代码。',
    },
    {
        'cat': 'redis', 'sub': 'redis-cache-problems', 'kp': '热 Key 问题', 'domain': '缓存/稳定性',
        'title': '热点 Key 过期导致 Redis 单分片被打满',
        'bg': '某明星直播商品详情缓存过期后，瞬时 20 万 QPS 全部打到同一个 Redis 分片和同一个 MySQL 行，Redis CPU 100%，数据库连接池耗尽。',
        'scale': 'Redis Cluster 6 分片，商品详情缓存 TTL 10 分钟',
        'stage': '流量高峰',
        'constraints': '无法提前预知具体爆款；需要在分钟级恢复',
        'roles': '后端开发、SRE、缓存组件负责人',
        'expected': '区分缓存击穿与热 Key，给出组合治理方案',
        'answer': '''**1. 定性**：单个热点 Key 过期后大量请求同时回源，属于缓存击穿叠加热 Key。
**2. 止血**：用互斥锁/单飞机制只允许一个请求回源重建缓存；临时把热点 Key TTL 延长到 1 小时；对详情接口限流。
**3. 架构治理**：热点探测 + 本地缓存（Caffeine）兜底；Key 拆分到多个分片（如 `product:123:{n}`）；大促前预热爆款 Key。
**4. 回源保护**：MySQL 侧加二级缓存；回源逻辑加超时和熔断，避免拖垮连接池。
**5. 预防**：TTL 加随机抖动，避免集中过期；把单 Key QPS 纳入监控。''',
        'analysis': '考查缓存击穿与热 Key 的区别、singleflight 思路、本地缓存与多副本打散的应用。',
        'points': ['缓存击穿', 'singleflight', 'TTL 随机抖动', '热点探测', '本地缓存兜底'],
        'theory': '高并发下单一 Key 过期会让所有请求穿透到存储层；热 Key 还会造成 Redis 分片倾斜。',
        'risk': '仅延长 TTL 会牺牲一致性；Key 拆分会增加业务复杂度，需要评估读写比例。',
        'tips': '先单飞止血，再热点探测，最后做分片打散；不要一上来就堆机器。',
    },
    {
        'cat': 'redis', 'sub': 'redis-cache-problems', 'kp': '缓存雪崩', 'domain': '缓存/稳定性',
        'title': '批量 Key 同时过期引发缓存雪崩',
        'bg': '某系统上线时给 5 万条商品数据设置了相同 TTL。缓存集群重启后 2 小时，这批 Key 同时过期，数据库 QPS 瞬间上涨 30 倍。',
        'scale': 'Redis 主从，缓存 5 万 Key，MySQL 8 核 32G',
        'stage': '上线后固定周期',
        'constraints': '数据量较大，无法全量预热',
        'roles': '后端开发、DBA',
        'expected': '给出雪崩的形成条件与多层防御方案',
        'answer': '''**1. 根因**：相同 TTL 导致 Key 集中过期，请求同时回源；数据库承载不了瞬时流量，进一步拖慢缓存重建。
**2. 短期止血**：对核心接口限流降级；手动预热 Top N 热点数据；临时提高数据库连接池并开启只读副本分担。
**3. 参数治理**：TTL 加随机值（如基础 2 小时 + 0~30 分钟）；采用多级缓存，本地缓存承担一部分流量。
**4. 高可用**：Redis 哨兵/Cluster 自动故障转移；缓存预热与降级开关纳入发布流程。
**5. 预防**：监控 Key 过期分布与回源 QPS曲线；压测模拟集中过期场景。''',
        'analysis': '考查缓存雪崩与击穿的区别、TTL 随机化、多级缓存和降级预案的组合使用。',
        'points': ['集中过期', 'TTL 随机化', '多级缓存', '限流降级', '缓存预热'],
        'theory': '雪崩强调“大面积 Key 同时失效或缓存服务不可用”，击穿强调“单个热点 Key 失效”。',
        'risk': '只加 Redis 节点无法解决回源洪峰；随机 TTL 范围过小仍会形成局部尖峰。',
        'tips': '任何批量写入缓存的逻辑，都要检查 TTL 是否带抖动。',
    },
    {
        'cat': 'redis', 'sub': 'redis-consistency', 'kp': '缓存一致性', 'domain': '缓存/数据一致性',
        'title': '缓存与数据库双写不一致导致价格显示错误',
        'bg': '某商品价格更新后，页面仍显示旧价，偶尔又出现新价与旧价交替。排查发现写库后删除缓存，但删缓存失败被吞掉。',
        'scale': '商品服务 QPS 5000，读写比约 20:1',
        'stage': '运营改价期间',
        'constraints': '不允许长时间锁表；需要保证最终一致',
        'roles': '后端开发、运营、测试',
        'expected': '给出一致性策略选择与失败补偿设计',
        'answer': '''**1. 现状问题**：先更新 DB 再删缓存是常用方案，但删缓存失败被吞掉会导致长期不一致；并发读写还可能把旧值写回缓存。
**2. 修复路径**：删除缓存失败必须重试（本地重试 + 消息队列可靠投递）；对强一致读场景可采用延迟双删。
**3. 并发场景**：更新 DB 后，另一个读请求可能把旧值回填缓存。通过“更新后延迟再删一次”或基于 binlog 的订阅删除降低窗口。
**4. 兜底**：缓存设置较短 TTL；对价格等敏感字段增加版本号，读侧校验版本。
**5. 取舍**：强一致场景应直接读库或引入分布式锁，不要指望缓存本身提供事务保证。''',
        'analysis': '考查 Cache-Aside 模式、删除失败补偿、并发回填导致的脏读，以及最终一致与强一致的边界。',
        'points': ['先更新库后删缓存', '删除失败重试', '延迟双删', 'binlog 订阅', 'TTL 兜底'],
        'theory': '缓存与数据库无法原子更新，工程上通常追求最终一致；删除缓存优于更新缓存，可减少并发写覆盖。',
        'risk': '延迟双删的延迟时间难精确；消息队列重试需保证幂等，否则会重复删除。',
        'tips': '先问业务能接受多久的不一致，再选择方案；不要默认“缓存必须强一致”。',
    },
    {
        'cat': 'redis', 'sub': 'redis-cache-problems', 'kp': '大 Key 治理', 'domain': '缓存/性能',
        'title': 'Redis 大 Key 导致慢查询与集群迁移卡顿',
        'bg': '某活动服务把一个 12MB 的 JSON 列表整体存入一个 String Key。随着访问量上升，Redis 出现慢查询，Cluster 槽迁移时更容易超时。',
        'scale': 'Redis 5.0 Cluster，单 Key 12MB，QPS 2000',
        'stage': '活动上线后',
        'constraints': '不能停服；数据结构改造需要兼容旧客户端',
        'roles': '后端开发、SRE',
        'expected': '说明大 Key 的危害与拆分方案',
        'answer': '''**1. 危害**：大 Key 序列化/反序列化耗时长，单次 GET 阻塞时间长；删除或迁移时会造成明显卡顿；网络传输也容易成为瓶颈。
**2. 治理**：把大列表按业务维度拆成多个小 Key（如按用户分片或按时间分片），单个 Key 控制在 10KB~1MB；用 `SCAN` 而非 `KEYS` 扫描。
**3. 兼容**：新旧 Key 双写一段时间，读侧优先读新 Key，失败回落旧 Key；灰度完成后清理旧 Key。
**4. 删除**：大 Key 删除使用异步删除（`UNLINK`）或渐进式清理，避免一次性释放造成阻塞。
**5. 预防**：在代码评审中限制缓存对象大小，上线前用 `redis-cli --bigkeys` 巡检。''',
        'analysis': '考查大 Key 对延迟、迁移、删除的影响，以及渐进式拆分与灰度兼容的工程做法。',
        'points': ['--bigkeys', 'UNLINK', 'Key 拆分', 'SCAN', '双写兼容'],
        'theory': 'Redis 单线程执行命令，大 Key 的一次操作会阻塞后续请求；Cluster 迁移以 Key 为单位，大 Key 迁移成本高。',
        'risk': '直接删除大 Key 可能引发阻塞；拆分粒度太细会增加 Key 数量与管理成本。',
        'tips': '缓存对象大小要有硬性上限；大 Key 治理优先拆读多写少的场景。',
    },
    {
        'cat': 'database', 'sub': 'mysql-optimize', 'kp': '索引失效', 'domain': '数据库/性能',
        'title': '隐式类型转换导致索引失效与慢 SQL',
        'bg': '某订单列表接口随数据量增长从 50ms 涨到 4s。EXPLAIN 显示 `user_id` 索引未被使用，执行计划为全表扫描。',
        'scale': '订单表 2000 万行，`user_id varchar(32)`，有普通索引',
        'stage': '数据增长后',
        'constraints': '不能立即改表结构；需要先改 SQL 止血',
        'roles': '后端开发、DBA',
        'expected': '解释索引失效原因并给出改造方案',
        'answer': '''**1. 定位**：SQL 写成 `WHERE user_id = 12345`，而字段是 varchar，MySQL 会把字符串列转成数字比较，导致索引失效。
**2. 止血**：把入参改为字符串 `WHERE user_id = '12345'`；用 EXPLAIN 确认 `type=ref`、`key=user_id_idx`。
**3. 规范**：统一字段类型与入参类型；禁止在索引列上使用函数、隐式转换、前置 `%LIKE`。
**4. 长期**：把 `user_id` 改为 bigint 或统一用定长字符串；联合索引按最左前缀设计，并定期用慢查询日志复盘。
**5. 验证**：压测对比改造前后扫描行数与 P99 延迟。''',
        'analysis': '考查 MySQL 隐式类型转换规则、EXPLAIN 阅读能力，以及索引设计的一致性原则。',
        'points': ['隐式转换', 'EXPLAIN type=ref', '最左前缀', '函数导致失效', '慢查询日志'],
        'theory': '当索引列与常量类型不一致时，MySQL 可能对列做隐式转换，使索引不可用。',
        'risk': '直接改字段类型需要锁表/重建，应评估在线 DDL 工具；只改 SQL 不改规范会反复出问题。',
        'tips': '排查慢 SQL 第一步永远是 EXPLAIN，而不是先加索引。',
    },
    {
        'cat': 'database', 'sub': 'mysql-transaction', 'kp': '数据库死锁', 'domain': '数据库/一致性',
        'title': '批量更新顺序不一致导致 MySQL 死锁',
        'bg': '两个定时任务同时批量更新库存，彼此按不同顺序持有行锁，MySQL 检测到死锁后回滚其中一个事务，业务侧出现偶发失败。',
        'scale': 'InnoDB，事务隔离级别 RR，单批更新约 500 行',
        'stage': '定时任务并发执行',
        'constraints': '不能串行化所有任务；失败需要可重试',
        'roles': '后端开发、DBA',
        'expected': '给出死锁定位、修复与重试设计',
        'answer': '''**1. 取证**：`SHOW ENGINE INNODB STATUS` 查看最近死锁日志，确认两个事务的加锁顺序与等待关系。
**2. 根因**：任务 A 按商品 ID 升序更新，任务 B 按更新时间排序，交叉持有行锁形成环路。
**3. 修复**：所有批量更新统一按主键升序执行；缩小事务范围，单批控制在合理行数；避免事务中夹杂远程调用。
**4. 重试**：捕获 1213 死锁异常后做有限次数指数退避重试，重试必须幂等。
**5. 预防**：把批量任务纳入分布式调度避免重叠；监控死锁次数，超过阈值告警。''',
        'analysis': '考查 InnoDB 行锁、死锁检测、固定更新顺序和幂等重试的组合。',
        'points': ['SHOW ENGINE INNODB STATUS', '主键排序', '缩小事务', '1213 重试', '幂等'],
        'theory': 'InnoDB 在 RR 下对更新行加排他锁；不同事务以不同顺序加锁可能形成死锁。',
        'risk': '无限重试会放大压力；事务中调用远程接口会拉长锁持有时间。',
        'tips': '死锁不是异常而是并发常态，关键是固定顺序 + 有限重试。',
    },
    {
        'cat': 'mq', 'sub': 'mq-advanced', 'kp': '消息积压', 'domain': '消息队列/稳定性',
        'title': 'Kafka 消费积压导致业务数据延迟',
        'bg': '某数据同步链路在上游流量翻倍后出现数百万条消息积压，下游报表延迟 2 小时，消费者频繁触发 rebalance。',
        'scale': 'Kafka 12 分区，消费者 6 实例，单条消息处理含 2 次外部 RPC',
        'stage': '流量突增后',
        'constraints': '不能丢消息；下游数据库写入能力有限',
        'roles': '数据开发、SRE',
        'expected': '给出积压定位、扩容与根治方案',
        'answer': '''**1. 先判断**：用 `kafka-consumer-groups.sh --describe` 查看每个分区 LAG，确认是否消费能力不足或个别分区倾斜。
**2. 止血**：把消费者实例数扩到分区数；临时关闭非必要外部 RPC；把消息批量写入下游，减少往返。
**3. Rebalance**：检查 `max.poll.interval.ms` 与单次 poll 处理时长，避免处理超时被踢出组；静态成员 ID 减少抖动。
**4. 根治**：拆分重逻辑，耗时操作异步化；按业务 key 分区避免倾斜；增加 LAG 告警与自动扩容策略。
**5. 复盘**：积压不是简单加消费者就能解决，分区数是并行度上限，下游写入能力也要匹配。''',
        'analysis': '考查 Kafka 分区与消费并行度、rebalance 触发条件、LAG 监控与批处理优化。',
        'points': ['consumer group LAG', '分区数上限', 'rebalance', 'max.poll.interval.ms', '批量写入'],
        'theory': '同一消费组内一个分区只能被一个消费者消费；消费者数超过分区数不会提升吞吐。',
        'risk': '盲目扩消费者会加剧 rebalance；跳过消息“追平”会造成数据丢失。',
        'tips': '先算消费速率与生产速率的差值，再决定扩容还是优化单条处理耗时。',
    },
    {
        'cat': 'mq', 'sub': 'mq-reliability', 'kp': '重复消费与幂等', 'domain': '消息队列/一致性',
        'title': '消息重复消费导致重复扣款',
        'bg': '某支付通知消费者在重启后重复消费了同一批消息，导致同一订单被扣款两次。消息中间件确认机制为 at-least-once。',
        'scale': 'RocketMQ，订单通知 QPS 800',
        'stage': '发布重启期间',
        'constraints': '不能依赖“恰好一次”投递；资金数据必须准确',
        'roles': '支付开发、测试、风控',
        'expected': '设计幂等方案并说明边界',
        'answer': '''**1. 根因**：at-least-once 语义下，消费成功后 ACK 前消费者宕机，消息会重新投递；没有幂等控制就会重复执行。
**2. 幂等键**：以业务唯一键（订单号 + 业务类型）作为幂等标识，在处理前先查幂等表或 Redis 标记。
**3. 原子性**：把“检查幂等 + 扣款 + 写幂等记录”放在同一个本地事务中；Redis 方案要用 `SETNX` 并设置合理 TTL。
**4. 状态机**：订单状态设计为幂等状态机，已支付状态收到扣款消息直接确认不重复扣。
**5. 对账**：每日跑账核对消息消费记录与资金流水，发现差异人工介入。''',
        'analysis': '考查 at-least-once 语义、幂等键设计、事务原子性与对账兜底。',
        'points': ['at-least-once', '业务唯一键', '本地事务', '状态机', '对账'],
        'theory': '消息系统通常只保证至少一次投递，业务层必须自行实现幂等才能避免重复副作用。',
        'risk': 'Redis 幂等标记 TTL 短于消息重试周期会失效；只判重不落库无法跨系统对账。',
        'tips': '任何涉及钱的消费逻辑，都默认消息会重复。',
    },
    {
        'cat': 'distributed', 'sub': 'dist-id-lock', 'kp': '分布式锁', 'domain': '分布式/一致性',
        'title': '分布式锁提前过期导致库存超卖',
        'bg': '某秒杀服务用 Redis SETNX 加锁，锁 5 秒过期。一次 GC 停顿超过 5 秒后另一个线程获得锁，两个线程同时扣减库存，出现超卖。',
        'scale': 'Redis 单主，库存 1000 件，峰值 QPS 5000',
        'stage': '秒杀开始瞬间',
        'constraints': '不能牺牲太多性能；库存必须准确',
        'roles': '后端开发、SRE',
        'expected': '分析锁失效原因并给出正确实现与兜底',
        'answer': '''**1. 根因**：业务执行时间超过锁过期时间，锁被自动释放；另一个线程进入临界区，形成并发扣减。
**2. 正确实现**：使用 Redisson 的看门狗自动续期；或手动实现“唯一 value + Lua 校验后删除”，避免误删别人的锁。
**3. 兜底**：数据库层加 `stock >= 0` 条件更新（`UPDATE ... SET stock=stock-1 WHERE id=? AND stock>0`），即使锁失效也不会超卖。
**4. 监控**：记录锁等待时长、续期失败次数、临界区执行时长，超过阈值告警。
**5. 取舍**：Redis 锁适合性能要求高的短临界区；对强一致要求极高的场景应采用数据库事务或专用协调服务。''',
        'analysis': '考查分布式锁的过期时间、误删风险、看门狗机制，以及“锁只是优化、DB 条件更新才是最后防线”。',
        'points': ['锁过期', '看门狗续期', 'Lua 删除', 'DB 条件更新', '误删风险'],
        'theory': 'Redis 分布式锁需要满足互斥、防误删、可重入/续期等要求；网络与 GC 抖动会让固定 TTL 失效。',
        'risk': '无限续期可能让死锁永远不释放；只看 Redis 锁不做 DB 兜底仍有超卖风险。',
        'tips': '把分布式锁当作性能优化手段，正确性必须由存储层的约束保证。',
    },
    {
        'cat': 'distributed', 'sub': 'dist-design', 'kp': '秒杀系统设计', 'domain': '分布式/系统设计',
        'title': '秒杀接口库存扣减与流量削峰设计',
        'bg': '某秒杀活动 10 万件库存在开抢瞬间迎来 200 万 QPS，接口直接打挂数据库，且活动结束后仍有少量超卖。',
        'scale': '10 万库存，预计 200 万 QPS，30 秒活动窗口',
        'stage': '系统设计阶段复盘',
        'constraints': '预算有限；不能依赖无限扩容',
        'roles': '架构师、后端、SRE、产品',
        'expected': '给出从入口到库存最终一致的全链路设计',
        'answer': '''**1. 入口削峰**：静态页面 CDN 化；按钮置灰 + 答题/验证码；网关层限流，超出容量直接返回“已售罄”。
**2. 库存预扣**：用 Redis Lua 脚本原子扣减库存，扣减成功才生成订单消息；Lua 保证“判断 + 扣减”原子性。
**3. 异步下单**：消息发到 RocketMQ/Kafka，消费者批量落库；对消息做幂等，防止重复创建订单。
**4. 最终一致**：DB 使用条件更新兜底；定时对账 Redis 库存与 DB 库存，差异告警并补偿。
**5. 熔断降级**：下游不可用时返回排队中，而不是继续放行流量；活动结束后清理 Redis 库存 Key。''',
        'analysis': '考查秒杀系统的分层削峰、原子扣减、异步化与对账兜底，强调“不能让数据库直面峰值流量”。',
        'points': ['CDN 静态化', 'Lua 原子扣减', 'MQ 异步下单', '幂等消费', '对账补偿'],
        'theory': '秒杀的本质是极高读 QPS 与极低成功率的写请求，需要在入口层拦住绝大多数无效流量。',
        'risk': 'Redis 与 DB 库存不一致会导致超卖或少卖；消息队列积压会让用户长时间看不到结果。',
        'tips': '先算成功请求量，再设计系统容量；不要按峰值 QPS 去扩容数据库。',
    },
    {
        'cat': 'distributed', 'sub': 'dist-design', 'kp': '限流设计', 'domain': '分布式/稳定性',
        'title': '限流配置失效导致下游服务被打挂',
        'bg': '某网关配置了“每秒 1000 次”的限流，但压测发现突发流量仍能打到下游。排查发现使用的是固定窗口计数器，窗口边界出现两倍流量。',
        'scale': '网关 4 实例，下游单实例 500 QPS 容量',
        'stage': '压测与线上灰度',
        'constraints': '不能降低正常用户体验；限流要支持动态调整',
        'roles': '网关开发、SRE',
        'expected': '解释固定窗口缺陷并给出改进方案',
        'answer': '''**1. 问题**：固定窗口在边界处可能让 2 倍流量在极短时间内通过；单机限流在多实例下总量被放大 4 倍。
**2. 算法选择**：改用滑动窗口或令牌桶，令牌桶允许一定突发且平滑；分布式场景用 Redis + Lua 实现全局令牌桶。
**3. 配置治理**：限流规则下发到配置中心，支持动态调整；区分用户维度、接口维度、IP 维度。
**4. 兜底**：限流后返回明确 429 和 Retry-After；配合熔断与线程池隔离，避免下游被打挂。
**5. 验证**：用阶梯压测和边界突发流量验证限流曲线，而不是只看平均 QPS。''',
        'analysis': '考查固定窗口边界问题、滑动窗口/令牌桶差异、分布式限流与多实例总量换算。',
        'points': ['固定窗口边界', '滑动窗口', '令牌桶', 'Redis Lua', '429 Retry-After'],
        'theory': '固定窗口计数器在窗口切换瞬间缺乏约束；令牌桶通过匀速生成令牌控制平均速率并允许有限突发。',
        'risk': '本地限流在多实例下总量放大；令牌桶容量过大会失去保护作用。',
        'tips': '压测一定要覆盖窗口边界，而不是只测稳态平均流量。',
    },
    {
        'cat': 'devops', 'sub': 'ops-observability', 'kp': '发布后性能回退', 'domain': '运维/可观测性',
        'title': '发布后 P99 飙升但错误率正常的定位路径',
        'bg': '某服务发布新版本后错误率没有变化，但 P99 从 120ms 涨到 900ms。团队需要先判断是代码问题、GC 问题还是依赖问题。',
        'scale': '微服务架构，链路追踪 + Prometheus + Grafana',
        'stage': '灰度发布 10% 流量',
        'constraints': '灰度窗口 30 分钟；需要快速决定回滚还是继续',
        'roles': 'SRE、开发、测试',
        'expected': '给出可观测性数据的排查顺序与决策依据',
        'answer': '''**1. 先看链路**：在 APM 中对比新旧版本的 span 耗时，定位耗时增加在哪个调用节点。
**2. 再看资源**：对比 JVM GC 次数/耗时、线程池队列长度、数据库连接池等待时间，判断是否存在资源瓶颈。
**3. 本例发现**：新增的一段链路追踪埋点在每次请求中同步上报，导致线程在 outbound 调用上阻塞；错误率自然不变但延迟显著上升。
**4. 决策**：10 分钟无法确认修复方案，先回滚灰度；改为异步批量上报后重新灰度。
**5. 预防**：发布清单增加“新增同步外部调用”检查项；为 P99 设置独立告警，不只盯错误率。''',
        'analysis': '考查可观测性三支柱的协同使用、延迟与错误率的区分，以及灰度阶段的回滚决策。',
        'points': ['链路追踪', 'P99 告警', 'GC/线程池指标', '同步埋点阻塞', '灰度回滚'],
        'theory': '错误率正常只能说明请求成功，不代表性能没有回退；延迟异常需结合链路与资源指标定位。',
        'risk': '只看平均 latency 会掩盖 P99 劣化；在灰度中反复修改变量会导致无法归因。',
        'tips': '发布前后固定对比同一组黄金指标：延迟、流量、错误率、饱和度。',
    },
    {
        'cat': 'devops', 'sub': 'ops-docker', 'kp': '容器资源限制', 'domain': '运维/容器',
        'title': 'JVM Xmx 与容器 limit 不匹配导致频繁重启',
        'bg': '某服务迁移到 K8s 后 Pod 每半天重启一次，容器 limit 1GB，`-Xmx768m`，监控显示堆峰值 600MB，但 Pod 被 OOMKilled。',
        'scale': 'K8s 1.28，Java 8，容器 limit 1GB',
        'stage': '迁移上线后',
        'constraints': '不能大幅提升 limit；需解释非堆开销',
        'roles': 'SRE、开发',
        'expected': '说明 Java 8 容器感知问题并给出容量规划',
        'answer': '''**1. 原因**：Java 8u131 之前 JVM 不感知 cgroup limit，按宿主机内存计算默认堆；即使显式设置 Xmx，堆外（元空间、线程栈、直接内存、JIT）也占用容器内存，总和超过 limit 就会被 OOMKilled。
**2. 止血**：把 Xmx 调到 512m，给堆外留出空间；升级到 JDK 17 或使用 `-XX:+UseCGroupMemoryLimitForHeap`（Java 8 部分版本支持）。
**3. 规划**：容器 limit = Xmx + 元空间预算 + 线程数 × Xss + 直接内存预算 + 20% 余量。
**4. 验证**：压测观察 RSS 峰值而非只看堆使用率；为容器 OOMKilled 事件配置告警。
**5. 预防**：制作基础镜像时固化 JVM 参数模板，避免每个服务自行填写。''',
        'analysis': '考查 cgroup 内存限制、JVM 进程内存构成，以及容器场景下的堆容量规划。',
        'points': ['cgroup 感知', 'RSS 与 Xmx', '堆外内存预算', 'OOMKilled', 'JDK 17'],
        'theory': '容器 OOMKilled 由内核 cgroup 触发，与 JVM 抛出 OutOfMemoryError 是两回事。',
        'risk': 'Xmx 调得过小会增加 GC 频率；只升级 JDK 不重新压测仍可能超 limit。',
        'tips': '容器里看内存必须看 RSS，不是只看堆。',
    },
    {
        'cat': 'spring', 'sub': 'spring-framework', 'kp': '事务失效', 'domain': '框架/数据一致性',
        'title': 'Spring 声明式事务失效导致部分数据未回滚',
        'bg': '某服务在方法上加了 `@Transactional`，但异常被内部 catch 后只打日志不抛出，导致部分数据写入成功、部分失败。',
        'scale': 'Spring Boot 2.7，MySQL，订单 + 流水两张表',
        'stage': '上线后对账发现',
        'constraints': '不能停服；需要修复历史脏数据',
        'roles': '后端开发、DBA、测试',
        'expected': '列出事务失效场景并给出修复方案',
        'answer': '''**1. 根因**：默认只对 RuntimeException 和 Error 回滚；业务异常被 catch 后未重新抛出，事务认为执行成功并提交。
**2. 其他常见失效**：同类内部方法自调用绕过代理；方法非 public；异常类型配置不匹配；多线程中开启新线程执行 DB 操作不在同一事务。
**3. 修复**：catch 后根据业务语义重新抛出异常，或显式调用 `TransactionAspectSupport.currentTransactionStatus().setRollbackOnly()`。
**4. 验证**：单元测试断言异常场景下两张表都无数据；用 AOP 日志确认事务开启与回滚。
**5. 预防**：代码评审检查 `@Transactional` 方法内的 catch 块；统一异常体系并明确回滚规则。''',
        'analysis': '考查 Spring AOP 代理机制、回滚规则、自调用绕过代理等高频事务失效原因。',
        'points': ['RuntimeException 回滚', 'catch 后抛异常', '自调用失效', 'setRollbackOnly', '代理机制'],
        'theory': 'Spring 声明式事务基于 AOP 代理，只有通过代理对象调用且异常传播到代理层时才会触发回滚。',
        'risk': '直接改为 `rollbackFor=Exception.class` 可能让受检异常也回滚，需与业务语义对齐。',
        'tips': '看到 `@Transactional` 方法里有 catch，就要追问异常去哪了。',
    },
]


BIGTECH = [
    ('java-basic', 'java-basic-collection', 'HashMap', 'HashMap 在 JDK 7 与 JDK 8 的实现差异',
     'JDK 7 使用数组 + 链表，扩容时头插法，并发扩容可能形成环形链表导致 CPU 100%；JDK 8 改为数组 + 链表 + 红黑树，尾插法，链表长度超过 8 且数组容量 >= 64 时树化，扩容顺序保持原序。默认容量 16、负载因子 0.75、阈值 12，扩容为 2 倍。',
     '面试官想确认你是否理解数据结构演进、并发死循环的真实原因，以及树化阈值的设计意图。',
     ['数组+链表', '尾插法', '树化阈值 8/64', '负载因子 0.75', '并发死循环'], 5, 5,
     '先讲结构差异，再说扩容与并发问题：JDK 7 头插法在并发扩容时会让链表成环，JDK 8 尾插法解决了这一点但 HashMap 仍非线程安全。'),
    ('java-basic', 'java-basic-collection', 'ConcurrentHashMap', 'ConcurrentHashMap JDK 7 与 JDK 8 的锁粒度变化',
     'JDK 7 使用 Segment 分段锁，默认 16 段，锁的粒度是段；JDK 8 取消 Segment，改用 Node 数组 + CAS + synchronized 锁单个桶，锁粒度更细，并发度更高。JDK 8 中 `size()` 通过 CounterCell 分段计数避免全局竞争。',
     '考查对并发容器演进的理解，尤其锁粒度与并发度的关系。',
     ['Segment 分段锁', 'CAS', 'synchronized 桶', 'CounterCell', '并发度'], 5, 5,
     '回答时强调“锁粒度从段降到桶”，并说明 JDK 8 用 CAS 初始化与扩容、synchronized 只锁冲突桶。'),
    ('java-concurrent', 'concurrent-jmm', 'volatile', 'volatile 的语义：可见性、有序性与原子性边界',
     'volatile 保证变量对所有线程的可见性（写立即刷新主内存，读从主内存重新加载），并通过插入内存屏障禁止特定指令重排序。它不保证复合操作的原子性，`i++` 仍需 CAS 或锁。典型用法：状态标志位、双重检查单例。',
     '面试官常追问“volatile 能不能替代 synchronized”，需要明确原子性边界。',
     ['可见性', '禁止重排序', '内存屏障', '不保证原子性', 'DCL 单例'], 4, 5,
     '先给三个语义，再举一个正确场景和一个错误场景（`i++`），最后说与 synchronized 的取舍。'),
    ('java-concurrent', 'concurrent-locks', 'AQS', 'AQS 的核心原理与 ReentrantLock 的实现',
     'AQS 维护一个 volatile int state 和一个 CLH 双向队列。独占模式下 state=0 表示锁空闲，线程通过 CAS 修改 state 抢锁，失败者入队并 LockSupport.park 挂起；释放时 state 减到 0 并唤醒后继节点。ReentrantLock 基于 AQS 实现可重入、公平/非公平锁。',
     '考查对 JUC 基石的理解，能否把 state、队列、CAS、park/unpark 串起来。',
     ['state', 'CLH 队列', 'CAS', 'LockSupport', '可重入'], 5, 5,
     '用“一个状态 + 一个队列 + CAS + 挂起唤醒”四句话概括，再落到 ReentrantLock 的可重入计数。'),
    ('java-concurrent', 'concurrent-pool', '线程池', '线程池七大参数与执行流程',
     'corePoolSize、maximumPoolSize、keepAliveTime、unit、workQueue、threadFactory、handler。执行流程：核心线程未满则创建核心线程；否则入队；队列满且线程数小于最大值则创建非核心线程；仍满载则走拒绝策略。线程数估算：CPU 密集型约 CPU 核数，IO 密集型约 2×CPU 核数或按等待/计算比估算。',
     '这是大厂高频追问点，通常接着问队列选择和拒绝策略。',
     ['七大参数', '执行流程', '有界队列', '拒绝策略', '线程数估算'], 4, 5,
     '按“参数 → 流程 → 估算 → 监控”四步回答，强调有界队列和显式拒绝策略。'),
    ('java-concurrent', 'concurrent-containers', 'ThreadLocal', 'ThreadLocal 原理与内存泄漏',
     '每个 Thread 内部有一个 ThreadLocalMap，key 是 ThreadLocal 的弱引用，value 是业务对象强引用。线程被池复用且不调用 remove，key 被 GC 后 value 无法回收形成脏 Entry，既泄漏又可能串号。正确做法是在 finally 中 remove。',
     '考查弱引用设计与工程清理习惯。',
     ['ThreadLocalMap', '弱引用 key', '强引用 value', 'remove()', '线程池复用'], 4, 5,
     '先讲数据结构，再讲弱引用为什么仍会泄漏，最后给出 finally remove 的最佳实践。'),
    ('jvm', 'jvm-memory', '运行时数据区', 'JVM 运行时数据区中哪些是线程私有的',
     '线程私有：程序计数器、Java 虚拟机栈、本地方法栈；线程共享：Java 堆、方法区（含运行时常量池）。直接内存不属于 JVM 规范定义的运行时数据区，但常被 NIO 使用，不受 -Xmx 限制。程序计数器是唯一不会抛 OOM 的区域。',
     '基础但高频，常用来判断候选人是否真正理解内存模型。',
     ['程序计数器', '虚拟机栈', '堆与方法区', '直接内存', 'OOM 边界'], 3, 5,
     '用“三私两享一直属”口诀快速回答，再补一句程序计数器不会 OOM 加分。'),
    ('jvm', 'jvm-gc', 'GC Roots', 'GC Roots 有哪些，三色标记法如何工作',
     'GC Roots 包括虚拟机栈中引用的对象、方法区静态属性/常量引用的对象、本地方法栈 JNI 引用、被 synchronized 持有的对象等。三色标记把对象分为白色（未访问）、灰色（已发现未扫描完）、黑色（已扫描完且存活）；并发标记期间通过读写屏障记录引用变化，避免漏标。',
     '考查可达性分析与并发标记的正确性保证。',
     ['GC Roots', '可达性分析', '三色标记', '漏标', '读写屏障'], 5, 5,
     '先列 GC Roots，再讲三色状态迁移，最后说明并发场景为什么需要屏障。'),
    ('jvm', 'jvm-tuning', '收集器选型', 'CMS、G1、ZGC 的适用场景与取舍',
     'CMS 追求低停顿但使用标记-清除可能产生碎片，并发失败会退化 Full GC；G1 面向服务端大堆，按 Region 回收并可预测停顿；ZGC 通过染色指针与读屏障实现亚毫秒级停顿，适合 TB 级堆与极低延迟要求。JDK 9 默认 G1，JDK 15 ZGC 转正。',
     '考查版本演进与真实选型能力，避免“越新越好”的教条回答。',
     ['CMS', 'G1 Region', 'ZGC 染色指针', '停顿目标', 'JDK 版本'], 4, 5,
     '按“算法—停顿—堆规模—版本状态”四个维度对比，最后给业务场景建议。'),
    ('jvm', 'jvm-classloading', '双亲委派', '双亲委派模型与打破它的典型场景',
     '类加载器收到请求先委派父加载器，父加载器无法完成才自己加载，保证类唯一性与安全。打破场景：SPI（线程上下文类加载器）、OSGi、Tomcat 多应用隔离、热部署。自定义加载器需重写 findClass，若要破坏双亲委派则重写 loadClass。',
     '常追问 Tomcat 如何实现不同 Web 应用同名类隔离。',
     ['委派顺序', '类唯一性', 'SPI', '线程上下文加载器', 'Tomcat 隔离'], 4, 5,
     '先说流程与好处，再举 SPI 与 Tomcat 两个真实打破案例。'),
    ('spring', 'spring-framework', '循环依赖', 'Spring 三级缓存如何解决循环依赖',
     'singletonObjects 存完全初始化 Bean，earlySingletonObjects 存早期引用，singletonFactories 存 ObjectFactory。A 创建时提前暴露工厂，B 依赖 A 时从三级缓存拿到早期引用完成初始化，A 再完成属性填充。注意：构造器循环依赖无法解决，原型 Bean 也不支持。',
     '几乎是大厂 Spring 必问题，需能否说出三级缓存各自职责。',
     ['三级缓存', '早期引用', 'ObjectFactory', '构造器循环依赖', '原型 Bean'], 5, 5,
     '按 A/B 互相依赖的顺序推演一遍，最后主动说出两个不能解决的场景。'),
    ('spring', 'spring-framework', '事务失效', '@Transactional 常见失效场景',
     '常见有：同类内部方法自调用绕过代理；方法非 public；异常被 catch 未抛出；默认只回滚 RuntimeException/Error，受检异常需 rollbackFor；多线程中新线程不在同一事务；类未被 Spring 管理；传播行为配置错误。',
     '面试官会结合项目场景追问“你遇到过吗”。',
     ['AOP 代理', '自调用', '回滚规则', '多线程', 'Bean 管理'], 4, 5,
     '列场景时每条给一句原因，再讲一个真实排查案例更有说服力。'),
    ('spring', 'spring-boot', '自动装配', 'Spring Boot 自动装配原理',
     '启动类上的 @EnableAutoConfiguration 通过 @Import 导入 AutoConfigurationImportSelector，读取 META-INF/spring.factories（或 Spring Boot 3 的 AutoConfiguration.imports）中的配置类。条件注解 @ConditionalOnClass、@ConditionalOnMissingBean 等决定是否生效。自定义 Starter 需提供自动配置类与配置元数据。',
     '考查是否理解“约定优于配置”背后的机制。',
     ['@EnableAutoConfiguration', 'spring.factories', '条件注解', 'Starter', '自动配置类'], 4, 5,
     '按“入口 → 加载配置 → 条件判断 → 自定义 Starter”四步回答。'),
    ('database', 'mysql-index', '索引', 'MySQL 索引失效的常见场景',
     '隐式类型转换、对索引列使用函数或表达式、前置 %LIKE、联合索引不满足最左前缀、OR 连接非索引列、优化器判断全表更快、索引列参与计算。排查用 EXPLAIN 看 type、key、rows。',
     '高频实战题，通常接着问如何设计联合索引。',
     ['隐式转换', '函数', '最左前缀', 'EXPLAIN', '优化器估算'], 4, 5,
     '先列场景，再强调“用 EXPLAIN 验证，不靠经验猜测”。'),
    ('database', 'mysql-transaction', 'MVCC', 'MVCC 与 InnoDB 快照读的实现',
     'InnoDB 通过 undo log 版本链 + ReadView 实现 MVCC。ReadView 记录当前活跃事务 ID 集合，判断版本链中哪个版本对当前事务可见。RC 每次快照读生成新 ReadView，RR 在事务首次快照读时生成并复用，从而避免不可重复读；幻读仍需间隙锁配合。',
     '这是区分“背过隔离级别”和“理解实现”的关键题。',
     ['undo log', 'ReadView', '版本链', 'RC vs RR', '间隙锁'], 5, 5,
     '按“版本链 + ReadView + 隔离级别差异”讲，最后补 RR 下幻读仍需锁。'),
    ('database', 'mysql-transaction', '间隙锁', '间隙锁与幻读的关系',
     '间隙锁锁定索引记录之间的区间，防止其他事务在区间内插入新记录。InnoDB 在 RR 下使用 next-key lock（记录锁 + 间隙锁）解决幻读。但如果是快照读，MVCC 已保证可重复读；当前读（如 SELECT ... FOR UPDATE）才依赖间隙锁。',
     '常追问“MVCC 已经解决幻读了吗”。',
     ['gap lock', 'next-key lock', '当前读', '快照读', 'RR'], 5, 5,
     '明确区分快照读与当前读，再解释 next-key lock 的作用范围。'),
    ('redis', 'redis-ds', 'Redis 数据结构', 'Redis 五种基本数据类型及底层实现',
     'String（SDS）、List（quicklist/ziplist）、Hash（ziplist/hashtable）、Set（intset/hashtable）、ZSet（ziplist/skiplist）。新版本使用 listpack 替代 ziplist。SDS 相比 C 字符串有长度字段、二进制安全、预分配空间等优势。',
     '大厂基础题，常追问为什么用跳表而不是红黑树。',
     ['SDS', 'quicklist', 'hashtable', 'skiplist', 'listpack'], 4, 5,
     '按“类型 → 编码 → 适用条件”整理成表格式回答，跳表优势补充实现简单、范围查询友好。'),
    ('redis', 'redis-cache-problems', '缓存三大问题', '缓存穿透、击穿、雪崩的区别与方案',
     '穿透：查不存在的数据，用布隆过滤器或缓存空值；击穿：单个热点 Key 过期，用互斥重建/逻辑过期；雪崩：大量 Key 同时过期或缓存服务宕机，用 TTL 随机化、多级缓存、高可用与降级。',
     '几乎必问，关键在区分“单个 Key”与“大面积 Key”。',
     ['布隆过滤器', '互斥重建', 'TTL 随机化', '多级缓存', '降级'], 4, 5,
     '先用一句话区分三者，再逐个给方案，最后强调监控与压测。'),
    ('redis', 'redis-consistency', '缓存一致性', '如何保证缓存与数据库的最终一致性',
     '常用 Cache-Aside：读时先读缓存， miss 再读库并回填；写时先更新 DB 再删除缓存。删除失败要重试或投递消息；并发回填可用延迟双删或 binlog 订阅。强一致场景应直接读库或加锁，不依赖缓存事务。',
     '考查是否能说出“为什么删除优于更新”以及失败补偿。',
     ['Cache-Aside', '先删缓存', '失败重试', '延迟双删', '最终一致'], 4, 5,
     '先给标准方案，再讲两个异常（删除失败、并发回填），最后谈一致性级别取舍。'),
    ('redis', 'redis-lock', '分布式锁', 'Redis 分布式锁的安全实现要点',
     '用 `SET key value NX EX` 原子加锁，value 必须唯一；解锁用 Lua 脚本“先比对 value 再删除”，防止误删；长任务需要看门狗续期；集群场景要评估 Redlock 争议与主从切换带来的锁失效。最后仍要在 DB 层做约束兜底。',
     '常追问 Redlock 是否安全，需能说出争议点。',
     ['SET NX EX', '唯一 value', 'Lua 删除', '看门狗', 'DB 兜底'], 5, 5,
     '按“加锁—解锁—续期—兜底”四步回答，主动指出 Redis 锁不是绝对强一致。'),
    ('mq', 'mq-reliability', '消息可靠性', 'Kafka 如何保证消息不丢失',
     '生产端：acks=all 且开启重试、幂等生产者；Broker 端：副本数 > 1、min.insync.replicas 合理、禁用 unclean leader election；消费端：关闭自动提交，业务处理成功后再手动提交 offset。任何“不丢”都是端到端设计，不是单个参数。',
     '面试官期望你按生产—存储—消费三段回答。',
     ['acks=all', 'ISR', '幂等生产者', '手动提交 offset', '端到端'], 4, 5,
     '按三段式回答，最后补一句“at-least-once 下业务仍需幂等”。'),
    ('mq', 'mq-advanced', '顺序消息', 'RocketMQ/Kafka 如何保证消息顺序',
     '全局顺序需要单一分区/队列，吞吐极低；分区顺序通过相同业务 key 哈希到同一队列，并在单线程或单消费者内顺序处理。要注意重试队列可能打乱局部顺序，失败时需暂停该队列后续消息。',
     '常追问“顺序性与吞吐量如何取舍”。',
     ['分区有序', '业务 key 哈希', '单队列消费', '重试打乱', '吞吐取舍'], 4, 5,
     '先区分全局有序与局部有序，再讲 key 路由与消费端串行。'),
    ('distributed', 'dist-theory', 'CAP/BASE', 'CAP 定理与注册中心选型',
     'CAP 指在分布式系统中一致性、可用性、分区容错性无法同时满足，分区容错是客观存在，实际在 C 与 A 间取舍。ZooKeeper/CP 强调一致，Eureka/AP 强调可用，Nacos 支持 CP/AP 切换。BASE 是基本可用、软状态、最终一致。',
     '考查是否能把理论落到具体中间件。',
     ['CAP', 'CP vs AP', '分区容错', 'ZooKeeper', 'Eureka/Nacos'], 4, 5,
     '先讲定理，再给注册中心对照表，最后说明业务场景如何选。'),
    ('distributed', 'dist-transaction', '分布式事务', '分布式事务主流方案对比',
     '2PC 强一致但阻塞且协调者单点；TCC 通过 Try/Confirm/Cancel 业务补偿，性能好但侵入业务；SAGA 长事务拆分为本地事务与补偿，适合长流程但最终一致；可靠消息最终一致适合跨系统异步场景；Seata AT 通过 undo log 自动补偿，侵入较小但存在锁竞争。',
     '大厂系统设计常考，重点是场景匹配而非背概念。',
     ['2PC', 'TCC', 'SAGA', '可靠消息', 'Seata AT'], 5, 5,
     '按“一致性强度—侵入性—性能—适用场景”四个维度对比。'),
    ('distributed', 'dist-id-lock', '分布式 ID', '分布式 ID 生成方案与雪花算法问题',
     '方案有 UUID（无序、索引不友好）、数据库号段（简单、需扩容）、Redis INCR、雪花算法（趋势递增、性能高）。雪花算法 64 位包含符号位、时间戳、机器 ID、序列号；风险是时钟回拨，需通过等待、拒绝或扩展位处理。',
     '常追问“雪花算法时钟回拨怎么办”。',
     ['UUID', '号段模式', 'Snowflake', '时钟回拨', '趋势递增'], 4, 5,
     '先列方案对比，再展开雪花位结构，最后给出时钟回拨的应对策略。'),
    ('distributed', 'dist-design', '幂等设计', '接口幂等性的常见实现方案',
     '通过业务唯一键 + 幂等表/Redis 标记实现；状态机保证重复请求不改变状态；Token 机制防重复提交；数据库唯一索引作为最后防线；MQ 消费以业务 key 判重。关键是幂等键要覆盖完整业务语义，且检查与写入要原子。',
     '支付/订单类岗位必问。',
     ['业务唯一键', '幂等表', '状态机', 'Token', '唯一索引'], 4, 5,
     '先定义幂等，再给方案，最后强调原子性与存储兜底。'),
]


BAGUA = [
    ('java-basic', 'java-basic-oop', '基本类型', 'Java 八大基本类型与包装类',
     'byte/short/int/long/float/double/char/boolean，对应 8 种包装类。包装类是引用类型，可参与泛型与集合；自动装箱拆箱由编译器完成。',
     '基础送分题，注意区分基本类型与包装类、默认值与缓存范围。', ['8 种类型', '自动装箱', '包装类缓存'], 2, 4),
    ('java-basic', 'java-basic-oop', 'equals/hashCode', '== 与 equals 的区别，hashCode 契约',
     '== 比较基本类型值或引用地址；equals 默认比较地址，String/Integer 等重写后比较内容。重写 equals 必须重写 hashCode：相等对象必须产生相同哈希码，不等对象哈希码可相同（冲突）。',
     '高频陷阱题，常追问 HashMap 中为什么必须同时重写。', ['引用比较', '内容比较', 'hashCode 契约', '哈希冲突'], 2, 5),
    ('java-basic', 'java-basic-string', 'String', 'String 为什么不可变',
     'String 内部字符数组被 final 修饰且无修改方法，JDK 9 后改为 byte[] + coder。不可变带来线程安全、字符串常量池复用、hashCode 缓存与安全的参数传递。',
     '考查设计意图而不仅是“final 修饰”。', ['final 字符数组', '常量池', 'hashCode 缓存', '线程安全'], 2, 4),
    ('java-basic', 'java-basic-string', 'StringBuilder', 'String、StringBuilder、StringBuffer 的区别',
     'String 不可变；StringBuilder 可变且非线程安全，性能最高；StringBuffer 方法加 synchronized，线程安全但性能较低。循环拼接字符串优先用 StringBuilder。',
     '注意说清“为什么循环中用 += 性能差”。', ['不可变', '线程安全', '同步开销', '循环拼接'], 2, 4),
    ('java-basic', 'java-basic-oop', 'final/finally/finalize', 'final、finally、finalize 的区别',
     'final 修饰类不可继承、方法不可重写、变量不可重新赋值；finally 用于 try-catch 后必然执行的清理逻辑（除非 JVM 退出）；finalize 是 Object 的废弃方法，JDK 9 起标记废弃，不应依赖其释放资源。',
     '常作为“Java 基础辨析”连考。', ['final 语义', 'finally 执行时机', 'finalize 废弃'], 2, 4),
    ('java-basic', 'java-basic-oop', '重载与重写', '方法重载与重写的区别',
     '重载发生在本类，方法名相同参数列表不同，编译期确定；重写发生在父子类，方法签名相同（协变返回类型允许），运行期动态绑定。private/final/static 方法不能被重写。',
     '注意区分编译期多态与运行期多态。', ['编译期多态', '运行期多态', '方法签名', '协变返回'], 2, 4),
    ('java-basic', 'java-basic-oop', '异常体系', 'Java 异常体系与受检异常',
     'Throwable 下有 Error（JVM 级别错误）和 Exception。Exception 分受检异常（编译期强制处理，如 IOException）与非受检异常（RuntimeException 及其子类）。不要捕获 Throwable 或 Error 做业务逻辑。',
     '常追问“运行时异常需要声明抛出吗”。', ['Error', '受检异常', 'RuntimeException', '异常处理'], 2, 4),
    ('java-basic', 'java-basic-reflection', '泛型擦除', 'Java 泛型擦除是什么',
     '泛型只在编译期提供类型检查，编译后类型参数被擦除为原始类型（有上界擦除到上界），必要时编译器插入强制转换。因此运行时无法直接拿到泛型实参类型，List<String> 与 List<Integer> 运行时类型相同。',
     '常追问“为什么不能 new T()”。', ['编译期检查', '擦除为原始类型', '桥方法', '类型获取限制'], 3, 4),
    ('java-basic', 'java-basic-collection', 'ArrayList/LinkedList', 'ArrayList vs LinkedList：随机访问与增删成本',
     'ArrayList 基于动态数组，随机访问 O(1)，尾部增删快，中间插入删除需搬移元素；LinkedList 基于双向链表，随机访问 O(n)，头尾增删 O(1)，额外内存开销大。实际业务中 ArrayList 通常更优。',
     '别只背复杂度，要能说“为什么链表未必更快”。', ['动态数组', '双向链表', '随机访问', '内存局部性'], 2, 4),
    ('java-basic', 'java-basic-collection', 'HashMap', 'HashMap 的扩容条件与树化条件',
     '容量初始 16，负载因子 0.75，元素数超过 12 时扩容为 2 倍；链表长度达到 8 且数组容量达到 64 时转为红黑树，树节点数小于 6 时退化链表。扩容时按 `(e.hash & oldCap) == 0` 拆分高低位。',
     '常追问“为什么负载因子是 0.75”。', ['负载因子', '树化阈值', '扩容拆分', '哈希冲突'], 3, 5),
    ('java-basic', 'java-basic-io', 'BIO/NIO/AIO', 'BIO / NIO / AIO：同步异步与阻塞模型辨析',
     'BIO 同步阻塞，一个连接一个线程；NIO 同步非阻塞，基于 Channel/Buffer/Selector 多路复用；AIO 异步非阻塞，由操作系统完成后回调。Java 网络高性能框架多用 NIO（如 Netty）。',
     '注意“同步/异步”与“阻塞/非阻塞”两组概念。', ['同步阻塞', 'Selector', 'Buffer', '异步回调'], 3, 4),
    ('java-concurrent', 'concurrent-basics', '线程状态', 'Java 线程的六种状态',
     'NEW、RUNNABLE、BLOCKED、WAITING、TIMED_WAITING、TERMINATED。BLOCKED 是等待监视器锁；WAITING 是无限期等待（wait/join/park），TIMED_WAITING 有超时时间。',
     '排查线程 dump 时必备基础。', ['NEW', 'RUNNABLE', 'BLOCKED', 'WAITING', 'TIMED_WAITING'], 2, 4),
    ('java-concurrent', 'concurrent-basics', 'sleep/wait', 'sleep 与 wait 的区别',
     'sleep 是 Thread 静态方法，不释放锁，时间到自动恢复；wait 是 Object 方法，必须在同步块中调用，会释放对象锁，需 notify/notifyAll 唤醒。两者都会抛 InterruptedException（wait 需要）。',
     '经典辨析题，注意锁释放与所属类。', ['Thread.sleep', 'Object.wait', '释放锁', 'notify'], 2, 5),
    ('java-concurrent', 'concurrent-locks', 'CAS ABA', 'CAS 的 ABA 问题与解决',
     'CAS 比较并交换，期望值与实际值相等才更新。ABA 指值从 A 改为 B 又改回 A，CAS 无法感知中间变化。解决方式是加版本号（AtomicStampedReference）或使用带版本号的字段。',
     '常追问“版本号为什么能解决”。', ['CAS', 'ABA', 'AtomicStampedReference', '版本号'], 3, 4),
    ('java-concurrent', 'concurrent-pool', '线程池状态', '线程池的五种运行状态',
     'RUNNING 接收新任务并处理队列任务；SHUTDOWN 不接收新任务但处理队列；STOP 不接收新任务、不处理队列、中断进行中任务；TIDYING 所有任务结束；TERMINATED 终止完成。由 high 3 位表示状态，低 29 位表示线程数。',
     '进阶题，理解shutdown与shutdownNow差异。', ['RUNNING', 'SHUTDOWN', 'STOP', 'TIDYING', 'TERMINATED'], 4, 4),
    ('jvm', 'jvm-memory', '线程私有区域', '运行时数据区中线程私有的区域',
     '程序计数器、Java 虚拟机栈、本地方法栈是线程私有；Java 堆与方法区线程共享。程序计数器是唯一不会抛 OutOfMemoryError 的区域。',
     '基础题，注意“直接内存不属于运行时数据区”。', ['程序计数器', '虚拟机栈', '本地方法栈', 'OOM 边界'], 2, 5),
    ('jvm', 'jvm-memory', '对象创建', 'HotSpot 中对象创建的步骤',
     '类加载检查 → 分配内存（指针碰撞或空闲列表，TLAB + CAS 保证并发安全）→ 初始化零值 → 设置对象头（Mark Word、类型指针）→ 执行 <init> 方法。',
     '常追问“零值初始化和构造函数初始化顺序”。', ['类加载检查', 'TLAB', '零值初始化', '对象头', '<init>'], 3, 4),
    ('jvm', 'jvm-gc', 'GC 算法', '三种基础垃圾收集算法',
     '标记-清除：简单但产生碎片；标记-复制：无碎片但空间利用率低，适合新生代；标记-整理：无碎片但移动对象开销大，适合老年代。现代收集器多是分代/局部收集的组合。',
     '要能说出每种算法适合的区域。', ['标记清除', '标记复制', '标记整理', '分代收集'], 2, 5),
    ('jvm', 'jvm-gc', '引用类型', 'Java 四种引用类型',
     '强引用普通 new 对象；软引用在内存不足时回收，适合缓存；弱引用下一次 GC 即回收，ThreadLocal key 使用；虚引用必须配合 ReferenceQueue，用于追踪对象回收（如堆外内存释放）。',
     '常与 ThreadLocal、直接内存释放结合考察。', ['强引用', '软引用', '弱引用', '虚引用', 'ReferenceQueue'], 3, 4),
    ('jvm', 'jvm-classloading', '类初始化时机', '触发类初始化的场景',
     'new、getstatic、putstatic、invokestatic 指令；反射调用；子类初始化触发父类；启动类；MethodHandle；接口默认方法被实现时。通过常量池访问（编译期常量）不会触发初始化。',
     '常拿来考“访问静态常量是否初始化”。', ['new', '静态字段', '反射', '父类优先', '编译期常量'], 3, 4),
    ('database', 'other-db', '存储引擎', 'InnoDB 与 MyISAM：事务、锁与索引差异',
     'InnoDB 支持事务、行锁、外键、崩溃恢复，聚簇索引；MyISAM 不支持事务，表锁，非聚簇索引，全文索引曾更有优势。MySQL 5.5 后 InnoDB 是默认引擎。',
     '基础题，注意别只说“一个支持事务”。', ['事务', '行锁', '聚簇索引', '崩溃恢复'], 2, 5),
    ('database', 'mysql-index', 'B+Tree', '为什么 MySQL 索引使用 B+Tree',
     'B+Tree 非叶子节点只存索引不存数据，一个节点可容纳更多键，树更矮、IO 更少；所有数据都在叶子节点且有序链表连接，范围查询效率高；查询性能稳定（都走到叶子）。',
     '对比 B 树和红黑树回答更有说服力。', ['树高', '磁盘 IO', '叶子链表', '范围查询'], 3, 5),
    ('database', 'mysql-transaction', 'ACID', '数据库事务的 ACID 特性',
     '原子性（undo log）、一致性（约束与业务逻辑）、隔离性（锁与 MVCC）、持久性（redo log）。事务是恢复和并发控制的基本单位。',
     '常追问“每个特性靠什么实现”。', ['原子性', '一致性', '隔离性', '持久性', 'undo/redo log'], 2, 4),
    ('database', 'mysql-transaction', '隔离级别', 'MySQL 四种事务隔离级别',
     '读未提交、读已提交、可重复读、串行化。分别解决脏读、不可重复读、幻读问题。InnoDB 默认 RR，通过 MVCC + 间隙锁解决快照读与当前读的幻读问题。',
     '注意区分标准定义与 InnoDB 实现。', ['脏读', '不可重复读', '幻读', 'RR 默认'], 3, 5),
    ('redis', 'redis-ds', '单线程模型', 'Redis 为什么单线程还很快',
     '纯内存操作、高效数据结构、单线程避免上下文切换和锁竞争、I/O 多路复用（epoll）。Redis 6 后引入多线程 I/O 处理网络读写，但命令执行仍是单线程。',
     '要说明“单线程指的是命令执行”。', ['内存操作', 'I/O 多路复用', '无锁', '多线程 I/O'], 3, 5),
    ('redis', 'redis-persistence', '过期删除', 'Redis 过期删除策略与内存淘汰',
     '过期删除采用惰性删除 + 定期删除组合；内存淘汰通过 maxmemory-policy 配置，如 volatile-lru、allkeys-lru、noeviction。过期 Key 不一定在到期瞬间被删除。',
     '常追问“为什么 Key 过期了内存还没降”。', ['惰性删除', '定期删除', 'maxmemory-policy', 'LRU'], 3, 4),
    ('redis', 'redis-persistence', 'RDB/AOF', 'RDB 与 AOF 的区别',
     'RDB 是某一时刻的二进制快照，文件小、恢复快，但可能丢数据；AOF 记录写命令，数据安全性高，文件大、恢复慢。Redis 4 后支持混合持久化，AOF 重写时把 RDB 内容写入 AOF 文件头部。',
     '注意“AOF 重写”不是简单压缩命令。', ['RDB 快照', 'AOF 日志', '混合持久化', 'AOF 重写'], 3, 5),
    ('spring', 'spring-framework', 'Bean 生命周期', 'Spring Bean 从实例化到销毁的完整生命周期',
     '实例化 → 属性赋值 → 设置 BeanName/Aware → BeanPostProcessor before → InitializingBean/afterPropertiesSet/init-method → BeanPostProcessor after（AOP 在此生成代理）→ 使用 → DisposableBean/destroy-method。',
     '常追问“AOP 代理在哪一步生成”。', ['实例化', '属性赋值', 'Aware', 'BeanPostProcessor', '销毁'], 4, 5),
    ('spring', 'spring-framework', 'AOP', 'Spring AOP 的实现方式',
     '基于动态代理：目标类实现接口用 JDK 动态代理，否则用 CGLIB 子类代理。通知类型有 before/after/around/afterReturning/afterThrowing。Spring Boot 默认开启 CGLIB（proxyTargetClass=true）。',
     '注意“AspectJ 是编译期织入，Spring AOP 是运行期代理”。', ['JDK 代理', 'CGLIB', '通知类型', '运行期织入'], 3, 4),
    ('spring', 'spring-framework', 'Spring MVC', 'Spring MVC 请求处理流程',
     '请求先到 DispatcherServlet，通过 HandlerMapping 找到 Handler，HandlerAdapter 执行处理器，返回 ModelAndView 或响应体，ViewResolver 解析视图（REST 场景直接写 JSON），最后渲染返回。',
     '基础框架题，能画出流程更好。', ['DispatcherServlet', 'HandlerMapping', 'HandlerAdapter', 'ViewResolver'], 3, 4),
    ('spring', 'spring-boot', 'Starter', 'Spring Boot Starter 的作用',
     'Starter 把某类功能所需依赖和自动配置打包，业务只需引入一个坐标。它通常包含 autoconfigure 模块、META-INF/spring.factories 或 AutoConfiguration.imports、配置属性类。',
     '常追问“如何自定义 Starter”。', ['依赖聚合', '自动配置', 'spring.factories', '配置属性'], 3, 4),
    ('distributed', 'dist-theory', 'BASE', 'BASE 理论的含义',
     'Basically Available 基本可用、Soft state 软状态、Eventually consistent 最终一致。BASE 是对 CAP 中 AP 的延伸，强调允许中间状态但经过一段时间后达到一致。',
     '常与 CAP 一起考。', ['基本可用', '软状态', '最终一致', 'AP 延伸'], 2, 4),
    ('devops', 'ops-docker', '镜像分层', 'Docker 镜像分层机制',
     'Dockerfile 每条指令生成一层只读镜像层，联合文件系统叠加成最终镜像。层数越多体积与启动开销越大，应合并 RUN 指令、把变化频繁的步骤放后面、使用 .dockerignore。',
     '常追问“如何减小镜像体积”。', ['联合文件系统', '只读层', '构建缓存', '多阶段构建'], 3, 4),
]


def main():
    incident = Pack('tech-incident-cases', '线上故障复盘案例', 'tech',
                    'Java 8+/Spring Boot/常见中间件', source=CASE_SOURCE)
    for item in CASES:
        scenario(incident, item)
    incident.write()

    interview = Pack('tech-bigtech-interview', '大厂高频面试题', 'tech',
                     'JDK 8/11/17 与主流中间件', source=INTERVIEW_SOURCE)
    for cat, sub, kp, title, answer, analysis, points, diff, freq, talk in BIGTECH:
        recall(interview, cat, sub, kp, title, answer, analysis, points,
               diff=diff, freq=freq, tags=['大厂面试', kp],
               interview=talk, source=INTERVIEW_SOURCE)
    interview.write()

    bagua = Pack('tech-bagua', '八股文高频考点', 'tech',
                 'JDK 8/11/17 与主流框架', source=INTERVIEW_SOURCE)
    for cat, sub, kp, title, answer, analysis, points, diff, freq in BAGUA:
        talk = f'**结论**：{answer}\n\n**面试官想听**：{analysis}'
        recall(bagua, cat, sub, kp, title, answer, analysis, points,
               diff=diff, freq=freq, tags=['八股文', kp],
               interview=talk, source=INTERVIEW_SOURCE)
    bagua.write()


if __name__ == '__main__':
    main()
