# -*- coding: utf-8 -*-
"""新增：常用 Java API / 数据库连接池 / 线程池 专项题。

运行：python tool/question_bank_src/gen_api_pools.py
依据官方文档与公开技术资料整理改编，题目与既有题包不重复。
"""
import os
import sys

sys.path.insert(0, os.path.dirname(__file__))
from qbank_lib import Pack

SOURCE = 'KnowStack 原创（依据 JDK/中间件官方文档与公开技术资料整理改编）'


def recall(p, cat, sub, kp, title, question, answer, analysis, points,
           diff=3, freq=4):
    p.q(cat, sub, kp, 'recall', title, question, answer, analysis, points,
        difficulty=diff, frequency=freq, tags=['常用API', kp], sourceName=SOURCE)


def single(p, cat, sub, kp, title, question, options, answer, analysis, points,
           diff=3, freq=4):
    p.q(cat, sub, kp, 'single', title, question, options, answer, analysis, points,
        difficulty=diff, frequency=freq, tags=['常用API', kp], sourceName=SOURCE)


def multiple(p, cat, sub, kp, title, question, options, answers, analysis, points,
             diff=4, freq=4):
    p.q(cat, sub, kp, 'multiple', title, question, options, answers, analysis, points,
        difficulty=diff, frequency=freq, tags=['常用API', kp], sourceName=SOURCE)


def judge(p, cat, sub, kp, title, question, answer, analysis, points,
          diff=3, freq=4):
    # 判断题用 A/B 选项（校验器要求选项 key 为 A-Z），并换算答案
    key = 'A' if answer in ('true', True, 'A') else 'B'
    p.q(cat, sub, kp, 'judge', title, question,
        [('A', '正确'), ('B', '错误')], key, analysis, points,
        difficulty=diff, frequency=freq, tags=['常用API', kp], sourceName=SOURCE)


# ---------------------------------------------------------------- 常用 API
def build_common_api():
    p = Pack('tech-common-api', '常用 Java API 速查', 'tech',
             'JDK 8/11/17/21', source=SOURCE)

    recall(p, 'java-basic', 'java-basic-string', 'String 不可变',
           'String 为什么设计为不可变，底层实现在 JDK 9 后有什么变化？',
           '说明 String 不可变的原因、好处，以及 JDK 9 之后的底层存储变化。',
           '''**不可变原因**：String 对象创建后内容不能修改。JDK 8 底层是 `char[] value`；JDK 9 起改为 `byte[] coder`，并用 `coder`（LATIN1/UTF16）标识编码，纯 Latin-1 字符串可省一半内存。字段均被 `final` 修饰，且不暴露可变数组。

**好处**：
1. 线程安全，可跨线程共享；
2. 字符串常量池可行，相同字面量只存一份；
3. 可作为 HashMap 的 Key，hashCode 缓存（`hash` 字段）不会因内容变化失效；
4. 类加载器、网络连接等场景可安全作为参数。

**注意**：频繁拼接应使用 StringBuilder（单线程）或 StringBuffer（多线程），避免产生大量中间对象。''',
           '高频八股题，需同时答出“不可变的实现保障”与“设计收益”；JDK 9 的 Compact Strings 是常见加分点。',
           ['final 字段', '字符串常量池', 'hashCode 缓存', 'Compact Strings'], 3, 5)

    recall(p, 'java-basic', 'java-basic-string', 'equals 与 ==',
           '"a" == "b" 与 equals 的区别，intern() 的作用是什么？',
           '比较 String 中 == 与 equals 的语义，并说明 intern 的作用。',
           '''- `==` 比较引用地址；`equals` 比较内容（String 重写了 equals）。
- 字面量 `"abc"` 在编译期进入常量池，同一个字面量引用相同；`new String("abc")` 会在堆上新建对象，与常量池对象地址不同。
- `intern()`：若常量池已有等价字符串则返回池中引用，否则把当前字符串加入常量池并返回其引用。
- 不要依赖 intern 做业务判等，始终用 equals；大量调用 intern 可能让常量池膨胀。''',
           '注意说明 new String("abc") 会创建 1 或 2 个对象（常量池不存在时创建两个）。',
           ['引用比较', '内容比较', '字符串常量池', 'intern'], 3, 4)

    recall(p, 'java-basic', 'java-basic-collection', 'Arrays.asList',
           'Arrays.asList 得到的 List 有哪些使用陷阱？',
           '说明 Arrays.asList 返回对象的特性与常见误用。',
           '''1. 返回的是 `java.util.Arrays$ArrayList`（固定长度视图），**不支持 add/remove**，但支持 set。
2. 底层直接引用原数组，修改数组元素会反映到 List。
3. 不支持基本类型数组：`int[] a` 传入后得到的是 `List<int[]>`（只有一个元素），应使用 `Integer[]` 或 `Arrays.stream(a).boxed()`。
4. 想转成真正可变的 ArrayList，需要 `new ArrayList<>(Arrays.asList(...))`。
5. Java 9+ 的 `List.of` 同样不可变，且不允许 null 元素。''',
           '面试常问“为什么 asList 不能 add”，要答出它是数组视图而非 java.util.ArrayList。',
           ['固定长度', '数组视图', '基本类型陷阱', 'List.of'], 3, 4)

    recall(p, 'java-basic', 'java-basic-collection', 'HashMap 源码',
           'HashMap 的 put 流程与扩容条件是什么？JDK 8 有哪些优化？',
           '描述 HashMap 的 put 与 resize 过程。',
           '''**put 流程**：计算 key 的 hash（`h ^ (h >>> 16)` 高低位扰动）→ 数组为空则 resize → 定位桶 `(n-1) & hash` → 桶空则直接放入；否则判断首节点 hash/key 相同则覆盖；若是红黑树节点走树插入；否则链表遍历，找到相同 key 覆盖，未找到则尾插，插入后链表长度 ≥ 8 且数组容量 ≥ 64 时树化。

**扩容**：元素个数超过 `capacity * loadFactor(0.75)` 时 resize 为 2 倍，节点按 `(hash & oldCap) == 0` 拆成两条链，保持相对顺序。

**JDK 8 优化**：链表尾插（避免 JDK 7 头插导致的死链）、链表长度 > 8 转红黑树、hash 扰动简化为一次异或、扩容无需重新计算 hash。''',
           '“8 和 64 两个阈值”与“尾插避免死循环”是必答点。',
           ['扰动函数', '尾插', '红黑树树化', '扩容拆分'], 4, 5)

    single(p, 'java-basic', 'java-basic-collection', '并发容器选型',
           '高并发读多写少场景下应优先选择哪个 Map 实现？',
           '以下哪个 Map 实现适合高并发读多写少且不允许 null key/value？',
           [('A', 'HashMap'), ('B', 'Hashtable'), ('C', 'ConcurrentHashMap'), ('D', 'TreeMap')],
           'C',
           'ConcurrentHashMap 使用 CAS + synchronized（JDK 8）分段控制并发，读操作基本无锁，适合高并发；Hashtable 全局锁性能差；HashMap 非线程安全；TreeMap 基于红黑树且有排序开销。ConcurrentHashMap 不允许 null key/value，避免二义性。',
           ['ConcurrentHashMap', '分段锁', '不允许 null'], 3, 5)

    recall(p, 'java-basic', 'java-basic-io', 'Stream 中间操作',
           'Stream API 中 map 与 flatMap 的核心区别是什么？',
           '说明 map 与 flatMap 的区别并给出典型用例。',
           '''- `map`：一对一映射，每个元素映射为一个结果元素，流中元素个数不变（类型可变）。例：`list.stream().map(User::getName)`。
- `flatMap`：一对多映射后再“摊平”合并为一个流，元素个数可能变多。例：`list.stream().flatMap(u -> u.getTags().stream())` 把每个用户的 List<String> 合并为单个 Stream<String>。
- 二者都是**中间操作**，惰性执行，遇到终端操作才真正处理。''',
           '常配合“如何把 List<List<T>> 转为一维 List”考察。',
           ['一对一', '一对多', '惰性执行', '摊平'], 2, 5)

    recall(p, 'java-basic', 'java-basic-io', 'Stream 终端操作',
           'Stream 的 forEach 与 peek 有什么区别？为什么不建议用 peek 做业务处理？',
           '比较 forEach 与 peek 的语义与副作用。',
           '''- `forEach` 是**终端操作**，遍历后流被消费；`peek` 是**中间操作**，返回新流，需要后续终端操作才会执行。
- `peek` 设计目的是调试（打印日志），Side-effect 应保持无状态、不修改源数据。
- 若只用 `stream.peek(...)` 而没有终端操作，peek 完全不会执行。
- 无状态中间操作（filter/map）可能对每个元素执行一次；短路操作（findFirst）可能只处理部分元素，因此依赖 peek 的副作用计数不可靠。''',
           '要强调“中间操作惰性”和“短路操作跳过元素”两点。',
           ['终端操作', '中间操作', '惰性', '短路'], 3, 4)

    recall(p, 'java-basic', 'java-basic-io', 'Optional',
           'Optional 的 orElse 与 orElseGet 有什么区别？',
           '说明 Optional 中 orElse、orElseGet、orElseThrow 的差异。',
           '''- `orElse(T other)`：无论 Optional 是否有值，**参数都会先计算**。若默认值构造昂贵，会造成浪费。
- `orElseGet(Supplier)`：仅当值为空时才调用 Supplier 计算默认值，惰性求值。
- `orElseThrow(Supplier)`：为空时抛出指定异常。
- 反例：`optional.orElse(createDefault())` 即使有值也会执行 createDefault；应改为 `optional.orElseGet(() -> createDefault())`。
- Optional 主要用于表达“可能为空”的返回值，不建议作为字段或方法参数。''',
           '性能陷阱是高频追问点，要能说出“orElse 参数总是被求值”。',
           ['惰性求值', 'Supplier', '默认值', 'API 语义'], 3, 4)

    recall(p, 'java-basic', 'java-basic-string', 'BigDecimal',
           '为什么金融计算必须使用 BigDecimal 而不是 double？比较时有哪些坑？',
           '说明浮点精度问题与 BigDecimal 的正确使用方式。',
           '''- `double` 是二进制浮点，无法精确表示 0.1 等十进制小数，`0.1 + 0.2 != 0.3`。
- BigDecimal 用十进制表示，适合金额、利率等精确计算。
- **构造**：用 `new BigDecimal("0.1")` 或 `BigDecimal.valueOf(0.1)`，不要用 `new BigDecimal(0.1)`（会把二进制误差带入）。
- **比较**：`equals` 会比较 scale，`new BigDecimal("1.0").equals(new BigDecimal("1.00"))` 为 false；数值比较应使用 `compareTo() == 0`。
- **除法**：`divide` 必须指定 scale 和 RoundingMode，否则除不尽时抛 ArithmeticException。
- **格式化**：展示金额可用 `setScale(2, RoundingMode.HALF_UP)`。''',
           '“equals 比较 scale”和“divide 必须给舍入模式”是最常见的两个坑。',
           ['十进制精度', 'compareTo', 'scale', 'RoundingMode'], 3, 5)

    single(p, 'java-basic', 'java-basic-reflection', 'Objects 工具类',
           'Objects.equals(a, b) 相比 a.equals(b) 的主要优势是？',
           '关于 java.util.Objects.equals 的说法，正确的是？',
           [('A', '性能一定更高'), ('B', '可以避免 a 为 null 时的空指针'),
            ('C', '会调用 a.hashCode'), ('D', '只适用于 String')],
           'B',
           'Objects.equals(a, b) 内部先判断 a == b，再判断 a 是否为 null，最后调用 a.equals(b)，因此当 a 可能为 null 时不会抛 NPE。Objects 还提供 requireNonNull、hash、toString 等工具方法。',
           ['null 安全', 'Objects.equals', 'requireNonNull'], 2, 4)

    recall(p, 'java-basic', 'java-basic-new-features', 'LocalDateTime',
           'Java 8 日期时间 API 相比 SimpleDateFormat 有哪些改进？',
           '说明 java.time 包的核心类型与线程安全性。',
           '''- `SimpleDateFormat` 是**可变且非线程安全**的，共享实例并发调用 format/parse 会得到错误结果或抛异常；旧代码常用 ThreadLocal 规避。
- java.time（JSR-310）中 `LocalDate`（日期）、`LocalTime`（时间）、`LocalDateTime`（日期时间）、`Instant`（时间戳）、`ZonedDateTime`（带时区）、`Duration`/`Period`（时间间隔）都是**不可变且线程安全**的。
- 格式化用 `DateTimeFormatter`，同样线程安全。
- 与旧 API 互转：`Date.from(instant)`、`date.toInstant()`。
- 计算 API 更直观：`plusDays`、`withDayOfMonth`、`isAfter` 等。''',
           '注意说出“不可变 → 线程安全”这一因果关系。',
           ['java.time', '不可变', 'DateTimeFormatter', 'Instant'], 2, 5)

    recall(p, 'java-basic', 'java-basic-new-features', '文本块与 record',
           'Java 15/16 引入的文本块与 record 分别解决什么问题？',
           '简述 Text Blocks 与 Record 的用途和限制。',
           '''- **文本块（Text Block，Java 15 正式）**：用三引号 `"""` 定义多行字符串，自动处理缩进与换行，适合 JSON/SQL/HTML 模板，编译期仍转换为普通 String。
- **record（Java 16 正式）**：不可变透明载体类，`record Point(int x, int y) {}` 自动生成私有 final 字段、规范构造器、equals/hashCode/toString 与访问器。适合 DTO、值对象。
- record 隐式继承 Record，**不能再继承其他类**，但可以实现接口；字段隐式为 final，不能添加非静态字段（可加静态字段）。''',
           'JDK 各版本特性是八股文常考，注意区分“预览”与“正式”。',
           ['Text Block', 'record', '不可变', '值对象'], 3, 4)

    judge(p, 'java-basic', 'java-basic-io', 'try-with-resources',
           'try-with-resources 中多个资源的关闭顺序与异常抑制机制',
           '判断：try-with-resources 中按声明顺序关闭资源，且关闭异常会覆盖 try 块中的异常。',
           'false',
           '关闭顺序与**声明顺序相反**（后声明先关闭）。若 try 块与 close 都抛异常，try 块异常为主异常，close 异常作为 suppressed 异常通过 `getSuppressed()` 获取，不会覆盖主异常。资源需实现 AutoCloseable。',
           ['逆序关闭', 'suppressed', 'AutoCloseable'], 3, 4)

    multiple(p, 'java-basic', 'java-basic-collection', 'List 去重',
           '下面哪些方式可以实现 List 去重且保持原有顺序？',
           '选择所有能保持插入顺序的去重方式。',
           [('A', 'new ArrayList<>(new HashSet<>(list))'),
            ('B', 'list.stream().distinct().collect(Collectors.toList())'),
            ('C', 'new ArrayList<>(new LinkedHashSet<>(list))'),
            ('D', 'list.sort(); 然后相邻比较去重')],
           ['B', 'C'],
           'HashSet 不保证迭代顺序，A 可能打乱顺序；distinct 基于 equals 且保持 encounter order；LinkedHashSet 保持插入顺序；排序去重会改变原有顺序（且 D 未给出完整实现）。',
           ['distinct', 'LinkedHashSet', '顺序保持'], 3, 4)

    recall(p, 'java-basic', 'java-basic-reflection', '泛型擦除',
           'Java 泛型擦除会带来哪些限制？如何获取运行时泛型类型？',
           '说明类型擦除的影响与常见应对方式。',
           '''- 泛型只在编译期检查，运行期被擦除为原始类型（上界），`List<String>` 与 `List<Integer>` 运行时类型都是 `List`。
- 限制：不能 `new T()`、不能 `instanceof List<String>`（只能用 `List<?>`）、不能创建泛型数组、静态方法不能使用类泛型参数。
- 通过反射获取泛型信息：类的字段/方法签名中保留 `Signature` 属性，可用 `field.getGenericType()`、`method.getGenericReturnType()` 获取 `ParameterizedType` 再取 `getActualTypeArguments()`。
- Gson 反序列化泛型需传 `TypeToken<T>` 就是利用这一机制。''',
           '常追问“为什么 List<String> 不能传给 List<Object>”（泛型不协变）。',
           ['类型擦除', 'Signature', 'TypeToken', '不协变'], 4, 4)

    p.write()
    return p


# ---------------------------------------------------------------- 数据库连接池
def build_db_pool():
    p = Pack('tech-db-pool', '数据库连接池专项', 'tech',
             'HikariCP/Druid/Tomcat JDBC/MySQL 8', source=SOURCE)

    recall(p, 'database', 'db-pool', '连接池原理',
           '为什么生产环境必须使用数据库连接池？',
           '说明频繁创建数据库连接的代价与连接池的核心收益。',
           '''**直连代价**：每次 `DriverManager.getConnection` 都要经历 TCP 三次握手、数据库认证、线程/内存分配，关闭时还要四次挥手；MySQL 每个连接对应独立线程，高并发下线程切换与内存开销巨大，且容易超过 max_connections。

**连接池收益**：
1. 预先建立并复用物理连接，避免握手与认证开销；
2. 统一管控连接数量，防止把数据库打挂；
3. 提供连接有效性检测、超时与泄漏检测、监控指标；
4. 应用侧获得“借还”语义，close() 实际是归还连接。''',
           '要点出“close 是归还而非真的断开”，以及连接数并非越大越好。',
           ['复用连接', 'max_connections', '借还语义', '统一管控'], 2, 5)

    single(p, 'database', 'db-pool', 'HikariCP 参数',
           'HikariCP 中控制连接最大空闲时间的参数是哪一个？',
           '下列哪个参数用于设置 HikariCP 中空闲连接被关闭前的最长空闲时间？',
           [('A', 'maxLifetime'), ('B', 'idleTimeout'),
            ('C', 'connectionTimeout'), ('D', 'leakDetectionThreshold')],
           'B',
           '`idleTimeout` 控制空闲连接超过该时间后被回收（仅在 minimumIdle < maximumPoolSize 时生效，默认 600000ms/10 分钟）。`maxLifetime` 是连接最大生存时间（默认 30 分钟），`connectionTimeout` 是获取连接的最长等待时间（默认 30 秒），`leakDetectionThreshold` 用于泄漏检测。',
           ['idleTimeout', 'maxLifetime', 'connectionTimeout'], 3, 5)

    recall(p, 'database', 'db-pool', 'maxLifetime',
           'HikariCP 的 maxLifetime 为什么要小于数据库的 wait_timeout？',
           '解释连接生命周期与数据库服务端超时的关系。',
           '''MySQL 的 `wait_timeout`（默认 8 小时）会在连接空闲超时后由服务端主动断开。若连接池的 `maxLifetime` 大于该值，池中的连接可能已被数据库关闭，应用拿到的是“僵尸连接”，执行 SQL 时报 `Communications link failure` 或 `MySQL server has gone away`。

**最佳实践**：`maxLifetime` 设置为比数据库/中间件（如 ProxySQL、LB）的空闲超时小 30~60 秒，让连接池在服务端断开前主动淘汰连接。HikariCP 默认 maxLifetime = 1800000ms（30 分钟），通常远小于 wait_timeout，是安全默认值。''',
           '这是连接池与数据库配合的经典生产问题。',
           ['wait_timeout', '僵尸连接', 'maxLifetime', '主动淘汰'], 4, 5)

    recall(p, 'database', 'db-pool', '连接池 sizing',
           '连接池大小如何估算？是不是越大越好？',
           '说明连接池容量估算思路与过大带来的风险。',
           '''**理论起点**：HikariCP 官方经验公式 `connections = ((core_count * 2) + effective_spindle_count)`。例如 4 核 + 1 块机械盘 ≈ 9，取 10 左右。现代 SSD 场景磁盘因子接近 1，CPU 核数是主要因素。

**核心认知**：连接池大小取决于**并发事务数**，而不是 QPS 或线程数。多数应用 10~20 个连接即可支撑很高吞吐。

**过大的风险**：
1. MySQL 每个连接一个线程，过多连接导致线程上下文切换与内存暴涨；
2. 连接数超过 `max_connections` 直接拒绝新连接；
3. 更多连接意味着更多锁竞争与缓冲区压力，吞吐反而下降。

**调优方法**：压测观察 `activeConnections`、等待获取连接的线程数、数据库 QPS/Threads_connected，逐步调整。''',
           '能说出“连接数≈CPU*2+磁盘数”和“不是越大越好”即可拿分。',
           ['core_count', 'max_connections', '上下文切换', '压测'], 4, 5)

    recall(p, 'database', 'db-pool', '连接泄漏',
           '如何定位数据库连接泄漏？Druid 与 HikariCP 分别提供什么能力？',
           '描述连接泄漏的现象、定位手段与修复方式。',
           '''**现象**：池内 active 连接持续接近 maximumPoolSize 且不回落，获取连接开始超时，数据库 `Threads_connected` 异常增长。

**定位**：
- HikariCP：设置 `leakDetectionThreshold=30000`（毫秒），连接借出超过阈值未归还会打印**借出时的栈追踪**，直接定位代码行。注意该值须大于最长业务事务时间。
- Druid：开启 `removeAbandoned=true`、`removeAbandonedTimeout=180`、`logAbandoned=true`，超时未归还的连接被强制回收并记录栈；配合内置监控页面观察活跃连接与 SQL。
- 通用手段：检查是否开启事务后未 commit/rollback、ResultSet/Statement 未关闭、异常分支漏关连接（用 try-with-resources）、异步任务跨线程持有连接。

**修复**：统一用 try-with-resources 或模板回调（如 Spring JdbcTemplate），确保异常路径也归还；设置合理事务超时。''',
           '重点是“栈追踪定位借出点”，以及 removeAbandoned 属于兜底手段而非根治。',
           ['leakDetectionThreshold', 'removeAbandoned', '栈追踪', 'try-with-resources'], 4, 5)

    single(p, 'database', 'db-pool', '连接有效性检测',
           '为降低日常请求开销，连接池的有效性检测更推荐哪种配置？',
           '关于连接池连接有效性检测，最佳实践是？',
           [('A', '每次借出都 testOnBorrow'), ('B', '每次归还都 testOnReturn'),
            ('C', '空闲时周期性 testWhileIdle 并配合校验查询'),
            ('D', '完全不检测')],
           'C',
           'testOnBorrow/testOnReturn 会在每次借还时执行校验 SQL，带来额外网络往返，高并发下开销明显。推荐 testWhileIdle=true 配合 timeBetweenEvictionRunsMillis 周期性检测空闲连接，加上合理的 validationQuery（MySQL 可用 `SELECT 1`），兼顾可靠性与性能。',
           ['testWhileIdle', 'validationQuery', '开销权衡'], 3, 4)

    recall(p, 'database', 'db-pool', 'Hikari vs Druid',
           'HikariCP 与 Druid 的主要差异与选型建议是什么？',
           '比较两个主流连接池的定位与适用场景。',
           '''- **HikariCP**：追求极致性能与轻量，代码精简（FastStatementList、 ConcurrentBag 等优化），是 Spring Boot 2+ 默认连接池。功能聚焦，监控需借助 Micrometer/Actuator。
- **Druid**：功能全面，内置 SQL 监控、慢 SQL 统计、防火墙、防 SQL 注入、removeAbandoned，附带监控页面，在国内企业应用广泛。
- **选型**：优先性能、使用 Spring Boot 默认栈、监控体系完善（Prometheus + Grafana）→ HikariCP；需要开箱即用的 SQL 审计与监控后台、强依赖 Druid 特性 → Druid。
- 二者都遵循 JDBC 数据源规范，迁移主要是配置_PROPERTY 名不同。''',
           '不要简单说“Druid 更好”，要按场景给出理由。',
           ['ConcurrentBag', 'SQL 监控', 'Spring Boot 默认', '选型'], 3, 4)

    recall(p, 'database', 'db-pool', ' borrow 超时',
           '获取连接超时（Connection is not available）应如何排查？',
           '应用报 HikariPool-1 - Connection is not available 时的排查思路。',
           '''1. **看池状态**：打印/查看 `active`、`idle`、`pendingThreads`（等待获取连接的线程数），确认是否已打满。
2. **看等待时间**：`connectionTimeout` 默认 30s，超时说明连接长期未归还。
3. **找慢 SQL / 长事务**：数据库侧查 `information_schema.innodb_trx`、`SHOW PROCESSLIST`，看是否有执行几分钟的事务或未提交事务占用连接。
4. **找泄漏**：开启 leakDetectionThreshold，看是否有借出不归还的栈。
5. **看容量与流量**：瞬时流量是否远超池容量，必要时限流/扩容，但不要盲目把 maximumPoolSize 调到几百。
6. **看网络**：数据库代理、LB 是否主动断链导致大量无效连接。''',
           '按“池状态 → 慢 SQL/长事务 → 泄漏 → 容量 → 网络”分层作答更清晰。',
           ['connectionTimeout', 'pendingThreads', 'innodb_trx', '泄漏检测'], 4, 5)

    multiple(p, 'database', 'db-pool', '连接池配置',
           '关于数据库连接池配置，下列说法正确的有哪些？',
           '选择所有正确的说法。',
           [('A', 'maximumPoolSize 不是越大越好，需结合数据库处理能力'),
            ('B', 'minIdle 表示池中保持的最小空闲连接数'),
            ('C', '连接用完后调用 close() 会把物理连接真正关闭'),
            ('D', 'maxLifetime 应小于数据库 wait_timeout')],
           ['A', 'B', 'D'],
           '连接池场景下 close() 只是把连接归还池中，并非关闭物理连接，C 错误。A、B、D 均为正确实践。',
           ['maximumPoolSize', 'minIdle', '归还语义', 'maxLifetime'], 3, 5)

    recall(p, 'database', 'db-pool', '事务与连接绑定',
           'Spring 事务是如何保证同一个事务使用同一个数据库连接的？',
           '说明事务管理器与连接池协作时的连接绑定机制。',
           '''- Spring 的 `DataSourceTransactionManager` 在事务开始时从 DataSource 借出连接，并通过 `TransactionSynchronizationManager.bindResource(dataSource, holder)` 把连接绑定到**当前线程**的 ThreadLocal。
- 事务内的所有 DAO 调用通过 `DataSourceUtils.getConnection()` 获取连接，会优先从 ThreadLocal 拿到同一个连接，保证处于同一事务上下文。
- 事务结束（commit/rollback）后解绑并归还连接。
- 因此**不能在事务中切换线程**或手动 `DataSource.getConnection()`，否则会拿到另一个连接，导致事务失效或连接泄漏。''',
           '常追问“为什么事务里开启新线程写库不回滚”。',
           ['ThreadLocal', 'bindResource', 'DataSourceUtils', '事务失效'], 4, 4)

    judge(p, 'database', 'db-pool', 'PreparedStatement 缓存',
           '开启 PreparedStatement 缓存一定会提升性能，且缓存越大越好。',
           '判断该说法是否正确。',
           'false',
           'PreparedStatementCache 可复用预编译语句、减少 SQL 解析开销，但并非越大越好：缓存过大会占用更多内存，且 SQL 变体多时命中率低（如拼接 SQL 导致每条都不同）。Druid 的 poolPreparedStatements 与 maxOpenPreparedStatements、Hikari 的 preparedStatementCacheSize 需按 SQL 模式数量合理设置；使用占位符参数化 SQL 才能提高命中率。',
           ['预编译缓存', 'SQL 变体', '命中率'], 3, 4)

    p.write()
    return p


# ---------------------------------------------------------------- 线程池
def build_thread_pool():
    p = Pack('tech-thread-pool', '线程池进阶专项', 'tech',
             'JDK 8/11/17 ThreadPoolExecutor/ForkJoinPool', source=SOURCE)

    recall(p, 'java-concurrent', 'concurrent-pool', 'execute 与 submit',
           'ThreadPoolExecutor 的 execute 与 submit 有什么区别？',
           '比较两个提交任务的方法在异常与返回值上的差异。',
           '''- `execute(Runnable)`：无返回值；任务抛出未捕获异常时，工作线程会退出，线程池补充新线程，异常打印到控制台。
- `submit(Callable/Runnable)`：返回 `Future`，可 `get()` 获取结果；任务异常被包装进 Future，只有调用 `get()` 时才以 `ExecutionException` 抛出，不调用则异常被“吞掉”。
- 需要感知任务失败时优先 submit + get（或 FutureTask）；只关心执行且不关心结果时可用 execute。
- 通过重写 `afterExecute` 或自定义 `UncaughtExceptionHandler` 可统一收集 execute 的异常。''',
           '“submit 吞异常”是生产事故高频考点。',
           ['execute', 'submit', 'Future', 'ExecutionException'], 3, 5)

    single(p, 'java-concurrent', 'concurrent-pool', '拒绝策略',
           '当线程池队列已满且线程数达到 maximumPoolSize 时，默认拒绝策略是？',
           'ThreadPoolExecutor 默认的拒绝策略是哪一个？',
           [('A', 'CallerRunsPolicy'), ('B', 'AbortPolicy'),
            ('C', 'DiscardPolicy'), ('D', 'DiscardOldestPolicy')],
           'B',
           '默认使用 AbortPolicy，直接抛出 RejectedExecutionException。CallerRunsPolicy 让提交任务的线程自己执行（天然背压）；DiscardPolicy 静默丢弃；DiscardOldestPolicy 丢弃队列中最老的任务后重试。',
           ['AbortPolicy', 'CallerRunsPolicy', '背压'], 2, 5)

    recall(p, 'java-concurrent', 'concurrent-pool', '队列选型',
           '线程池中常用阻塞队列有哪些？各自对线程创建的影响是什么？',
           '说明不同 BlockingQueue 与 corePoolSize/maxPoolSize 的互动。',
           '''- `ArrayBlockingQueue`：有界数组队列，容量固定，最常用，便于控制风险。
- `LinkedBlockingQueue`：默认无界（Integer.MAX_VALUE），**任务持续入队会导致 maximumPoolSize 失效**，可能 OOM；建议指定容量。Executors.newFixedThreadPool 使用的就是无界 LinkedBlockingQueue。
- `SynchronousQueue`：不存储元素，每个 put 必须等待 take，任务直接交给线程，因此来一个任务就可能创建线程直到 maxPoolSize；newCachedThreadPool 使用它。
- `PriorityBlockingQueue`：无界优先级队列，按优先级执行，同样有 OOM 风险。
- `DelayedWorkQueue`：延时队列，用于 ScheduledThreadPoolExecutor。

**执行流程**：core 线程未满→创建 core 线程；否则入队；队列满且线程数 < max→创建非 core 线程；再满则触发拒绝策略。''',
           '要讲清“无界队列让 maxPoolSize 失效”这一关键结论。',
           ['ArrayBlockingQueue', 'LinkedBlockingQueue', 'SynchronousQueue', '执行流程'], 4, 5)

    recall(p, 'java-concurrent', 'concurrent-pool', '线程池 sizing',
           'CPU 密集与 IO 密集任务的线程池大小如何估算？',
           '给出两类任务线程数的经验公式与理由。',
           '''- **CPU 密集型**（加密、压缩、计算）：线程数 ≈ CPU 核数 或 核数 + 1。线程过多只会增加上下文切换，不会提升 CPU 利用率。
- **IO 密集型**（网络请求、数据库访问、文件 IO）：线程数 ≈ CPU 核数 × (1 + IO 等待时间 / CPU 计算时间)。例如等待占 90%，则系数约 10，4 核约 40 线程。也可先用 `Ncpu * 2` 起步压测调整。
- 通用经验：`线程数 = Ncpu * Ucpu * (1 + W/C)`，其中 Ucpu 为期望 CPU 利用率（0~1）。
- 注意线程数还受下游（数据库连接池、限流、文件句柄）约束，避免“线程等连接”造成堆积。''',
           '最好能说出 W/C 公式，并指出连接池容量应与线程数匹配。',
           ['CPU 密集', 'IO 密集', 'W/C', '上下文切换'], 3, 5)

    recall(p, 'java-concurrent', 'concurrent-pool', '线程池状态',
           'ThreadPoolExecutor 的生命周期状态如何流转？shutdown 与 shutdownNow 有何区别？',
           '说明 RUNNING/SHUTDOWN/STOP/TIDYING/TERMINATED 与关闭方法差异。',
           '''**状态流转**：RUNNING（接收新任务、处理队列任务）→ SHUTDOWN（不接收新任务，但处理队列任务）→ STOP（不接收新任务、不处理队列任务、中断进行中任务）→ TIDYING（所有任务结束，workCount=0）→ TERMINATED（terminated() 执行完）。

- `shutdown()`：平滑关闭，已提交任务继续执行，队列任务处理完再关闭，不中断正在运行的任务。
- `shutdownNow()`：立即关闭，尝试中断正在执行的任务，返回队列中未执行的任务列表。
- `awaitTermination(timeout)` 常配合 shutdown 使用，等待关闭完成。''',
           '区别要落在“是否处理队列任务”和“是否中断在跑的任务”两点。',
           ['RUNNING', 'SHUTDOWN', 'STOP', 'shutdownNow'], 4, 4)

    recall(p, 'java-concurrent', 'concurrent-pool', '异常处理',
           '线程池中任务抛异常会导致什么后果？如何统一捕获？',
           '描述工作线程异常逃逸的影响与捕获方案。',
           '''- `execute` 提交的任务抛出未捕获异常：该工作线程会终止退出，线程池检测到 worker 数不足后补充新线程；异常堆栈默认输出到控制台。
- `submit` 提交的任务异常被存进 Future，不调用 get() 就“消失”。
- **统一捕获方案**：
  1. 自定义 ThreadFactory，给线程设置 `UncaughtExceptionHandler`（对 execute 有效）；
  2. 重写 `afterExecute(Runnable r, Throwable t)`（execute 场景 t 非空；submit 的异常在 FutureTask 内部，需特殊处理）；
  3. 任务内部 try-catch 兜底并记录日志（最可靠）；
  4. 对 submit 的 Future 统一注册回调或在 get() 处捕获 ExecutionException。''',
           '面试常结合“为什么线上线程池 silently 丢任务”追问。',
           ['UncaughtExceptionHandler', 'afterExecute', 'ExecutionException', '兜底'], 4, 5)

    multiple(p, 'java-concurrent', 'concurrent-pool', 'Executors 风险',
           '为什么阿里巴巴规约不建议使用 Executors 创建线程池？',
           '选择所有正确的理由。',
           [('A', 'newFixedThreadPool 使用无界队列，可能堆积导致 OOM'),
            ('B', 'newCachedThreadPool 最大线程数近似无限，可能创建大量线程'),
            ('C', 'Executors 返回的线程池不支持异步执行'),
            ('D', '显式使用 ThreadPoolExecutor 便于明确队列容量与拒绝策略')],
           ['A', 'B', 'D'],
           'C 错误：Executors 创建的线程池当然支持异步执行。风险在于隐藏的默认参数：无界队列与近乎无限线程数，且不易自定义拒绝策略与监控，因此推荐显式构造 ThreadPoolExecutor。',
           ['newFixedThreadPool', 'newCachedThreadPool', 'OOM', '显式配置'], 3, 5)

    recall(p, 'java-concurrent', 'concurrent-pool', 'ThreadLocal 泄漏',
           '线程池中使用 ThreadLocal 为什么容易发生内存泄漏？',
           '说明 ThreadLocalMap 弱引用与线程复用的关系。',
           '''- ThreadLocalMap 的 key 是 ThreadLocal 的**弱引用**，value 是强引用。
- 当 ThreadLocal 变量不再被外部强引用时，key 被 GC 回收变为 null，但 value 仍被 Entry 强引用，若线程长期存活（线程池核心线程不会销毁），value 永远无法回收 → 内存泄漏。
- 线程池复用线程，一个任务放入的 ThreadLocal 若不清理，会被后续任务看到，造成**数据串用**。
- **正确做法**：使用完在 finally 中调用 `threadLocal.remove()`；尽量用 static final 修饰 ThreadLocal；不要在线程池中存放大对象。''',
           '要能画出“弱引用 key + 强引用 value + 长生命周期线程”的因果链。',
           ['弱引用', 'ThreadLocalMap', 'remove', '线程复用'], 4, 5)

    recall(p, 'java-concurrent', 'concurrent-pool', 'ForkJoinPool',
           'ForkJoinPool 的工作窃取机制是什么？适合什么场景？',
           '说明 work-stealing 原理与适用任务类型。',
           '''- 每个工作线程维护一个**双端队列（Deque）**：自己 fork 出的子任务从队尾 push/pop（LIFO），而其他线程窃取时从队头 take（FIFO），减少竞争。
- 线程空闲时主动从其他线程队列头“窃取”任务执行，保持 CPU 利用率。
- 适合**可拆分的分治任务**（递归、排序、矩阵计算、并行流），`parallelStream` 默认使用公共 ForkJoinPool（commonPool，并行度 = CPU 核数 - 1）。
- 不适合阻塞型 IO 任务：线程阻塞会降低窃取效率；Java 19+ 的虚拟线程更适合高并发 IO。''',
           '注意“自己的任务 LIFO、窃取别人的 FIFO”这一细节。',
           ['工作窃取', '双端队列', '分治', 'parallelStream'], 4, 4)

    recall(p, 'java-concurrent', 'concurrent-pool', 'CompletableFuture',
           'CompletableFuture 相比 Future 有哪些优势？异常处理如何做？',
           '说明 CompletableFuture 的异步编排能力。',
           '''- `Future` 只能阻塞 get() 拿结果，无法回调；`CompletableFuture` 实现 CompletionStage，支持 `thenApply/thenAccept/thenCompose/thenCombine/allOf/anyOf` 等链式编排。
- 可指定线程池执行（`thenApplyAsync(fn, executor)`），避免默认使用 ForkJoinPool.commonPool。
- 异常处理：`exceptionally(fn)` 提供降级值；`handle((v, ex) -> ...)` 无论成功失败都处理；`whenComplete` 只做副作用不改变结果。
- 注意：`allOf().get()` 不会自动丢弃已完成 Future 的结果，需手动遍历；异常不处理会被静默包装在 CompletionException 中。''',
           '常追问“allOf 中有任务失败会怎样”——join 抛 CompletionException。',
           ['CompletionStage', '异步编排', 'exceptionally', 'allOf'], 4, 5)

    judge(p, 'java-concurrent', 'concurrent-pool', 'allowCoreThreadTimeOut',
           '设置 allowCoreThreadTimeOut(true) 后，核心线程在空闲时也会被回收。',
           '判断该说法是否正确。',
           'true',
           '默认情况下核心线程即使空闲也不会被销毁（keepAliveTime 只对非核心线程生效）。调用 `allowCoreThreadTimeOut(true)` 后，核心线程在超过 keepAliveTime 仍无任务时会被回收，适合流量波动大、希望释放资源的场景（该值为 true 时 keepAliveTime 必须大于 0）。',
           ['allowCoreThreadTimeOut', 'keepAliveTime', '核心线程'], 3, 4)

    recall(p, 'java-concurrent', 'concurrent-pool', '线程池监控',
           '生产环境应如何监控线程池？关键指标有哪些？',
           '列举线程池监控指标与告警思路。',
           '''**关键指标**：
- `getPoolSize()` 当前线程数、`getCorePoolSize()` / `getMaximumPoolSize()`；
- `getActiveCount()` 活跃线程数（近似值）、`getQueue().size()` 队列积压量；
- `getCompletedTaskCount()` 已完成任务数、`getTaskCount()` 总任务数；
- 拒绝次数（自定义 RejectedExecutionHandler 计数）、任务执行耗时（afterExecute 统计）。

**告警思路**：队列持续接近容量、active/poolSize 长期接近 1、拒绝次数 > 0、任务 P99 耗时突增、等待获取下游连接超时增多。

**实践**：把指标接入 Micrometer/Prometheus，按线程池名称打标签；给线程设置有意义的名称（自定义 ThreadFactory）便于 jstack 定位。''',
           '能说出“队列积压 + 拒绝次数 + 活跃比”三个核心指标即可。',
           ['getActiveCount', 'queue size', '拒绝次数', 'Micrometer'], 3, 4)

    p.write()
    return p


def main():
    build_common_api()
    build_db_pool()
    build_thread_pool()


if __name__ == '__main__':
    main()
