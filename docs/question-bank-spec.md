# 题库数据规范（schemaVersion = 1）

题库以「题包（pack）」为单位，一个题包对应一个 JSON 文件，App 首次启动时从 assets 导入，
之后可通过「导入 JSON 文件」或远程 manifest 做增量更新。

## 目录结构

```
assets/question_bank/
  categories.json          # 分类体系（App 内分类树）
  manifest.json            # 题包清单，App 依据 version 判断是否需要导入/更新
  packs/<packId>.json      # 题包本体
```

## manifest.json

```json
{
  "schemaVersion": 1,
  "generatedAt": "2026-12-10",
  "packs": [
    {
      "packId": "tech-java-basic",
      "name": "Java 基础",
      "module": "tech",
      "file": "packs/tech-java-basic.json",
      "version": 1,
      "questionCount": 120,
      "updatedAt": "2026-12-10"
    }
  ]
}
```

- `version` 为整数，**递增即代表内容有变更**；App 只重新导入 version 大于本地已导入版本的题包。
- `file` 为相对 `assets/question_bank/` 的路径。

## 题包文件

```json
{
  "schemaVersion": 1,
  "packId": "tech-java-basic",
  "name": "Java 基础",
  "module": "tech",
  "version": 1,
  "updatedAt": "2026-12-10",
  "source": {
    "name": "JavaGuide",
    "url": "https://github.com/Snailclimb/JavaGuide",
    "license": "CC BY 4.0"
  },
  "questions": [ /* 题目对象 */ ]
}
```

`module` 取值：`tech`（技术面试）、`pm`（项目管理与实战）、`pmp`（PMP 专区）、`ruankao`（软考高项）。

## 题目对象

通用字段（**加粗为必填**）：

| 字段 | 类型 | 说明 |
| --- | --- | --- |
| **id** | string | 全局唯一，建议 `<packId>-<序号>`，导入后作为主键 |
| **title** | string | 标题，背题列表展示 |
| **categoryId** | string | 一级分类 id，必须存在于 `categories.json` |
| subCategoryId | string? | 二级分类 id，必须存在于 `categories.json` 且父级为 categoryId |
| knowledgePoint | string | 知识点名称 |
| **questionType** | string | `recall` 背题/简答、`single` 单选、`multiple` 多选、`judge` 判断、`scenario` 项目管理场景题 |
| difficulty | int 1-5 | 难度，默认 3 |
| frequency | int 1-5 | 面试/考试高频度，默认 3 |
| tags | string[] | 标签 |
| **question** | string | 题干，Markdown |
| options | object[] | 选择题选项 `[{"key":"A","text":"..."}]`；`single`/`multiple` 必填 |
| **answer** | string / string[] | `recall`/`scenario` 为 Markdown 文本；`single`/`judge` 为选项 key 字符串；`multiple` 为 key 数组 |
| analysis | string | 详细解析，Markdown；选择题必填 |
| keyPoints | string[] | 核心关键词，用于背题「逐步展开」 |
| mnemonic | string | 记忆口诀，Markdown |
| interviewAnswer | string | 面试回答话术，Markdown |
| code | string | 代码示例，Markdown 代码块或纯代码 |
| relatedQuestions | string[] | 关联题目 id |
| **sourceName** | string | 来源名称 |
| sourceUrl | string | 来源链接 |
| **sourceType** | string | `publicRepo` 公开仓库、`publicCommunity` 技术社区、`officialDoc` 官方文档、`original` 原创、`aiGenerated` AI 生成、`officialExam` 官方真题 |
| applicableVersion | string | 适用版本，如 `JDK 8+`、`PMBOK 第六版`、`2026 年考试大纲` |
| sourceDate | string | 来源内容日期 `YYYY-MM-DD` |
| verifiedAt | string | 核验日期 `YYYY-MM-DD` |
| **reviewStatus** | string | `pending` 待核验、`verified` 已核验、`disputed` 有争议 |

`questionType = "scenario"` 时额外字段：

| 字段 | 类型 | 说明 |
| --- | --- | --- |
| scenarioBackground | string | 项目背景，Markdown |
| projectType | string | 政务信息化 / 智慧水利 / GIS 平台 等 |
| projectScale | string | 合同金额、周期、团队规模等 |
| projectStage | string | 启动 / 规划 / 执行 / 监控 / 收尾 |
| constraints | string | 约束条件 |
| projectRoles | string | 项目角色 |
| expectedActions | string | 需要解决的任务 |
| recommendedSolution | string | 推荐处理方式，Markdown |
| theoryReference | string | 处理依据（PMBOK / 软考教材知识点） |
| managementDomain | string | 成本 / 进度 / 质量 / 范围 / 资源 / 沟通 / 风险 / 采购 / 干系人 / 整合 |
| riskAnalysis | string | 可能的风险 |
| practicalTips | string | 复盘总结与实操建议 |

## 内容规则

1. `question` / `answer` / `analysis` 支持 Markdown、代码块；不要写 HTML 标签。
2. 选择题选项 key 只能用 `A`–`Z`，`multiple` 至少 2 个正确答案。
3. 同一题包内 `title` 与 `question` 不得重复；跨题包也不要重复出题。
4. 从公开仓库抓取的内容必须填写 `sourceName`、`sourceUrl`、`sourceType=publicRepo`，
   并在题包 `source.license` 中写明仓库许可证。
5. AI 生成的题目必须 `sourceType=aiGenerated`、`reviewStatus=pending`，App 会显示「AI 生成，待核验」标记。
6. 涉及版本差异的题目必须写 `applicableVersion`，不得把不同版本内容混为一谈。
7. 项目管理题目允许存在多种合理方案：`analysis` 中需说明适用条件与优缺点，而不是只给一个机械答案。

## 校验

```bash
dart run tool/validate_question_bank.dart            # 校验 assets/question_bank 全量
dart run tool/validate_question_bank.dart path/to.json  # 校验单个题包文件
```
