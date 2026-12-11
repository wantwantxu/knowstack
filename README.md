# KnowStack — 程序员面试与项目管理综合学习 App

> **把要背的知识，拆成每天刚好做完的题。**
> 一栈在手，面试不慌：Java 到架构、PMP 到软考，刷你想刷的。

KnowStack 是一款面向 Java 后端 / 全栈工程师、技术负责人与 PMP / 软考高项备考人群的离线学习 App，
集**技术面试刷题 + 技术知识体系 + 项目管理实战 + PMP / 软考备考 + AI 扩展预留**于一体。
基于 Flutter 构建，可运行于 Android 与 Web 端，全部题库内置于应用，离线可用。

题库共 **45 个题包、1887 道题**：技术线覆盖 Java 基础、JVM、并发、常用 API、线程池、
数据库连接池、Spring、数据库、Redis、消息中间件、分布式、AI 应用与运维；考证线覆盖 PMP、
软考高项及项目管理实战场景。题目融合教材体系、真实故障复盘案例、大厂高频面试题与八股文考点，
每题配有答案、解析与来源标注。

核心体验是**「只练你需要的」**：进入自定义练习后默认不加载任何题目，可按知识模块 → 板块 →
知识点逐级选择，叠加难度、题型与关键词筛选，实时预览匹配题量后再开始。背题、选择题、
限时模考三种模式，配合错题本、收藏夹与基于间隔重复的复习计划，形成完整学习闭环。

界面采用**深色科技风**：深邃底 + 精细点阵网格 + 单色青绿霓虹点缀，宽屏下内容居中限宽，
手机上自动铺满；浅色模式亦可一键切换。

> 当前版本：**1.0.0**（第一阶段至第四阶段核心功能已完成，第五阶段 AI 扩展预留接口）

---

## 项目亮点

- **自由组卷**：模块 / 板块 / 知识点三级选择，叠加难度、题型、关键词筛选，告别「默认全部」
- **1887 道精选题**：45 个题包，含真实故障复盘、大厂面试、八股文高频考点
- **三种学习模式**：背题模式、选择题模式、限时模拟考试（交卷生成分析报告）
- **科学复习**：错题本、收藏夹、间隔重复待复习队列、连续打卡与目标进度
- **全库搜索**：关键词 + 模块 + 难度组合检索，快速定位题目
- **双端一致**：Android 与 Web 端共用同一套题库与深色科技风界面
- **离线可用**：题库内置本地数据库，无网络也能刷题

---

## 一、功能概览

| 模块 | 已实现内容 |
| --- | --- |
| 首页工作台 | 今日学习目标、连续学习天数、待复习/错题/收藏统计、技术/项目管理学习进度、高频题与实战案例推荐 |
| 技术题库 | 12 大技术分类树、分类/子分类练习、题目搜索、背题模式、选择题模式 |
| 项目管理 | PMBOK 知识体系、PMP 专区、软考高项专区、实战场景题、**模板工具箱**、**计算工具箱** |
| 学习中心 | 随机背题、选择题、高频专项、错题专项、待复习、学习统计、最近练习 |
| 模拟考试 | PMP / 软考高项 / Java 面试 / 综合技术考试，自定义题量/时长/范围，计时、答题卡、自动交卷与分析报告 |
| 我的 | 学习数据、每日目标、深浅色主题、题库管理、**数据备份与恢复** |
| AI 扩展 | AI 面试官 / AI 项目管理教练接口预留（第一阶段不接入真实大模型） |

### 学习引擎
- **背题模式**：答案默认隐藏、核心关键词逐步展开、精简/详细答案切换、记忆口诀、面试话术、关联知识点、来源与版本标注；四种掌握度反馈。
- **选择题模式**：单选/多选/判断，即时判分与详细解析，错题自动记录。
- **间隔重复**：SM-2 算法安排复习（`lib/domain/services/spaced_repetition.dart`）。
- **模拟考试**：统一计时、答题卡跳转、到时自动交卷，按知识点生成薄弱项分析报告，计入学习统计。

### 项目管理计算工具（`lib/presentation/pm/pm_calculators_page.dart`）
挣值管理 EVM（CV/SV/CPI/SPI/EAC/ETC/VAC/TCPI）、成本与进度偏差分析、PERT / 三点估算、
风险 EMV、关键路径 CPM（含 ES/EF/LS/LF 与总时差）、沟通渠道计算。
每个工具提供输入、结果、公式、含义与管理建议，支持清空重算。计算逻辑为纯 Dart，配有单元测试。

### 项目管理模板工具箱（`lib/presentation/pm/pm_templates_page.dart`）
内置 19 个模板（项目章程、项目管理计划、WBS、进度计划、预算表、成本估算、周报/月报、
风险登记册、问题跟踪表、变更申请单、会议纪要、质量检查表、测试计划、验收报告、复盘报告、
干系人登记册、RACI 矩阵、供应商管理表）。支持查看、复制、编辑、保存到本地、导出为 Markdown。

---

## 二、技术架构

- **Flutter / Dart 最新稳定版**，Material 3，优先 Android、兼容 iOS（另可构建 Web）
- **Riverpod 3** 状态管理 · **GoRouter** 路由 · **Drift + SQLite** 本地数据库
- **Dio** 网络 · **Freezed + json_serializable** 模型 · **fl_chart** 图表
- **SharedPreferences** 配置 · **flutter_markdown_plus** Markdown · **flutter_highlight** 代码高亮
- **file_picker** 文件导入导出

### 分层架构
```
lib/
  app.dart / main.dart              # 入口
  core/router/                      # GoRouter 路由
  core/theme/                       # Material 3 明暗主题
  domain/
    entities/                       # Question / Category / Study / Exam / PmTemplate（Freezed）
    repositories/                   # 仓储接口
    services/                       # SM-2、题库导入、EVM/CPM/PERT 计算、备份解析
  application/
    providers/                      # Riverpod providers
    models/                         # 路由参数
  infrastructure/
    database/                       # Drift 表定义 + 生成代码
    repositories/                   # Drift 仓储实现
    question_bank/                  # 题包导入与校验
    backup/                         # 数据备份实现
  presentation/
    home / tech / pm / exam / practice / study / search / profile / settings / widgets
```

题库数据与 UI 完全解耦：所有题目统一模型、从 JSON 题包导入数据库，页面不硬编码题目。

---

## 三、运行说明

### 环境要求
- Flutter SDK（project `.metadata` 记录版本，需 Dart SDK ≥ 3.14）
- Android Studio / Xcode（移动端）或现代浏览器（Web）

### 步骤
```bash
# 1. 获取依赖
flutter pub get

# 2. 生成 Freezed / json_serializable / Drift 代码
dart run build_runner build

# 3. 运行（选择设备）
flutter run

# 或构建 Web
flutter build web --release

# 或构建 Android APK（产物在 build/app/outputs/flutter-apk/）
flutter build apk --release
```

首次启动会自动从 `assets/question_bank/` 按 manifest 版本增量导入内置题库。

### 验证
```bash
flutter analyze                                   # 静态分析（当前仅 5 条 info 级提示，无 error）
flutter test                                      # 单元测试（计算器 + 备份解析，共 11 项）
dart run tool/validate_question_bank.dart         # 全量题库校验
```

---

## 四、题库与导入说明

详见 [`docs/question-bank-spec.md`](docs/question-bank-spec.md)。快速要点：

- 题包位于 `assets/question_bank/packs/*.json`，`manifest.json` 记录版本与题量。
- 首次启动导入；后续通过「我的 → 题库管理」可：重新检查内置题库、从 JSON 文件导入、远程 manifest 增量更新。
- 用户导入的题包整包替换；内置题包按 `version` 递增增量更新。
- AI 生成题目标记 `sourceType=aiGenerated`、`reviewStatus=pending`，App 内显示待核验提示。
- 重建 manifest：`dart run tool/build_manifest.dart`

### 当前题库规模
45 个题包，**1887 道**题目，全部通过校验（0 错误 / 0 警告）。
分类体系共 **97 个分类（24 顶级 + 73 子分类）全部有题，无 0 题空洞**。

| 模块 | 覆盖范围 | 题量 |
| --- | --- | --- |
| 技术（tech） | Java 基础/并发/JVM（含 jvm-knowly 教材题库 13 包 1167 题）、Spring、数据库、Redis、分布式、RAG、Agent、向量库、大模型、消息中间件、前端、算法、运维、故障复盘案例、大厂面试、八股文 | 1705 |
| 项目管理（pm） | 基础/整合范围/进度/成本/质量/资源沟通/风险采购/干系人/敏捷/实战场景 | 124 |
| PMP | PMBOK 6/7/8、敏捷、情景判断、计算题 | 35 |
| 软考高项 | 综合知识、案例分析、论文训练 | 23 |

题型分布：单选 892、背书题 501、多选 404、场景题 50、判断 40；其中 164 题带面试回答话术。
难度分级：1 入门 / 2 基础 / 3 进阶 / 4 困难 / 5 专家，全部题目均标注 1-5 级难度。

> 说明：原始规划目标为 2500 题并允许分批建设。本项目坚持**质量优先**——
> 每题均含准确答案与完整解析、来源与版本标注，不使用重复/无解析题目凑数。
> `jvm-book-ch01..ch13` 由 `jvm-knowly` 题库合并而来（依据《深入理解Java虚拟机（第3版）》整理，
> 已标注来源与审核状态）；另新增 `tech-incident-cases`（21 个脱敏故障复盘案例）、
> `tech-bigtech-interview`（26 道大厂高频面试题）、`tech-bagua`（33 道八股文高频题）、
> `tech-common-api`（15 道常用 Java API）、`tech-db-pool`（11 道数据库连接池）、
> `tech-thread-pool`（12 道线程池进阶题）。
> 题库源文件在 `tool/question_bank_src/*.py`（统一构建库 `qbank_lib.py`），
> 修改数据后依次运行：生成器 → `merge_jvm_knowly.py` / `quality_patch.py`（按需） →
> `tool/build_manifest.dart` → `tool/validate_question_bank.dart` 即可按同一规范继续扩充。

### 做题筛选体验
首页「自定义练习」卡片、技术题库右上角筛选按钮均可进入选题页：
先选知识模块 / 练习板块 / 细分知识点，再按难度（入门~专家，可多选）、
题型、关键词组合筛选，实时显示匹配题量；可选排序（随机/高频/由易到难）与每次题量，
再进入背题或选择题模式。搜索页也提供模块与难度快捷筛选。

---

## 五、数据备份与恢复

「我的 → 数据备份与恢复」：
- **导出**：把题库、分类、学习进度、答题/考试记录、错题/收藏、模板、设置导出为 JSON 文件。
- **恢复**：完整替换（不可撤销，需二次确认）或**仅合并学习数据**（保留当前题库，避免版本回退）。
- 备份文件带 `format` / `schemaVersion` 标识，导入前校验，失败事务回滚。

---

## 六、后续扩展

见 [`docs/roadmap.md`](docs/roadmap.md)。第五阶段 AI 扩展（AI 面试官、AI 项目管理教练、
AI 错题解析、AI 学习计划）已预留 provider 与接口位置；接入真实大模型时需：
1. 新增 `infrastructure/ai/` 远程接口实现；
2. 所有 AI 内容按规范标记为"建议/待核验"，不得冒充官方标准答案；
3. 保持离线可用性（无网络时隐藏 AI 入口）。
