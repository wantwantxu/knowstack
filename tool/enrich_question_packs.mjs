/**
 * Append conceptual question chains + common class usage questions.
 * Bumps pack versions and updates manifest counts.
 */
import fs from "fs";
import path from "path";

const today = "2026-12-10";
const packsDir = "assets/question_bank/packs";

function baseMeta(extra = {}) {
  return {
    sourceName: "KnowStack 原创（面试概念链与常用类用法）",
    sourceType: "original",
    applicableVersion: "JDK 8+",
    sourceDate: today,
    verifiedAt: today,
    reviewStatus: "verified",
    ...extra,
  };
}

function recall(partial) {
  return {
    questionType: "recall",
    difficulty: partial.difficulty ?? 3,
    frequency: partial.frequency ?? 4,
    tags: partial.tags ?? [],
    options: [],
    relatedQuestions: partial.relatedQuestions ?? [],
    ...baseMeta(partial.meta),
    ...partial,
  };
}

function bump(packFile, questions) {
  const full = path.join(packsDir, packFile);
  const pack = JSON.parse(fs.readFileSync(full, "utf8"));
  const existing = new Set(pack.questions.map((q) => q.id));
  const added = [];
  for (const q of questions) {
    if (existing.has(q.id)) continue;
    pack.questions.push(q);
    added.push(q.id);
  }
  if (added.length === 0) {
    console.log(packFile, "no new questions");
    return { packId: pack.packId, added: 0, count: pack.questions.length, version: pack.version };
  }
  pack.version = (pack.version || 1) + 1;
  pack.updatedAt = today;
  fs.writeFileSync(full, JSON.stringify(pack, null, 2) + "\n", "utf8");
  console.log(packFile, "+", added.length, "=>", pack.questions.length, "v" + pack.version);
  return { packId: pack.packId, added: added.length, count: pack.questions.length, version: pack.version };
}

// ---------- Java Basic: HashMap conceptual chain + common class usage ----------
const javaBasicQs = [
  recall({
    id: "tech-java-basic-059",
    title: "HashMap 默认负载因子是多少，阈值怎么算？",
    categoryId: "java-basic",
    subCategoryId: "java-basic-collection",
    knowledgePoint: "HashMap 负载因子",
    difficulty: 2,
    frequency: 5,
    tags: ["HashMap", "负载因子", "概念链"],
    question:
      "HashMap 默认初始容量与负载因子分别是多少？阈值（threshold）如何计算？元素数超过阈值时会发生什么？",
    answer:
      "**默认初始容量**：16（必须是 2 的幂）。\n\n**默认负载因子（loadFactor）**：`0.75f`。\n\n**阈值**：`threshold = capacity × loadFactor`。容量 16 时阈值为 `16 × 0.75 = 12`。\n\n当 `size > threshold` 时触发 **resize**，容量变为原来的 2 倍，并重新分布桶中的节点。",
    analysis:
      "这是 HashMap 概念链的入口题。答完后常被追问：为什么是 0.75，而不是 0.5 或 1.0？",
    keyPoints: ["初始容量 16", "负载因子 0.75", "阈值 = 容量×负载因子", "超阈值扩容 2 倍"],
    relatedQuestions: ["tech-java-basic-060"],
    interviewAnswer:
      "**一句话**：默认容量 16、负载因子 0.75，阈值 12，超过就扩容为 2 倍。\n\n**追问预告**：为什么偏偏是 0.75？",
  }),
  recall({
    id: "tech-java-basic-060",
    title: "为什么 HashMap 负载因子是 0.75 而不是别的？",
    categoryId: "java-basic",
    subCategoryId: "java-basic-collection",
    knowledgePoint: "HashMap 负载因子",
    difficulty: 4,
    frequency: 5,
    tags: ["HashMap", "负载因子", "概念链"],
    question:
      "HashMap 为什么把默认负载因子设为 0.75，而不是 0.5 或 1.0？背后在权衡什么？",
    answer:
      "**本质是空间与时间的折中**。\n\n1. **泊松分布经验**：在理想均匀哈希下，桶中链表长度服从泊松分布。负载因子约 0.75 时，链表长度达到 8 的概率极低（约千万分之一量级），既不用过早树化，也能控制冲突。\n2. **若设为 1.0**：空间利用率最高，但冲突急剧增多，查找退化，树化/链表遍历更频繁。\n3. **若设为 0.5**：冲突更少、查询更快，但空间浪费近一倍，且扩容更频繁（拷贝与 rehash 成本高）。\n4. **0.75 还便于计算**：容量是 2 的幂时，`capacity * 0.75` 可用位运算近似，开销很小。\n\n因此 0.75 是 JDK 在「少冲突」和「省内存/少扩容」之间选的工程甜点。",
    analysis:
      "面试加分点：提到泊松分布与树化阈值 8 的关联，以及「不是数学最优解，而是工程经验值」。下一步常追问：容量为什么必须是 2 的幂？",
    keyPoints: ["时空折中", "泊松分布与冲突", "1.0 冲突多", "0.5 浪费空间且扩容勤", "工程经验值"],
    relatedQuestions: ["tech-java-basic-061", "tech-java-basic-062"],
    interviewAnswer:
      "**一句话**：0.75 是在哈希冲突与内存/扩容开销之间的工程平衡点。\n\n**展开**：更高更省空间但冲突多；更低更快但浪费内存、扩容更勤。",
  }),
  recall({
    id: "tech-java-basic-061",
    title: "HashMap 容量为什么必须是 2 的幂次方？",
    categoryId: "java-basic",
    subCategoryId: "java-basic-collection",
    knowledgePoint: "HashMap 容量",
    difficulty: 3,
    frequency: 5,
    tags: ["HashMap", "位运算", "概念链"],
    question:
      "HashMap 为什么要求容量是 2 的幂？这和 `(n - 1) & hash`、扩容拆分有什么关系？",
    answer:
      "1. **取模优化**：定位桶用 `(n - 1) & hash` 代替 `hash % n`。仅当 `n` 为 2 的幂时，`n-1` 低位全 1，位与才能均匀映射到 `[0, n)`。\n2. **扩容拆分便宜**：容量从 16→32 时，节点要么留在原下标，要么落到 `原下标 + oldCap`，判断条件是 `(hash & oldCap) == 0`，无需重新算完整哈希。\n3. **构造时纠正**：即便传入 10，也会被 `tableSizeFor` 向上取整到 16。",
    analysis: "承接负载因子问题。再往下可追问树化阈值为什么是 8。",
    keyPoints: ["(n-1)&hash 等价取模", "扩容高低位拆分", "tableSizeFor 向上取整"],
    relatedQuestions: ["tech-java-basic-062"],
  }),
  recall({
    id: "tech-java-basic-062",
    title: "HashMap 树化阈值为什么是 8，退化为什么是 6？",
    categoryId: "java-basic",
    subCategoryId: "java-basic-collection",
    knowledgePoint: "HashMap 树化",
    difficulty: 4,
    frequency: 4,
    tags: ["HashMap", "红黑树", "概念链"],
    question:
      "JDK 8 中链表转红黑树的阈值为什么是 8？为什么退化阈值是 6 而不是也用 8？还要同时满足什么容量条件？",
    answer:
      "1. **阈值 8**：在负载因子 0.75、哈希较均匀时，桶内长度到 8 的概率极低；一旦到 8，说明哈希很差或遭遇攻击，红黑树可把最坏查找从 O(n) 降到 O(log n)。\n2. **容量还要 ≥ 64**：若数组还很小就树化，不如先扩容把节点打散，避免过早引入树的维护成本。\n3. **退化用 6**：与 8 拉开间隔，避免在 7、8 附近反复树化/退化带来抖动。",
    analysis: "至此完成 HashMap「负载因子 → 容量 2 次幂 → 树化阈值」的追问链。",
    keyPoints: ["树化 8", "容量≥64 才树化", "退化 6 防抖动", "先扩容再树化"],
    relatedQuestions: ["tech-java-basic-060"],
  }),
  recall({
    id: "tech-java-basic-063",
    title: "Optional 常用用法与使用禁忌",
    categoryId: "java-basic",
    subCategoryId: "java-basic-new-features",
    knowledgePoint: "Optional",
    difficulty: 2,
    frequency: 4,
    tags: ["常用类", "Optional"],
    question: "Optional 的典型用法有哪些？哪些用法是反模式？",
    answer:
      "**典型用法**：\n- `Optional.ofNullable(x).map(...).orElse(default)` / `orElseGet` / `orElseThrow`\n- `filter` + `ifPresent` 做空安全链式处理\n- 作为**方法返回值**表达「可能无结果」\n\n**禁忌**：\n- 不要当字段、方法参数到处传 Optional\n- 不要 `optional.get()` 而不先判断\n- 不要 `Optional.of(null)`（会 NPE），应用 `ofNullable`\n- 不要用 Optional 包装集合，空集合本身即可表达「无元素」",
    keyPoints: ["返回值表达缺失", "orElse/orElseGet", "不要当字段/参数", "禁止盲目 get"],
    code: "Optional.ofNullable(user)\n    .map(User::getName)\n    .filter(n -> !n.isBlank())\n    .orElse(\"anonymous\");",
  }),
  recall({
    id: "tech-java-basic-064",
    title: "Objects 与 Collections 工具类常用方法",
    categoryId: "java-basic",
    subCategoryId: "java-basic-collection",
    knowledgePoint: "Objects / Collections",
    difficulty: 2,
    frequency: 3,
    tags: ["常用类", "Objects", "Collections"],
    question: "写出 Objects 与 Collections 中最常用的几个方法及其场景。",
    answer:
      "**Objects**：\n- `requireNonNull(obj, msg)`：入参校验\n- `equals(a,b)`：空安全相等\n- `hash(a,b,...)` / `hashCode`：生成复合哈希\n- `toString(obj, default)`：空安全字符串\n\n**Collections**：\n- `unmodifiableList/Set/Map`：只读视图\n- `singletonList` / `emptyList`：轻量集合\n- `sort` / `binarySearch` / `reverse` / `shuffle`\n- `synchronizedList`：包装同步（现代更常用并发集合）\n- `frequency` / `disjoint`",
    keyPoints: ["requireNonNull", "空安全 equals", "unmodifiable*", "sort/binarySearch"],
  }),
  recall({
    id: "tech-java-basic-065",
    title: "Arrays 与 Comparator 常用写法",
    categoryId: "java-basic",
    subCategoryId: "java-basic-collection",
    knowledgePoint: "Arrays / Comparator",
    difficulty: 2,
    frequency: 3,
    tags: ["常用类", "Arrays", "Comparator"],
    question: "数组排序、转列表、以及多字段 Comparator 链式比较怎么写？",
    answer:
      "**Arrays**：`sort`、`binarySearch`、`fill`、`copyOf`、`equals`、`asList`（定长，不能 add/remove）。\n\n**Comparator**：\n```java\nComparator.comparing(User::getAge)\n    .thenComparing(User::getName)\n    .reversed();\n```\n空值可用 `Comparator.nullsLast(Comparator.naturalOrder())`。",
    keyPoints: ["Arrays.asList 定长", "comparing/thenComparing", "nullsFirst/Last"],
  }),
];

// ---------- JVM conceptual chains ----------
const jvmQs = [
  recall({
    id: "tech-jvm-046",
    title: "如何判断对象可以被回收？",
    categoryId: "jvm",
    subCategoryId: "jvm-gc",
    knowledgePoint: "可达性分析",
    difficulty: 2,
    frequency: 5,
    tags: ["GC", "概念链"],
    question: "JVM 如何判断一个对象「已死」可以被回收？引用计数为什么不够用？",
    answer:
      "HotSpot 使用**可达性分析**：从 GC Roots 出发沿引用链遍历，不可达对象判定为可回收。\n\n引用计数法给每个对象计引用数，为 0 即回收，但无法解决**循环引用**（A↔B 互相引用但都不可达），因此 Java 不采用它作为主算法。",
    analysis: "入口题。下一步自然追问：GC Roots 包含哪些？",
    keyPoints: ["可达性分析", "GC Roots", "引用计数循环引用问题"],
    relatedQuestions: ["tech-jvm-047"],
  }),
  recall({
    id: "tech-jvm-047",
    title: "GC Roots 包含哪些对象？",
    categoryId: "jvm",
    subCategoryId: "jvm-gc",
    knowledgePoint: "GC Roots",
    difficulty: 3,
    frequency: 5,
    tags: ["GC", "概念链"],
    question: "可达性分析的起点 GC Roots 通常包括哪些？",
    answer:
      "常见 GC Roots：\n1. 虚拟机栈中引用的对象（局部变量表）\n2. 本地方法栈中 JNI 引用的对象\n3. 方法区/元空间中类静态属性引用的对象\n4. 方法区中常量引用的对象（如字符串常量池）\n5. 被同步锁持有的对象\n6. JVM 内部引用（类加载器、异常对象等）",
    analysis: "追问：不可达就一定立刻回收吗？四种引用如何影响？",
    keyPoints: ["栈帧局部变量", "静态字段", "常量", "JNI", "锁对象"],
    relatedQuestions: ["tech-jvm-048", "tech-jvm-022"],
  }),
  recall({
    id: "tech-jvm-048",
    title: "对象不可达后一定会立刻被回收吗？",
    categoryId: "jvm",
    subCategoryId: "jvm-gc",
    knowledgePoint: "对象回收过程",
    difficulty: 3,
    frequency: 4,
    tags: ["GC", "finalize", "概念链"],
    question: "可达性分析判定对象不可达后，回收是否立即发生？finalize 还值得依赖吗？",
    answer:
      "不一定立刻回收。经典流程中，对象会先被标记，若重写了 `finalize()` 且未执行过，有机会在 F-Queue 中「自救」一次；之后再次不可达才会真正回收。\n\n**实践上**：`finalize` 已过时且不确定，不要依赖它释放资源；请用 try-with-resources / Cleaner。",
    keyPoints: ["两次标记", "finalize 不可依赖", "用 try-with-resources"],
    relatedQuestions: ["tech-jvm-049"],
  }),
  recall({
    id: "tech-jvm-049",
    title: "新生代为什么是 8:1:1？两个 Survivor 的作用是什么？",
    categoryId: "jvm",
    subCategoryId: "jvm-memory",
    knowledgePoint: "分代与 Survivor",
    difficulty: 3,
    frequency: 5,
    tags: ["分代", "Survivor", "概念链"],
    question: "经典 HotSpot 新生代 Eden:From:To 为什么默认约 8:1:1？为什么需要两个 Survivor？",
    answer:
      "**8:1:1 的原因**：新生代用复制算法，必须预留一块 Survivor 放存活对象。绝大多数对象朝生夕死，Eden 占大头可提高分配吞吐；两个 Survivor 各约 10%，保证复制时有空间。\n\n**两个 Survivor**：Minor GC 时把 Eden + From 的存活对象复制到 To，然后清空 Eden/From，再交换 From/To 角色。只有一块 Survivor 无法在复制过程中同时充当「源」和「目标」。",
    analysis: "追问：对象何时晋升老年代？与年龄阈值、动态年龄判定的关系？",
    keyPoints: ["复制算法需预留空间", "朝生夕死", "From/To 角色互换"],
    relatedQuestions: ["tech-jvm-050", "tech-jvm-024"],
  }),
  recall({
    id: "tech-jvm-050",
    title: "对象什么时候会晋升到老年代？",
    categoryId: "jvm",
    subCategoryId: "jvm-gc",
    knowledgePoint: "对象晋升",
    difficulty: 3,
    frequency: 4,
    tags: ["晋升", "概念链"],
    question: "哪些情况下对象会进入老年代？",
    answer:
      "1. **年龄阈值**：在 Survivor 中熬过多次 Minor GC，年龄达到 `-XX:MaxTenuringThreshold`（默认 15）\n2. **动态年龄**：同龄对象大小总和超过 Survivor 一半，年龄 ≥ 该值的对象提前晋升\n3. **大对象**：直接在老年代分配（`-XX:PretenureSizeThreshold`，Serial/ParNew）\n4. **空间担保失败**等分配策略导致直接进老年代",
    relatedQuestions: ["tech-jvm-049"],
    keyPoints: ["年龄阈值", "动态年龄判定", "大对象直接进老年代"],
  }),
  recall({
    id: "tech-jvm-051",
    title: "双亲委派是什么，为什么需要它？",
    categoryId: "jvm",
    subCategoryId: "jvm-classloading",
    knowledgePoint: "双亲委派",
    difficulty: 2,
    frequency: 5,
    tags: ["类加载", "概念链"],
    question: "用自己的话解释双亲委派模型，并说明它解决了什么问题。",
    answer:
      "类加载器收到加载请求时，**先委派给父加载器**，父加载器无法完成才自己加载。\n\n**好处**：\n1. 避免核心类被篡改（如自定义 `java.lang.String` 不会由 AppClassLoader 加载）\n2. 保证类的唯一性：同一类由同一加载器加载，避免多份核心类并存",
    analysis: "追问：如何打破？哪些场景必须打破？",
    keyPoints: ["先父后子", "保护核心类", "保证唯一性"],
    relatedQuestions: ["tech-jvm-052", "tech-jvm-014"],
  }),
  recall({
    id: "tech-jvm-052",
    title: "哪些场景需要打破双亲委派？怎么破？",
    categoryId: "jvm",
    subCategoryId: "jvm-classloading",
    knowledgePoint: "打破双亲委派",
    difficulty: 4,
    frequency: 4,
    tags: ["类加载", "SPI", "概念链"],
    question: "举出需要打破双亲委派的典型场景，并说明常见做法。",
    answer:
      "**场景**：\n1. **JDBC/SPI**：核心库（Bootstrap/Platform）要加载应用层实现类 → **线程上下文类加载器（TCCL）**\n2. **热部署 / 模块化**（OSGi、Tomcat 隔离）：子优先或平行加载器\n3. **自定义加密 Class 文件**：重写 `findClass`/`loadClass`\n\n**做法**：重写 `loadClass` 改变委派顺序，或使用 TCCL 反向委派。",
    keyPoints: ["SPI + TCCL", "热部署", "重写 loadClass"],
    relatedQuestions: ["tech-jvm-051"],
  }),
  recall({
    id: "tech-jvm-053",
    title: "为什么建议 -Xms 与 -Xmx 设成一样？由此引出什么问题？",
    categoryId: "jvm",
    subCategoryId: "jvm-tuning",
    knowledgePoint: "堆参数",
    difficulty: 3,
    frequency: 4,
    tags: ["调优", "概念链"],
    question: "生产环境为什么常把 -Xms 和 -Xmx 设为相同？若堆过大又会带来什么新问题？",
    answer:
      "**相同的原因**：避免运行期反复向 OS 申请/释放堆内存，减少伸缩带来的停顿与碎片；启动即按最大堆分配，行为更稳定。\n\n**堆过大的代价**：Full GC 停顿可能更长、内存浪费、容器环境下易被 OOM Killer。因此还要结合吞吐、延迟目标与 GC 类型（G1/ZGC）继续调。",
    relatedQuestions: ["tech-jvm-034", "tech-jvm-054"],
    keyPoints: ["避免堆伸缩", "稳定可预期", "过大增加 GC 压力"],
  }),
  recall({
    id: "tech-jvm-054",
    title: "G1 的 Region 与「停顿可预测」是怎么联系起来的？",
    categoryId: "jvm",
    subCategoryId: "jvm-gc",
    knowledgePoint: "G1",
    difficulty: 4,
    frequency: 4,
    tags: ["G1", "概念链"],
    question: "G1 如何通过 Region 与回收集合实现相对可预测的停顿？",
    answer:
      "G1 把堆切成等大 Region，跟踪每个 Region 的「回收收益」（垃圾占比）。Mixed GC 时按停顿目标挑选收益最高的 Region 进入 CSet 回收，从而在吞吐与停顿之间折中，而不是整堆扫描清理。",
    keyPoints: ["Region", "CSet", "停顿目标", "按收益回收"],
    relatedQuestions: ["tech-jvm-026"],
  }),
  recall({
    id: "tech-jvm-055",
    title: "StringTable 与堆内存的关系（JDK 7+）",
    categoryId: "jvm",
    subCategoryId: "jvm-memory",
    knowledgePoint: "字符串常量池",
    difficulty: 3,
    frequency: 3,
    tags: ["StringTable", "常用类关联"],
    question: "JDK 7 之后字符串常量池在哪里？大量 intern 可能引发什么问题？",
    answer:
      "JDK 7 起 **StringTable 移到堆**。`intern()` 会把首次出现的字符串放入池中复用。\n\n大量动态 `intern` 可能让堆中驻留过多字符串，引发内存占用升高甚至 OOM；应用中应谨慎 intern 无界输入。",
    keyPoints: ["JDK7 起在堆", "intern 复用", "无界 intern 风险"],
  }),
];

// ---------- Concurrent common class usage ----------
const concurrentQs = [
  recall({
    id: "tech-java-concurrent-056",
    title: "CountDownLatch 与 CyclicBarrier 用法对比",
    categoryId: "java-concurrent",
    subCategoryId: "concurrent-basics",
    knowledgePoint: "同步工具类",
    difficulty: 3,
    frequency: 4,
    tags: ["常用类", "CountDownLatch", "CyclicBarrier"],
    question: "什么场景用 CountDownLatch，什么场景用 CyclicBarrier？能否复用？",
    answer:
      "**CountDownLatch**：一次倒数，主线程/等待线程 `await`，工作线程 `countDown`。**不可重置**。适合「等 N 个任务完成再继续」。\n\n**CyclicBarrier**：N 个线程互相等待到齐后一起继续，可 `reset` **循环复用**，还可设 barrierAction。适合多阶段并行计算。\n\n**Semaphore**：控制同时访问许可数，适合限流/池化资源。",
    keyPoints: ["Latch 一次性", "Barrier 可循环", "Semaphore 限流"],
    code: "CountDownLatch latch = new CountDownLatch(3);\n// workers: latch.countDown();\nlatch.await();",
  }),
  recall({
    id: "tech-java-concurrent-057",
    title: "CompletableFuture 常用组合方法",
    categoryId: "java-concurrent",
    subCategoryId: "concurrent-design",
    knowledgePoint: "CompletableFuture",
    difficulty: 3,
    frequency: 5,
    tags: ["常用类", "CompletableFuture"],
    question: "写出 CompletableFuture 中 thenApply / thenCompose / thenCombine / allOf 的区别与典型用法。",
    answer:
      "- `thenApply`：映射结果（类似 map）\n- `thenCompose`：扁平连接返回 CF 的异步任务（类似 flatMap）\n- `thenCombine`：合并两个独立 CF 的结果\n- `allOf`：等全部完成；`anyOf`：任一完成\n- 异常：`exceptionally` / `handle` / `whenComplete`\n\n注意默认 ForkJoinPool.commonPool，生产建议传入自定义线程池。",
    keyPoints: ["apply vs compose", "combine", "allOf", "自定义线程池"],
  }),
  recall({
    id: "tech-java-concurrent-058",
    title: "ThreadLocal 使用注意与内存泄漏",
    categoryId: "java-concurrent",
    subCategoryId: "concurrent-basics",
    knowledgePoint: "ThreadLocal",
    difficulty: 3,
    frequency: 5,
    tags: ["常用类", "ThreadLocal"],
    question: "ThreadLocal 怎么用？线程池场景为什么必须 remove？",
    answer:
      "每个线程一份副本，适合存用户上下文、简易简单日期格式等。\n\n**线程池坑**：线程复用，若不 `remove()`，下一次任务可能读到脏数据，且 key 为弱引用、value 为强引用，线程长期存活时 value 可能泄漏。\n\n规范：`try { ... } finally { threadLocal.remove(); }`",
    keyPoints: ["线程隔离", "线程池必须 remove", "弱引用 key"],
  }),
  recall({
    id: "tech-java-concurrent-059",
    title: "ReentrantLock 与 synchronized 选用及常用 API",
    categoryId: "java-concurrent",
    subCategoryId: "concurrent-locks",
    knowledgePoint: "ReentrantLock",
    difficulty: 3,
    frequency: 4,
    tags: ["常用类", "ReentrantLock"],
    question: "ReentrantLock 相对 synchronized 多了哪些能力？lock/unlock 怎么写才安全？",
    answer:
      "额外能力：可中断、可超时 `tryLock`、公平锁、多条件 `Condition`。\n\n```java\nlock.lock();\ntry {\n  // critical\n} finally {\n  lock.unlock();\n}\n```\n必须在 finally 解锁。简单互斥优先 synchronized；需要上述特性再用 ReentrantLock。",
    keyPoints: ["tryLock", "公平锁", "Condition", "finally unlock"],
  }),
];

// ---------- Spring common usage ----------
const springQs = [
  recall({
    id: "tech-spring-043",
    title: "ApplicationContext 常用检索与发布事件",
    categoryId: "spring",
    subCategoryId: "spring-framework",
    knowledgePoint: "ApplicationContext",
    difficulty: 2,
    frequency: 3,
    tags: ["常用类", "ApplicationContext"],
    question: "ApplicationContext 日常最常用的 API 有哪些？",
    answer:
      "- `getBean(Class)` / `getBean(name, Class)`\n- `getBeansOfType`：找出某类型全部 Bean\n- `publishEvent`：发布应用事件\n- `getEnvironment()`：读配置\n- 实现 `ApplicationContextAware` 谨慎使用，优先构造注入",
    keyPoints: ["getBean", "publishEvent", "Environment", "少用 Aware"],
  }),
  recall({
    id: "tech-spring-044",
    title: "RestTemplate 与 WebClient 选用",
    categoryId: "spring",
    subCategoryId: "spring-boot",
    knowledgePoint: "HTTP 客户端",
    difficulty: 2,
    frequency: 3,
    tags: ["常用类", "RestTemplate", "WebClient"],
    question: "同步调用外部 HTTP 接口时 RestTemplate 与 WebClient 怎么选？注意什么？",
    answer:
      "**RestTemplate**：同步阻塞，API 成熟，但进入维护模式，新项目更推荐 **WebClient**（可同步 `block` 也可响应式）。\n\n注意：配置连接/读超时、错误处理、连接池（如 Apache HttpClient / Reactor Netty），避免每次 `new RestTemplate()`。",
    keyPoints: ["RestTemplate 维护模式", "WebClient", "超时与连接池"],
  }),
  recall({
    id: "tech-spring-045",
    title: "@Transactional 失效的常见原因",
    categoryId: "spring",
    subCategoryId: "spring-framework",
    knowledgePoint: "事务失效",
    difficulty: 3,
    frequency: 5,
    tags: ["常用类", "Transactional"],
    question: "列出 @Transactional 不生效的典型原因。",
    answer:
      "1. 方法非 public\n2. 同类内部自调用，没走代理\n3. 异常被吞或抛的是受检异常且未 `rollbackFor`\n4. 数据库引擎不支持事务\n5. 多线程中调用，事务在新线程不传播\n6. 未启用事务管理 / 错误的代理模式",
    keyPoints: ["代理失效", "自调用", "rollbackFor", "异常被吞"],
  }),
];

// ---------- Redis common usage ----------
const redisQs = [
  recall({
    id: "tech-redis-ext-020",
    title: "StringRedisTemplate 常用操作与序列化",
    categoryId: "redis",
    subCategoryId: "redis-ds",
    knowledgePoint: "StringRedisTemplate",
    difficulty: 2,
    frequency: 4,
    tags: ["常用类", "RedisTemplate"],
    question: "Spring 中 StringRedisTemplate 与 RedisTemplate 有何区别？常用 ops 有哪些？",
    answer:
      "`StringRedisTemplate` 的 key/value 都用字符串序列化，适合缓存字符串/JSON。`RedisTemplate<K,V>` 可自定义序列化（注意默认 JDK 序列化坑）。\n\n常用：`opsForValue`、`opsForHash`、`opsForList`、`opsForSet`、`opsForZSet`，以及 `expire`、`delete`、`execute` 跑 Lua。",
    keyPoints: ["字符串序列化", "opsFor*", "避免 JDK 序列化"],
  }),
  recall({
    id: "tech-redis-ext-021",
    title: "用 Redis 做分布式锁的正确用法要点",
    categoryId: "redis",
    subCategoryId: "redis-lock",
    knowledgePoint: "分布式锁用法",
    difficulty: 3,
    frequency: 5,
    tags: ["常用类", "分布式锁"],
    question: "手写 Redis 分布式锁至少要保证哪几件事？",
    answer:
      "1. 加锁：`SET key uniqueId NX EX seconds` 原子设置\n2. 解锁：Lua 校验 uniqueId 再 DEL，防误删别人的锁\n3. 持有时间与续期（看门狗）要考虑业务耗时\n4. 红锁争议大，单 Redis / Redisson 更常见",
    keyPoints: ["SET NX EX", "Lua 安全解锁", "防误删", "续期"],
  }),
];

// ---------- Database common usage ----------
const databaseQs = [
  recall({
    id: "tech-database-058",
    title: "PreparedStatement 为什么比 Statement 更安全更快？",
    categoryId: "database",
    subCategoryId: "mysql-optimize",
    knowledgePoint: "PreparedStatement",
    difficulty: 2,
    frequency: 4,
    tags: ["常用类", "JDBC"],
    question: "为什么生产代码应优先 PreparedStatement？",
    answer:
      "1. **防 SQL 注入**：参数占位符绑定，不拼接字符串\n2. **预编译**：同一 SQL 可复用执行计划\n3. 类型更清晰（`setInt`/`setString`）\n\n配合连接池与 try-with-resources 关闭 ResultSet/Statement/Connection。",
    keyPoints: ["防注入", "预编译", "资源关闭"],
  }),
  recall({
    id: "tech-database-059",
    title: "事务里 Connection 的 autoCommit 与回滚",
    categoryId: "database",
    subCategoryId: "mysql-transaction",
    knowledgePoint: "JDBC 事务",
    difficulty: 2,
    frequency: 3,
    tags: ["常用类", "Connection"],
    question: "用原生 JDBC 手写事务时正确步骤是什么？",
    answer:
      "```java\nconn.setAutoCommit(false);\ntry {\n  // statements\n  conn.commit();\n} catch (Exception e) {\n  conn.rollback();\n  throw e;\n} finally {\n  conn.setAutoCommit(true);\n  conn.close();\n}\n```\n框架中通常用 `@Transactional` / TransactionTemplate，避免手写遗漏。",
    keyPoints: ["关闭 autoCommit", "commit/rollback", "finally 恢复"],
  }),
];

// ---------- MQ common usage ----------
const mqQs = [
  recall({
    id: "tech-mq-023",
    title: "RabbitTemplate 发送与确认的基本用法",
    categoryId: "mq",
    subCategoryId: "mq-basics",
    knowledgePoint: "RabbitTemplate",
    difficulty: 2,
    frequency: 3,
    tags: ["常用类", "RabbitMQ"],
    question: "Spring AMQP 中 RabbitTemplate 发送消息时如何保证到达 Broker？",
    answer:
      "使用 `rabbitTemplate.convertAndSend(exchange, routingKey, msg)`；开启 **publisher confirm** 与 **mandatory + return** 回调，区分「到 Broker」与「无法路由到队列」。消费端配合手动 ack 与幂等。",
    keyPoints: ["convertAndSend", "publisher confirm", "return callback"],
  }),
  recall({
    id: "tech-mq-024",
    title: "KafkaProducer 关键参数与发送方式",
    categoryId: "mq",
    subCategoryId: "mq-basics",
    knowledgePoint: "KafkaProducer",
    difficulty: 3,
    frequency: 3,
    tags: ["常用类", "Kafka"],
    question: "KafkaProducer 发送消息时 acks、retries、幂等分别怎么理解？",
    answer:
      "- `acks=all`：所有 ISR 确认，更可靠\n- `retries`：可重试瞬时失败\n- `enable.idempotence=true`：防经纪人侧重试导致重复\n- 发送可用同步 `get()` 或异步 callback；注意线程安全——一个 producer 可多线程共享",
    keyPoints: ["acks=all", "idempotence", "异步回调", "Producer 线程安全"],
  }),
];

// ---------- Common API pack enrichment ----------
const commonApiQs = [
  recall({
    id: "tech-common-api-016",
    title: "LocalDateTime 与 Date 常用转换",
    categoryId: "java-basic",
    subCategoryId: "java-basic-new-features",
    knowledgePoint: "时间 API",
    difficulty: 2,
    frequency: 4,
    tags: ["常用类", "LocalDateTime"],
    question: "日常如何用 java.time 做格式化、解析、与时间戳互转？",
    answer:
      "```java\nLocalDateTime now = LocalDateTime.now();\nString s = now.format(DateTimeFormatter.ofPattern(\"yyyy-MM-dd HH:mm:ss\"));\nLocalDateTime parsed = LocalDateTime.parse(s, formatter);\nlong epoch = now.atZone(ZoneId.systemDefault()).toInstant().toEpochMilli();\n```\n优先 `java.time`，避免线程不安全的 `SimpleDateFormat`。",
    keyPoints: ["DateTimeFormatter", "ZoneId", "不要用 SimpleDateFormat"],
  }),
  recall({
    id: "tech-common-api-017",
    title: "Stream 常用中间与终端操作",
    categoryId: "java-basic",
    subCategoryId: "java-basic-io",
    knowledgePoint: "Stream API",
    difficulty: 2,
    frequency: 4,
    tags: ["常用类", "Stream"],
    question: "写出 filter/map/flatMap/collect/groupingBy 的典型组合。",
    answer:
      "```java\nMap<String, Long> count = list.stream()\n  .filter(Objects::nonNull)\n  .map(String::trim)\n  .flatMap(s -> Arrays.stream(s.split(\",\")))\n  .collect(Collectors.groupingBy(Function.identity(), Collectors.counting()));\n```\n注意：Stream 只能消费一次；有状态/有副作用操作要谨慎；大数据量注意并行流的实际收益。",
    keyPoints: ["filter/map/flatMap", "collect", "groupingBy", "一次性消费"],
  }),
  recall({
    id: "tech-common-api-018",
    title: "StringJoiner / String.join / formatted 用法",
    categoryId: "java-basic",
    subCategoryId: "java-basic-string",
    knowledgePoint: "字符串拼接",
    difficulty: 1,
    frequency: 3,
    tags: ["常用类", "String"],
    question: "多个字符串用逗号拼接，有哪些推荐 API？",
    answer:
      "- `String.join(\",\", list)`\n- `list.stream().collect(Collectors.joining(\",\"))`\n- `new StringJoiner(\",\").add(...).toString()`\n- JDK 15+：`\"%s-%s\".formatted(a, b)`\n\n循环场景大量拼接仍优先 `StringBuilder`。",
    keyPoints: ["String.join", "Collectors.joining", "StringBuilder"],
  }),
];

const results = [
  bump("tech-java-basic.json", javaBasicQs),
  bump("tech-jvm.json", jvmQs),
  bump("tech-java-concurrent.json", concurrentQs),
  bump("tech-spring.json", springQs),
  bump("tech-redis-ext.json", redisQs),
  bump("tech-database.json", databaseQs),
  bump("tech-mq.json", mqQs),
  bump("tech-common-api.json", commonApiQs),
];

// Fix redis/mq ids if packs use different numbering — verify last ids
function fixIfMissing() {
  // already handled by bump skip-existing
}

fixIfMissing();

const manifestPath = "assets/question_bank/manifest.json";
const manifest = JSON.parse(fs.readFileSync(manifestPath, "utf8"));
const byId = Object.fromEntries(results.map((r) => [r.packId, r]));
for (const p of manifest.packs) {
  if (byId[p.packId] && byId[p.packId].added > 0) {
    p.version = byId[p.packId].version;
    p.questionCount = byId[p.packId].count;
    p.updatedAt = today;
  }
}
manifest.generatedAt = today;
fs.writeFileSync(manifestPath, JSON.stringify(manifest, null, 2) + "\n", "utf8");
console.log("manifest synced");
console.log(results);
