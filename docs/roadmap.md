# 后续扩展与路线图

## 当前完成度

| 阶段 | 内容 | 状态 |
| --- | --- | --- |
| 第一阶段 | 基础框架、统一组件、数据库、分类体系、数据模型、首页、技术题库、项目管理入口 | ✅ 完成 |
| 第二阶段 | 背题/选择题/判断题、错题本、收藏夹、搜索、学习记录、SM-2 复习算法 | ✅ 完成 |
| 第三阶段 | PMBOK 知识体系、PMP/软考专区、场景训练、计算器、模板工具箱 | ✅ 完成 |
| 第四阶段 | 模拟考试、学习统计、数据备份恢复、题库增量更新 | ✅ 完成 |
| 第五阶段 | AI 面试官、AI 项目管理教练、AI 错题解析、AI 知识点扩展、AI 学习计划 | 🔜 预留接口 |

---

## 第五阶段：AI 扩展建议

### 1. 接口设计
在 `domain/repositories/` 新增：
```dart
abstract interface class AiRepository {
  Stream<String> interview({required String role, required String question, required String answer});
  Future<String> coachProject({required ProjectContext context, required String question});
  Future<String> explainWrongAnswer(Question question, List<String> selected);
}
```
在 `infrastructure/ai/` 实现基于 Dio 的远程调用（OpenAI 兼容接口 / 自建服务），
通过 `core_providers.dart` 注入，配置从 SharedPreferences 读取。

### 2. 合规要求（必须遵守）
- AI 生成内容统一标记 `sourceType=aiGenerated`、`reviewStatus=pending`；
- 界面显著提示"AI 建议，待核验"，**不得**冒充 PMI 官方答案、软考官方标准答案或历年真题；
- 不批量复制受版权保护的题库或教材原文；
- 用户可关闭 AI 功能，关闭后全部功能保持离线可用。

### 3. AI 面试官
- 按岗位（Java 后端 / 全栈 / 架构师 / AI 应用）生成问题；
- 多轮追问，识别知识漏洞，给出完整度评分与学习建议；
- 面试过程与结果纳入学习记录（新增 `interview_sessions` 表）。

### 4. AI 项目管理教练
- 输入项目背景（规模、阶段、约束、当前问题），输出分析建议；
- 辅助生成周报、风险登记册、变更申请、追回计划草案；
- 与模板工具箱联动，把 AI 生成内容填入对应模板。

---

## 题库扩充建议

题库源文件位于 `tool/question_bank_src/`，为 Python 生成器，遵循 `docs/question-bank-spec.md`。
新增题包流程：
1. 在 `categories.json` 加入分类（如需）；
2. 编写生成器，输出 `assets/question_bank/packs/<packId>.json`；
3. `dart run tool/build_manifest.dart` 重建 manifest；
4. `dart run tool/validate_question_bank.dart` 全量校验；
5. 提高题包 `version` 使老用户增量更新。

优先扩充的高价值方向（原始规划中的剩余目标）：
- 技术：Redis/MQ/分布式/AI/前端/算法/运维各 80~150 题；
- 项目管理：敏捷、风险管理、采购与合同、干系人专项场景题；
- PMP：情景判断题、各版本差异题、更多计算题；
- 软考高项：综合知识、案例分析、论文题目库。

扩充时始终保证：答案准确、解析完整、来源与版本可追溯、无重复出题。

---

## 其他可选增强

- **图表统计**：用已引入的 `fl_chart` 增加学习趋势、知识点雷达图、EVM 趋势图；
- **代码题**：支持代码编辑器与本地简单运行/比对（需沙箱，谨慎评估）；
- **云同步**：接入登录后同步学习数据（配套云端服务）；
- **桌面端**：适配 Windows/macOS（计算器、模板编辑在大屏体验更佳）。
