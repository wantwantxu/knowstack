# -*- coding: utf-8 -*-
"""补齐完全空白大类：数据结构与算法(algorithm)、Docker与运维(devops)。"""
from qbank_lib import Pack

# ============================================================ 数据结构与算法
algo = Pack('tech-algorithm', '数据结构与算法', 'tech', '通用（LeetCode / 主流语言实现）')

# --- algo-structure ---
algo.q('algorithm','algo-structure','数组与链表','recall','数组与链表的区别及各自适用场景',
 '**数组**：内存中**连续**存储空间，支持 O(1) 随机访问；插入/删除需移动元素，O(n)；大小固定（动态数组如 Vector 有扩容成本）。\n\n**链表**：节点通过指针相连，**非连续**存储；随机访问需遍历，O(n)；头插/头删 O(1)；大小动态灵活；每个节点有额外指针开销。\n\n**适用场景**：\n- 频繁**随机访问**、元素数量稳定 → 数组。\n- 频繁**插入删除**（尤其头尾）、数量变化大 → 链表。\n- 数组缓存友好（局部性原理），实际性能常优于链表。',
 '基础必考。核心：连续 vs 非连续、随机访问 O(1) vs O(n)、插入删除效率。要补充"数组缓存更友好"体现深度。',
 ['数组连续/随机访问O(1)','链表非连续/插入删除O(1)','数组缓存友好','按访问与修改频率选择'], difficulty=2, frequency=4),

algo.q('algorithm','algo-structure','栈与队列','recall','栈和队列的特点及应用',
 '**栈（Stack）**：**后进先出（LIFO）**。操作：push（入栈）、pop（出栈）、peek（栈顶）。\n- 应用：函数调用栈、表达式求值/括号匹配、浏览器的前进后退、深度优先搜索（DFS）、撤销（Undo）。\n\n**队列（Queue）**：**先进先出（FIFO）**。操作：enqueue（入队）、dequeue（出队）。\n- 应用：任务调度、消息队列、广度优先搜索（BFS）、打印机任务、滑动窗口。\n\n**变体**：双端队列（Deque，两端都可进出）、优先队列（Priority Queue，按优先级出队，底层常用堆）。',
 '记住 LIFO/FIFO 及典型应用：栈配 DFS/括号匹配，队列配 BFS/调度。',
 ['栈LIFO-函数调用/括号匹配/DFS','队列FIFO-BFS/调度','双端队列/优先队列'], difficulty=2),

algo.q('algorithm','algo-structure','哈希表','recall','哈希表的原理、哈希冲突及解决方式',
 '**原理**：用哈希函数把 key 映射到数组下标，实现 O(1) 平均时间存取。\n\n**哈希冲突**（不同 key 映射到同一位置）的解决：\n1. **链地址法（拉链法）**：冲突位置挂链表（Java HashMap 用此，链表长度>8 转红黑树）。\n2. **开放定址法**：冲突时按探测序列找空位（线性探测、平方探测、双重哈希）。\n3. **再哈希法**：换另一个哈希函数。\n4. **建立公共溢出区**。\n\n**哈希函数**要求：确定性、计算快、分布均匀（减少冲突）。\n\n**HashMap 扩容**：负载因子（默认 0.75）× 容量超过阈值时扩容为 2 倍，rehash 重新分布。',
 '哈希表是高频基础。要答出拉链法与开放定址法，并能联系 Java HashMap（数组+链表+红黑树）。',
 ['哈希函数映射下标','拉链法/开放定址法','负载因子与扩容','Java HashMap数组+链表+红黑树'], difficulty=3, frequency=4),

algo.q('algorithm','algo-structure','二叉树与遍历','recall','二叉树的前中后序遍历及层序遍历',
 '**遍历方式**（根/左/右的访问顺序）：\n- **前序（Preorder）**：根 → 左 → 右。用于复制树、表达式前缀。\n- **中序（Inorder）**：左 → 根 → 右。**二叉搜索树中序序列是有序的**。\n- **后序（Postorder）**：左 → 右 → 根。用于删除树、表达式后缀。\n- **层序（Level Order）**：按层从上到下、每层从左到右，用**队列（BFS）**实现。\n\n**实现**：递归最简洁；非递归用栈模拟（前中后序），层序用队列。\n\n**二叉搜索树（BST）**：左子树 < 根 < 右子树，中序遍历结果递增，查找/插入/删除平均 O(log n)。',
 '遍历顺序必背。关键考点：BST 中序遍历有序；层序用队列。',
 ['前序根左右','中序左根右(BST有序)','后序左右根','层序用队列BFS'], difficulty=3),

algo.q('algorithm','algo-structure','堆','recall','堆（Heap）是什么？如何用堆找 TopK 问题',
 '**堆**：一种特殊的**完全二叉树**，满足：\n- **大顶堆**：父节点 >= 子节点，堆顶是最大值。\n- **小顶堆**：父节点 <= 子节点，堆顶是最小值。\n- 通常用**数组**存储（下标 i 的左右孩子为 2i+1、2i+2）。\n\n**操作**：插入/删除堆顶 O(log n)（上浮/下沉调整），建堆 O(n)。\n\n**TopK 应用**：\n- 找**最大的 K 个数**：维护一个大小为 K 的**小顶堆**，遍历元素，比堆顶大就替换堆顶并下沉。最终堆内即 TopK。复杂度 O(n log K)，空间 O(K)。\n- 找最小的 K 个数：用**大顶堆**。\n\n**其他应用**：堆排序、优先队列（Java PriorityQueue）、定时器。',
 'TopK 是算法面试高频。核心：找最大K用小顶堆（堆顶是最小的，方便淘汰），复杂度 O(n log K)。',
 ['完全二叉树/数组存储','大顶堆小顶堆','TopK用大小相反的堆','O(n logK)'], difficulty=4, frequency=4),

algo.q('algorithm','algo-structure','图与DFS/BFS','recall','图的存储方式以及 DFS、BFS 的区别',
 '**存储方式**：\n- **邻接矩阵**：二维数组，O(n²) 空间，判断两顶点是否相邻 O(1)，适合稠密图。\n- **邻接表**：每个顶点挂相邻顶点链表，O(n+e) 空间，适合稀疏图。\n\n**DFS（深度优先搜索）**：\n- 一条路走到底，走不通就回溯。用**栈**（递归）实现。\n- 适合：路径搜索、连通性、拓扑排序、找所有解。\n\n**BFS（广度优先搜索）**：\n- 一层一层扩展。用**队列**实现。\n- 适合：**最短路径**（无权图）、层序遍历、最少步数问题。\n\n**区别**：DFS 内存占用少但不保证最短路径；BFS 能保证无权图最短路径，但队列可能占用较多内存。',
 '核心：DFS用栈、BFS用队列；无权图最短路用BFS。要能说出邻接矩阵/邻接表的取舍。',
 ['邻接矩阵/邻接表','DFS栈-回溯','BFS队列-最短路','稠密用矩阵稀疏用表'], difficulty=3),

algo.q('algorithm','algo-structure','红黑树','recall','红黑树的特性以及与 AVL 树的区别',
 '**红黑树**：自平衡的**二叉搜索树**，每个节点有颜色（红/黑），满足：\n1. 根节点是黑色；\n2. 叶节点（NIL）是黑色；\n3. 红色节点的子节点必须是黑色（无连续红节点）；\n4. 从任一节点到其叶子的所有路径包含**相同数量**的黑节点。\n\n通过这些约束保证最长路径不超过最短路径的 2 倍，树高约 O(log n)，查找/插入/删除 O(log n)。\n\n**与 AVL 树区别**：\n- **AVL**：严格平衡（左右子树高度差<=1），查找更快，但插入删除旋转次数多。\n- **红黑树**：**近似平衡**，旋转次数少（插入最多 2 次、删除最多 3 次），适合**频繁增删**的场景。\n\n**应用**：Java HashMap（链表转红黑树）、TreeMap、C++ std::map、Linux 进程调度。',
 '红黑树五特性要能说出核心（根黑、叶黑、红不连红、黑高一致）。对比 AVL：严格 vs 近似平衡。',
 ['五特性/黑高一致','近似平衡O(logn)','AVL严格平衡查找快','红黑树增删旋转少适合频繁修改'], difficulty=4, frequency=3),

algo.q('algorithm','algo-structure','B+树','recall','B+ 树的特点以及为什么数据库索引用 B+ 树而不是 B 树/红黑树',
 '**B+ 树特点**：\n- 多路平衡搜索树，**所有数据都存在叶子节点**，非叶节点只存索引键。\n- **叶子节点之间通过双向链表相连**，支持高效范围查询。\n- 树高低（矮胖），通常 3-4 层就能存千万级数据。\n\n**为什么数据库索引用 B+ 树**：\n1. **磁盘 IO 少**：非叶节点不存数据，一个节点能存更多键，扇出大、树高更低，减少磁盘访问次数。\n2. **范围查询高效**：叶子节点链表相连，范围查询只需定位起点后顺序遍历，B 树要做中序遍历。\n3. **查询稳定**：所有查询都走到叶子节点，路径长度相同，性能稳定。\n\n**不用红黑树**：红黑树是二叉树，树高大，磁盘 IO 次数多（数据库瓶颈在磁盘 IO）。\n\n**应用**：MySQL InnoDB 索引、文件系统（NTFS、ext4）。',
 '数据库为何用B+树是必考。三个要点：树高低IO少、叶子链表范围查询快、查询稳定。对比B树（数据可在非叶）、红黑树（树高大）。',
 ['数据只在叶子','叶子双向链表范围查询','树高低磁盘IO少','对比B树/红黑树'], difficulty=4, frequency=5),

# --- algo-search-sort ---
algo.q('algorithm','algo-search-sort','二分查找','recall','二分查找的原理、前提条件及边界处理',
 '**原理**：在**有序**数组中，每次取中点与 target 比较，相等则返回；target 更小则查左半区，更大则查右半区，直到找到或区间为空。每次排除一半，时间复杂度 O(log n)。\n\n**前提**：数组必须**有序**（升序或降序）。\n\n**边界处理**（关键，避免死循环/越界）：\n```\nleft=0, right=n-1\nwhile (left <= right) {\n  mid = left + (right-left)/2   // 防止溢出\n  if (a[mid]==target) return mid\n  else if (a[mid]<target) left=mid+1\n  else right=mid-1\n}\nreturn -1\n```\n\n**注意**：`mid = left + (right-left)/2` 避免 `left+right` 整数溢出；循环条件 `<=` 与 `right=mid-1`/`left=mid+1` 配合。区分查找target、左边界、右边界三种变体。',
 '二分查找代码要能手写。重点：有序前提、mid防溢出、循环边界条件。',
 ['有序前提','每次排除一半O(logn)','mid防溢出','边界条件left<=right'], difficulty=3, frequency=5),

algo.q('algorithm','algo-search-sort','排序算法复杂度','recall','常见排序算法的时间复杂度、空间复杂度及稳定性',
 '**常见排序对比**：\n\n| 排序 | 平均 | 最好 | 最坏 | 空间 | 稳定性 |\n|---|---|---|---|---|---|\n| 冒泡 | O(n²) | O(n) | O(n²) | O(1) | 稳定 |\n| 选择 | O(n²) | O(n²) | O(n²) | O(1) | 不稳定 |\n| 插入 | O(n²) | O(n) | O(n²) | O(1) | 稳定 |\n| 归并 | O(nlogn) | O(nlogn) | O(nlogn) | O(n) | 稳定 |\n| 快排 | O(nlogn) | O(nlogn) | O(n²) | O(logn) | 不稳定 |\n| 堆排 | O(nlogn) | O(nlogn) | O(nlogn) | O(1) | 不稳定 |\n\n**稳定性**：相等元素排序后相对顺序不变。稳定的有：冒泡、插入、归并、基数排序。\n\n**快排最坏情况**：数组已有序/逆序且选第一个/最后一个作 pivot，退化为 O(n²)；随机化 pivot 或三数取中可优化。\n\n**实际选择**：一般快排（综合最好）；要求稳定用归并；数据量大且内存受限用堆排；近乎有序用插入。',
 '排序复杂度表要背熟。重点：快排最坏O(n²)及优化、归并稳定但耗空间、堆排原地。',
 ['快排/归并/堆排都是O(nlogn)','快排最坏O(n²)+随机pivot','归并稳定耗空间','稳定排序有哪些'], difficulty=3, frequency=5),

algo.q('algorithm','algo-search-sort','快速排序','recall','快速排序的思想及优化',
 '**思想**：分治法。选一个 pivot（基准），把数组分成"< pivot"和">= pivot"两部分，递归排序子数组。\n\n**核心步骤**：partition（分区）——把小于 pivot 的放左边，大于的放右边，pivot 归位。\n\n**复杂度**：平均 O(n log n)，最坏 O(n²)（已排序数组选边缘 pivot），空间 O(log n)（递归栈）。\n\n**优化**：\n1. **随机化 pivot** 或**三数取中**：避免最坏情况。\n2. **三路划分**：处理大量重复元素（<、=、> 三部分），避免重复元素导致退化。\n3. **小区间用插入排序**：小于阈值时切换，减少递归开销。\n4. **尾递归优化**：减少栈深度。\n\n**特点**：不稳定排序；原地排序；缓存友好（顺序访问），实际性能常优于归并。',
 '快排高频。要答出分治+partition、最坏O(n²)原因、随机化/三路划分等优化。',
 ['分治+pivot分区','平均O(nlogn)最坏O(n²)','随机化/三数取中','三路划分处理重复'], difficulty=4),

algo.q('algorithm','algo-search-sort','双指针','recall','双指针技巧的常见应用场景',
 '**双指针**是用两个索引协同遍历，把 O(n²) 优化到 O(n) 的常用技巧。\n\n**两种类型**：\n1. **左右指针（对撞指针）**：从两端向中间移动。\n   - 应用：两数之和（有序数组）、反转数组、验证回文串、盛水容器。\n2. **快慢指针**：同向移动，速度不同。\n   - 应用：链表中点（快走2步慢走1步）、判断链表有环（追及问题）、删除链表倒数第K节点、数组原地去重。\n\n**滑动窗口**：双指针的延伸——维护一个窗口 [left, right]，right 扩大、left 收缩，满足条件的子串/子数组问题。\n- 应用：无重复字符最长子串、最小覆盖子串、长度最小的子数组。\n\n**核心思想**：利用有序性或单调性，避免重复扫描。',
 '双指针是 LeetCode 高频套路。要能区分对撞指针和快慢指针，并说出滑动窗口是延伸。',
 ['对撞指针-两数之和/回文','快慢指针-链表中点/判环','滑动窗口-子串问题','O(n²)优化到O(n)'], difficulty=3, frequency=4),

algo.q('algorithm','algo-search-sort','滑动窗口','single','下列哪个问题最适合用滑动窗口解决',
 [('A','判断一个链表是否有环'),('B','求有序数组的两数之和'),
  ('C','求字符串中最长无重复字符的子串'),('D','对无序数组进行排序')], 'C',
 '- C 对：最长无重复子串是滑动窗口经典题——右指针扩展窗口，遇到重复时左指针收缩，O(n) 解决。\n- A 错：链表判环用快慢指针。\n- B 错：有序数组两数之和用对撞指针（左右指针）。\n- D 错：排序用排序算法，不是双指针/滑动窗口。\n\n**滑动窗口适用**：求满足某条件的**连续子串/子数组**（最长、最短、计数），且窗口性质可随左右指针单调变化。',
 ['滑动窗口-连续子串问题','快慢指针-链表判环','对撞指针-两数之和'], difficulty=3),

# --- algo-dp ---
algo.q('algorithm','algo-dp','动态规划','recall','动态规划的核心思想及适用条件',
 '**核心思想**：把复杂问题分解为**重叠子问题**，通过**记忆化存储**子问题的解（避免重复计算），自底向上或自顶向下求解。\n\n**两个基本要素**：\n1. **最优子结构**：问题的最优解包含子问题的最优解。\n2. **重叠子问题**：子问题被反复计算（这是 DP 优于暴力的关键）。\n\n**解题步骤**：\n1. 定义 **dp 状态**（dp[i] 或 dp[i][j] 的含义）——最关键。\n2. 推导**状态转移方程**。\n3. 确定**初始化**（base case）。\n4. 确定**遍历顺序**。\n\n**经典题**：斐波那契数列、爬楼梯、背包问题、最长递增子序列（LIS）、最长公共子序列（LCS）、编辑距离、矩阵路径。\n\n**空间优化**：很多 dp 只需前一行/前几个状态，可用**滚动数组**把 O(n²) 降为 O(n)。',
 'DP 是算法面试难点。核心：重叠子问题+最优子结构；四步骤中"定义dp状态"最关键。要能结合具体题讲。',
 ['重叠子问题+最优子结构','定义dp状态最关键','状态转移方程','滚动数组优化空间'], difficulty=4, frequency=5),

algo.q('algorithm','algo-dp','背包问题','recall','0/1 背包与完全背包的区别及状态转移',
 '**0/1 背包**：每件物品**只能选一次**（选或不选）。\n- 状态：`dp[i][j]` = 前 i 件物品、容量 j 时的最大价值。\n- 转移：`dp[i][j] = max(dp[i-1][j], dp[i-1][j-w[i]] + v[i])`（不选 / 选）。\n- 一维优化（容量**倒序**遍历）：`dp[j] = max(dp[j], dp[j-w[i]]+v[i])`。倒序是为了保证每件物品只用一次。\n\n**完全背包**：每件物品**可选无限次**。\n- 转移类似，但一维优化时容量**正序**遍历：`dp[j] = max(dp[j], dp[j-w[i]]+v[i])`。正序使得同一物品可被重复选入。\n\n**核心区别**：\n- 0/1 背包容量**倒序**（防重复选）。\n- 完全背包容量**正序**（允许重复选）。\n\n**应用**：0/1（物品有限的取舍）、完全（ coin change 兑换零钱）、多重（每种有限个）。',
 '背包问题是DP必考。核心区别：0/1倒序遍历、完全正序遍历，原因要讲清（是否允许重复选）。',
 ['0/1每件选一次容量倒序','完全背包无限次容量正序','倒序防重复选','一维空间优化'], difficulty=4),

algo.q('algorithm','algo-dp','回溯与贪心','recall','回溯算法与贪心算法的区别与适用场景',
 '**回溯算法**：\n- 本质是不停地**选择 + 撤销选择**，穷举所有可能，遇到不满足条件就回退。常配合递归。\n- 适合：**求所有解/组合/排列**（全排列、N 皇后、子集、组合总和、数独）。\n- 复杂度通常较高（指数级），可用剪枝优化。\n- 模板：`路径 + 选择列表 + 结束条件`，递归前做选择、递归后撤销选择。\n\n**贪心算法**：\n- 每一步都做**当前最优（局部最优）**选择，希望通过局部最优达到全局最优。\n- 适合：具有**贪心选择性质**的问题（活动选择、找零钱、区间调度、霍夫曼编码、Dijkstra）。\n- 优点：高效（通常 O(n log n)）；缺点：不是所有问题都适用，需证明正确性。\n\n**区别**：回溯穷举所有可能（求全部解），贪心只走一条路（求一个最优解，且不回溯）。\n\n**与 DP 区别**：DP 记录子问题结果避免重复；回溯不记录，穷举+剪枝。',
 '三类算法对比常考。回溯=穷举所有解+撤销，贪心=局部最优不回头，DP=记忆化重叠子问题。',
 ['回溯穷举+撤销求所有解','贪心局部最优不回溯','贪心需满足贪心选择性质','回溯用剪枝优化'], difficulty=4),

algo.q('algorithm','algo-dp','动态规划判断','single','下列问题最适合用贪心算法求解的是',
 [('A','求数组的最长递增子序列长度'),
  ('B','求所有和为 target 的组合（每个数可重复用）'),
  ('C','区间调度中选出最多不重叠的区间'),
  ('D','求两个字符串的最长公共子序列')], 'C',
 '- C 对：区间调度（按结束时间排序，每次选结束最早的不重叠区间）满足贪心选择性质，局部最优可得全局最优。\n- A、D 错：LIS、LCS 需要 DP（涉及重叠子问题的整体最优）。\n- B 错：求所有组合用回溯/DFS 穷举。\n\n**判断贪心**：若"当前局部最优选择"不会影响后续、能导向全局最优，则可用贪心；否则需 DP 或回溯。',
 ['区间调度用贪心','LIS/LCS用DP','求所有组合用回溯'], difficulty=3),

# --- algo-leetcode ---
algo.q('algorithm','algo-leetcode','两数之和','recall','两数之和（Two Sum）的多种解法及复杂度',
 '**问题**：在数组中找两个数使和为 target，返回下标。\n\n**解法1：暴力枚举**——双重循环，O(n²) 时间，O(1) 空间。\n\n**解法2：哈希表（最优）**——一遍遍历，用 Map 记录"值→下标"：\n```\nfor (i, num) in nums:\n  complement = target - num\n  if complement in map: return [map[complement], i]\n  map[num] = i\n```\nO(n) 时间，O(n) 空间。\n\n**解法3：排序 + 双指针**——先排序（需保留原下标），左右指针向中间移动。O(n log n) 时间。\n\n**变体**：\n- 有序数组两数之和 → 对撞指针 O(n)。\n- 三数之和 / 四数之和 → 排序 + 双指针 + 固定数位。\n\n**关键点**：用哈希表把"查找补数"从 O(n) 降到 O(1)，是典型的空间换时间。',
 'Two Sum 是 LeetCode 第一题。核心：哈希表一遍遍历，O(n)时间换O(n)空间；要能写出变体思路。',
 ['哈希表一遍遍历O(n)','空间换时间','有序用双指针','三数之和排序+双指针'], difficulty=2, frequency=5),

algo.q('algorithm','algo-leetcode','链表高频题','recall','链表常见高频题型及解法',
 '**链表核心技巧**：**虚拟头节点**（dummy）+ **双指针**。\n\n**高频题**：\n1. **反转链表**：迭代（pre/cur/next 三指针）或递归，O(n) 时间 O(1) 空间。\n2. **判断有环**：快慢指针（Floyd 判圈），快走2步慢走1步，相遇则有环；相遇点入环找入口。\n3. **链表中点**：快慢指针，快到末尾时慢在中点。\n4. **倒数第 K 个节点**：快慢指针，快先走 K 步，再一起走。\n5. **合并有序链表**：虚拟头 + 双指针比较。\n6. **删除节点**：虚拟头节点统一处理头节点删除。\n7. **回文链表**：找中点 + 反转后半段 + 比较。\n\n**关键点**：链表题优先考虑双指针和虚拟头节点，注意空指针和边界。',
 '链表题套路：双指针 + 虚拟头。反转、判环、中点、倒数K是必考，要能手写。',
 ['虚拟头节点','反转链表三指针','快慢指针判环/中点/倒数K','合并有序链表'], difficulty=3, frequency=4),

algo.q('algorithm','algo-leetcode','LRU缓存','recall','如何设计实现一个 LRU 缓存',
 '**LRU（Least Recently Used）**：最近最少使用的元素优先淘汰。\n\n**数据结构**：\n- **哈希表**：O(1) 定位节点。\n- **双向链表**：维护访问顺序，头部是最近使用，尾部是最久未用。双向链表支持 O(1) 删除任意节点。\n\n**操作**：\n- **get(key)**：存在则把节点**移到链表头部**（更新为最近使用），返回值；不存在返回 -1。\n- **put(key,value)**：存在则更新值并移到头部；不存在则新建节点放头部，若超容量则**删除链表尾部节点**（并从哈希表移除）。\n\n**复杂度**：get/put 均 O(1)。\n\n**简化实现**：Java 可用 `LinkedHashMap`（accessOrder=true，重写 removeEldestEntry）。\n\n**要点**：哈希表 + 双向链表是标准答案；命中要移到头部，满时淘汰尾部。',
 'LRU 是大厂高频设计题。核心：哈希表+双向链表，get移到头、put满时删尾，均O(1)。',
 ['哈希表+双向链表','get移到头部','满时淘汰尾部','O(1)的get/put'], difficulty=4, frequency=5),

# ============================================================ Docker 与运维
ops = Pack('tech-devops', 'Docker 与运维', 'tech', 'Docker 24 / Kubernetes 1.28 主流版本')

# --- ops-linux ---
ops.q('devops','ops-linux','Linux常用命令','recall','排查线上问题时常用的 Linux 命令',
 '**CPU/内存**：`top`/`htop`（进程资源）、`free -h`（内存）、`vmstat`、`mpstat`。\n\n**磁盘**：`df -h`（磁盘空间）、`du -sh`（目录大小）、`iostat`（磁盘 IO）。\n\n**网络**：`netstat -tlnp` / `ss -tlnp`（端口监听）、`ping`、`traceroute`、`curl`、`tcpdump`（抓包）、`wget`。\n\n**进程**：`ps -ef`、`jps`（Java 进程）、`kill -9`、`pstree`。\n\n**日志**：`tail -f`（实时跟踪）、`grep`、`awk`、`sed`、`less`、`head`。\n\n**系统负载**：`uptime`（load average）、`w`（登录用户）。\n\n**典型排查**：CPU 飙高 → `top` 找高 CPU 进程 → `top -H -p <pid>` 找线程 → `jstack` 看线程栈。',
 '运维排查命令是加分项。要能按 CPU/内存/磁盘/网络/日志分类说出，并给出"CPU飙高排查链路"。',
 ['top/free/df查资源','ss/netstat查端口','tail -f/grep查日志','CPU飙高top+jstack'], difficulty=3, frequency=3),

ops.q('devops','ops-linux','Shell脚本','recall','Shell 脚本中变量、条件判断和循环的基本用法',
 '**变量**：`name="value"`（等号两边无空格）；使用 `$name` 或 `${name}`；只读 `readonly`；环境变量 `export`。\n\n**条件判断**：\n```sh\nif [ "$a" -gt 10 ]; then\n  echo "greater"\nelif [ "$a" -eq 5 ]; then\n  echo "equal"\nelse\n  echo "other"\nfi\n```\n注意 `[` 后和 `]` 前要有空格；整数比较用 `-eq/-ne/-gt/-lt`，字符串比较用 `=`/`!=`。\n\n**循环**：\n```sh\nfor i in {1..10}; do echo $i; done\nwhile [ $count -lt 5 ]; do count=$((count+1)); done\n```\n\n**常用**：`$0`（脚本名）、`$1..$n`（参数）、`$#`（参数个数）、`$?`（上条命令退出码）、`$@`（所有参数）。\n\n**调试**：`sh -x script.sh` 打印执行过程。',
 'Shell 基础语法要会用。重点：中括号空格、整数/字符串比较符区别、$?退出码。',
 ['变量赋值无空格','if中括号要空格','for/while循环','$?/$#特殊变量'], difficulty=2),

ops.q('devops','ops-linux','权限管理','single','Linux 中某文件权限为 -rwxr-xr--，下列说法正确的是',
 [('A','所有者可读可写可执行，同组用户可读可执行，其他用户只读'),
  ('B','所有者可读可写，同组可执行，其他用户无权限'),
  ('C','所有用户都可读写执行'),
  ('D','只有所有者可执行')], 'A',
 '- A 对：`-rwxr-xr--` 中，`rwx`（所有者=7：读写执行）、`r-x`（同组=5：读执行）、`r--`（其他=4：只读）。\n- 权限三位一组：r=4、w=2、x=1。`rwxr-xr--` 对应数字 **754**。\n- 修改权限：`chmod 754 file` 或 `chmod u=rwx,g=rx,o=r file`。\n- 修改属主：`chown user:group file`。',
 '-rwxr-xr-- = 754。记住 r=4/w=2/x=1，三组分别对应所有者/同组/其他。',
 ['rwx=754','三组对应所有者/组/其他','chmod/chown'], difficulty=2),

# --- ops-docker ---
ops.q('devops','ops-docker','Docker核心概念','recall','Docker 的核心概念有哪些？镜像与容器的关系',
 '**核心概念**：\n- **镜像（Image）**：静态的、只读的模板，包含运行应用所需的代码、运行时、库、环境变量、配置。采用**分层存储**（UnionFS），每层可复用。\n- **容器（Container）**：镜像的**运行实例**，是独立运行的一个或一组应用。容器有可写层，镜像本身不变。\n- **Dockerfile**：构建镜像的脚本。\n- **仓库（Registry）**：存放镜像的地方（Docker Hub、私有仓库 Harbor）。\n\n**镜像与容器关系**：容器 = 镜像 + 可写层；同一个镜像可启动多个容器；容器删除不影响镜像。\n\n**优势**：环境一致性（"一次构建，到处运行"）、轻量（共享内核，比虚拟机快）、隔离性（命名空间 + Cgroups）、快速启停。',
 '镜像是静态模板、容器是运行实例，关系是必考。要补充分层存储、比VM轻量的原因（共享内核）。',
 ['镜像只读模板/分层','容器=镜像+可写层','Dockerfile构建','共享内核比VM轻量'], difficulty=2, frequency=4),

ops.q('devops','ops-docker','Dockerfile优化','recall','Dockerfile 如何优化镜像大小与构建速度',
 '**优化手段**：\n1. **多阶段构建（Multi-stage）**：编译阶段用大镜像（含 JDK/构建工具），运行阶段只拷贝产物到精简镜像（如 JRE/Alpine），大幅减小最终镜像。\n2. **合理利用分层缓存**：把**变化少**的指令放前面（如先 COPY pom.xml 装依赖，再 COPY 源码），命中缓存避免重复构建。\n3. **合并 RUN 指令**：用 `&&` 合并，并在同一 RUN 中清理缓存（`apt-get clean`、`rm -rf /var/lib/apt/lists/*`），减少层数。\n4. **使用轻量基础镜像**：Alpine、distroless、slim 版本。\n5. **.dockerignore**：排除不必要文件（target、.git）。\n6. **一个容器一个进程**：职责单一，便于扩缩容。\n\n**示例**：\n```dockerfile\nFROM maven:3.9 AS builder\nCOPY . /app\nRUN mvn package -DskipTests\nFROM eclipse-temurin:17-jre\nCOPY --from=builder /app/target/app.jar /app.jar\n```',
 'Dockerfile 优化核心：多阶段构建减小镜像、指令顺序利用缓存、合并RUN减层。',
 ['多阶段构建','变化少的指令放前命中缓存','合并RUN并清理','轻量基础镜像'], difficulty=4, frequency=3),

ops.q('devops','ops-docker','Docker网络与数据卷','recall','Docker 的网络模式和数据持久化方式',
 '**网络模式**：\n- **bridge（默认）**：容器通过虚拟网桥连接，有独立 IP，端口映射 `-p 宿主端口:容器端口`。\n- **host**：容器直接用宿主机网络，无隔离，性能高但端口冲突风险。\n- **none**：无网络。\n- **container**：共享另一个容器的网络命名空间。\n\n**数据持久化**：\n- **Volume（数据卷）**：由 Docker 管理的宿主机目录（`/var/lib/docker/volumes`），生命周期独立于容器，推荐方式。`docker run -v myvol:/data`。\n- **Bind Mount（绑定挂载）**：直接挂载宿主机指定路径到容器，适合开发环境配置。\n- **tmpfs**：内存挂载，临时数据。\n\n**关键**：容器删除后数据丢失，必须用 Volume/Bind Mount 持久化数据库等重要数据。',
 '网络记 bridge/host/none；持久化重点讲 Volume（Docker管理、独立生命周期）与 Bind Mount 区别。',
 ['bridge端口映射/host共享网络','Volume数据卷推荐','Bind Mount挂宿主路径','容器删除数据丢失需持久化'], difficulty=3),

ops.q('devops','ops-docker','Kubernetes核心概念','recall','Kubernetes 的核心概念有哪些？Pod、Deployment、Service 的作用',
 '**核心概念**：\n- **Pod**：K8s 最小调度单元，包含一个或多个紧密相关的容器，共享网络和存储。Pod 是短暂的（可能被重建）。\n- **Deployment**：管理 Pod 的**副本数量与更新**，支持滚动升级、回滚、自愈（Pod 挂了自动拉起）。声明期望状态，Controller 维持实际状态。\n- **Service**：为一组 Pod 提供**稳定的访问入口和负载均衡**（Pod IP 会变，Service IP 稳定），通过标签选择器关联 Pod。\n- **Ingress**：HTTP/HTTPS 路由，对外暴露服务（域名 → Service）。\n- **ConfigMap/Secret**：配置与敏感信息管理。\n- **Namespace**：资源隔离。\n- **Volume/PVC**：存储持久化。\n\n**关系**：Deployment 创建并管理 ReplicaSet → ReplicaSet 管理 Pod；Service 暴露 Pod；Ingress 路由到 Service。',
 'K8s 必考三件套：Pod（最小单元）、Deployment（副本与更新）、Service（稳定入口+负载均衡）。要能说出它们的关系。',
 ['Pod最小调度单元','Deployment管副本/滚动更新/自愈','Service稳定入口+负载均衡','Ingress对外路由'], difficulty=4, frequency=4),

# --- ops-cicd ---
ops.q('devops','ops-cicd','CI/CD概念','recall','持续集成（CI）与持续交付/部署（CD）的区别',
 '**持续集成（CI, Continuous Integration）**：\n- 开发者频繁（每天多次）把代码合并到主干，每次合并**自动触发构建和测试**（编译、单元测试、代码检查），尽早发现集成问题。\n- 目标：快速发现错误、减少集成冲突。\n\n**持续交付（CD, Continuous Delivery）**：\n- 在 CI 基础上，自动把通过测试的代码**部署到预发/测试环境**，并**随时可手动一键发布到生产**。\n- 发布到生产需人工确认。\n\n**持续部署（Continuous Deployment）**：\n- 比持续交付更进一步，通过测试的变更**自动部署到生产**，无需人工干预。\n\n**区别**：CI 关注"自动构建测试"；持续交付"随时可发布，人工决定"；持续部署"自动发布到生产"。\n\n**工具**：Jenkins、GitLab CI、GitHub Actions、Maven/Gradle、Nexus（制品库）。',
 'CI/CD 概念易混。核心：CI=自动构建测试；持续交付=人工确认发布；持续部署=全自动发布。',
 ['CI自动构建测试','持续交付手动发布生产','持续部署自动发布生产','Jenkins/GitLabCI'], difficulty=3),

ops.q('devops','ops-cicd','Jenkins Pipeline','recall','Jenkins Pipeline 是什么？声明式与脚本式的区别',
 '**Jenkins Pipeline**：用代码（Jenkinsfile）定义整个构建部署流程（构建→测试→部署），支持版本管理、可重复。\n\n**声明式（Declarative）**：\n- 结构化语法，用 `pipeline { agent; stages; steps; post }` 块定义。\n- 语法简单、易读，适合大多数场景，支持 post 条件（always/success/failure）。\n\n**脚本式（Scripted）**：\n- 基于 Groovy 的 `node { stage { ... } }` 脚本。\n- 更灵活、功能强，但学习成本高，适合复杂定制流程。\n\n**典型声明式 Pipeline**：\n```groovy\npipeline {\n  agent any\n  stages {\n    stage(\"Build\") { steps { sh \"mvn package\" } }\n    stage(\"Test\") { steps { sh \"mvn test\" } }\n    stage(\"Deploy\") { steps { sh \"kubectl apply -f deploy.yaml\" } }\n  }\n}\n```',
 'Pipeline 是现代 Jenkins 核心。声明式结构清晰推荐优先；要能说出 stages/steps/post 结构。',
 ['Jenkinsfile定义流程','声明式结构化易读','脚本式Groovy更灵活','stages/steps/post'], difficulty=3),

ops.q('devops','ops-cicd','Maven依赖管理','recall','Maven 的依赖管理与生命周期',
 '**依赖管理**：通过 `pom.xml` 声明依赖（groupId/artifactId/version），Maven 从中央仓库下载到本地仓库（~/.m2）。\n- **依赖传递**：A 依赖 B，B 依赖 C，则 A 间接依赖 C。\n- **依赖冲突**：同一依赖多个版本时，Maven 按"最短路径优先"和"第一声明优先"仲裁。可用 `<exclusions>` 排除传递依赖，`dependencyManagement` 统一版本。\n- **依赖范围 scope**：compile（默认）、provided、runtime、test、system。\n\n**三套生命周期**：\n- **clean**：清理（clean）。\n- **default（build）**：validate → compile → test → package → verify → install → deploy。\n- **site**：生成站点文档。\n\n**常用命令**：`mvn clean package`（清理+打包）、`mvn install`（装到本地仓库）、`mvn dependency:tree`（查看依赖树排查冲突）。',
 'Maven 重点：pom依赖、依赖传递与冲突仲裁、三套生命周期、scope。dependency:tree 排查冲突很实用。',
 ['pom.xml声明依赖','传递依赖与冲突仲裁','三套生命周期','scope范围/dependency:tree'], difficulty=3),

# --- ops-observability ---
ops.q('devops','ops-observability','可观测性三大支柱','recall','可观测性的三大支柱是什么',
 '**可观测性（Observability）三大支柱**：\n\n1. **指标（Metrics）**：数值型时间序列数据，如 QPS、响应时间、错误率、CPU 使用率。特点：可聚合、低成本、适合告警和趋势。工具：**Prometheus + Grafana**。\n\n2. **日志（Logs）**：离散的事件记录，记录详细上下文。适合排查具体错误、审计。工具：**ELK（Elasticsearch+Logstash+Kibana）**、Loki、EFK。\n\n3. **链路追踪（Tracing）**：记录一个请求在分布式系统中经过的所有服务和耗时。适合定位微服务调用瓶颈。工具：**SkyWalking、Jaeger、Zipkin、OpenTelemetry**。\n\n**关系**：Metrics 告诉你"出了问题"（告警），Logs 告诉你"为什么出问题"（细节），Tracing 告诉你"问题在哪个环节"（跨服务定位）。\n\n**OpenTelemetry**：统一了 Metrics/Logs/Traces 的采集标准，可对接多种后端。',
 '三大支柱 Metrics/Logs/Tracing 必记。要能说出各自用途和代表工具，以及 OpenTelemetry 的标准化作用。',
 ['Metrics指标-Prometheus','Logs日志-ELK/Loki','Tracing链路-SkyWalking/Jaeger','OpenTelemetry统一标准'], difficulty=3, frequency=3),

ops.q('devops','ops-observability','Prometheus','recall','Prometheus 的架构及核心概念',
 '**架构**：\n- **Prometheus Server**：定时**拉取（Pull）**被监控目标的指标，存储时间序列数据（TSDB）。\n- **Exporter**：暴露指标的接口（如 node_exporter 暴露主机指标、micrometer 暴露 JVM 指标）。\n- **Pushgateway**：短期任务主动推送指标的中间网关。\n- **Alertmanager**：处理告警（去重、分组、路由到邮件/钉钉）。\n- **Grafana**：可视化展示。\n\n**核心概念**：\n- **数据模型**：`<metric_name>{label=value} value`，如 `http_requests_total{method="GET"} 100`。\n- **四类指标**：Counter（累计递增）、Gauge（可增可减）、Histogram（分布）、Summary。\n- **PromQL**：查询语言，如 `rate(http_requests_total[5m])` 计算速率。\n\n**特点**：拉模式、多维数据模型（label）、 powerful 查询、适合云原生/K8s 监控。',
 'Prometheus 核心：Pull拉取模式、时序数据+label多维模型、PromQL、Counter/Gauge等指标类型。',
 ['Pull拉取+Exporter','时序数据metric{label}','Counter/Gauge/Histogram/Summary','PromQL/Alertmanager/Grafana'], difficulty=4),

ops.q('devops','ops-observability','日志与链路追踪','single','在微服务架构中，要定位一个请求在多个服务间的调用耗时瓶颈，最适合使用',
 [('A','Prometheus 指标监控'),('B','ELK 日志检索'),
  ('C','分布式链路追踪（如 SkyWalking/Jaeger）'),('D','top 命令')], 'C',
 '- C 对：分布式链路追踪记录请求经过每个服务的调用关系和耗时（Span），能直观定位哪一跳是瓶颈。\n- A 错：指标适合整体告警和趋势，无法看到单次请求的跨服务调用链。\n- B 错：日志需靠 traceId 关联，定位调用链不如专门 tracing 直观。\n- D 错：top 只能看单机进程资源。\n\n**实践**：通常通过 traceId 串联日志 + 链路 + 指标，三者结合。',
 ['链路追踪定位跨服务瓶颈','指标用于告警趋势','日志靠traceId关联','三大支柱结合'], difficulty=3),

if __name__ == '__main__':
    algo.write()
    ops.write()
