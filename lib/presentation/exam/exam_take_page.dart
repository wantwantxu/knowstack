import 'dart:async';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

import '../../application/providers/core_providers.dart';
import '../../application/providers/study_providers.dart';
import '../../domain/entities/enums.dart';
import '../../domain/entities/exam.dart';
import '../../domain/entities/question.dart';
import '../widgets/common_widgets.dart';
import '../widgets/markdown_view.dart';

class _ExamData {
  const _ExamData({required this.questions, required this.sessionId});

  final List<Question> questions;
  final int sessionId;
}

/// 模拟考试答题页：统一计时、答题卡、自动交卷、结果分析报告。
class ExamTakePage extends ConsumerStatefulWidget {
  const ExamTakePage({super.key, required this.config});

  final ExamConfig config;

  @override
  ConsumerState<ExamTakePage> createState() => _ExamTakePageState();
}

class _ExamTakePageState extends ConsumerState<ExamTakePage> {
  late final Future<_ExamData> _future;
  _ExamData? _data;
  Timer? _timer;

  int _index = 0;
  final Map<String, Set<String>> _answers = {};
  int _remainingSeconds = 0;
  bool _submitted = false;
  bool _submitting = false;
  ExamReport? _report;
  DateTime? _startedAt;

  @override
  void initState() {
    super.initState();
    _remainingSeconds = widget.config.minutes * 60;
    _future = _load();
  }

  @override
  void dispose() {
    _timer?.cancel();
    super.dispose();
  }

  Future<_ExamData> _load() async {
    final questions = await ref
        .read(questionRepositoryProvider)
        .query(widget.config.query);
    final sessionId = await ref.read(studyRepositoryProvider).startSession(
          mode: StudyMode.exam,
          scope: widget.config.presetId,
          title: widget.config.title,
        );
    _startedAt = DateTime.now();
    final data = _ExamData(questions: questions, sessionId: sessionId);
    _data = data;
    _startTimer();
    return data;
  }

  void _startTimer() {
    _timer?.cancel();
    _timer = Timer.periodic(const Duration(seconds: 1), (_) {
      if (!mounted || _submitted) return;
      setState(() {
        _remainingSeconds--;
      });
      if (_remainingSeconds <= 0) {
        _timer?.cancel();
        _submit(auto: true);
      }
    });
  }

  String get _formattedTime {
    final minutes = (_remainingSeconds ~/ 60).toString().padLeft(2, '0');
    final seconds = (_remainingSeconds % 60).toString().padLeft(2, '0');
    return '$minutes:$seconds';
  }

  void _select(Question question, String key) {
    if (_submitted) return;
    setState(() {
      final set = _answers.putIfAbsent(question.id, () => <String>{});
      if (question.questionType == QuestionType.multiple) {
        if (!set.remove(key)) set.add(key);
      } else {
        set
          ..clear()
          ..add(key);
      }
    });
  }

  int get _answeredCount =>
      _answers.values.where((s) => s.isNotEmpty).length;

  Future<void> _submit({bool auto = false}) async {
    final data = _data;
    if (data == null || _submitting || _submitted) return;
    setState(() => _submitting = true);
    _timer?.cancel();

    final study = ref.read(studyRepositoryProvider);
    final spaced = ref.read(spacedRepetitionProvider);
    final answers = <ExamAnswer>[];
    final duration = _startedAt == null
        ? 0
        : DateTime.now().difference(_startedAt!).inSeconds;

    for (final question in data.questions) {
      final selected = _answers[question.id] ?? <String>{};
      final correctKeys = question.answer.normalizedKeys.toSet();
      final isCorrect = selected.isNotEmpty &&
          selected.length == correctKeys.length &&
          selected.containsAll(correctKeys);

      answers.add(ExamAnswer(
        questionId: question.id,
        title: question.title,
        knowledgePoint: question.knowledgePoint,
        selected: selected.toList(),
        correctKeys: correctKeys.toList(),
        isCorrect: isCorrect,
      ));

      final current = await study.progressOf(question.id);
      final updated = spaced.recordChoice(current, isCorrect: isCorrect);
      await study.saveProgress(updated);
      await study.recordStudy(
        questionId: question.id,
        mode: StudyMode.exam,
        durationSeconds: duration ~/ data.questions.length,
        isCorrect: isCorrect,
        selectedKeys: selected.toList(),
        sessionId: data.sessionId,
      );
    }

    final correct = answers.where((a) => a.isCorrect).length;
    await study.endSession(
      data.sessionId,
      totalQuestions: answers.length,
      correctCount: correct,
    );

    final report = ExamReport(
      title: widget.config.title,
      answers: answers,
      durationSeconds: duration,
    );

    // 失效相关 provider，使首页/学习中心的数据即时刷新。
    for (final answer in answers) {
      ref.invalidate(questionProgressProvider(answer.questionId));
    }
    ref.invalidate(statsProvider);
    ref.invalidate(recentSessionsProvider);

    if (mounted) {
      setState(() {
        _report = report;
        _submitted = true;
        _submitting = false;
      });
      if (auto) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text('考试时间到，已自动交卷')),
        );
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    final report = _report;
    if (report != null) {
      return _ReportView(report: report, onExit: () => context.pop());
    }

    return FutureBuilder<_ExamData>(
      future: _future,
      builder: (context, snapshot) {
        if (snapshot.hasError) {
          return Scaffold(
            appBar: AppBar(title: Text(widget.config.title)),
            body: Center(child: Text('加载失败：${snapshot.error}')),
          );
        }
        if (!snapshot.hasData) {
          return Scaffold(
            appBar: AppBar(title: Text(widget.config.title)),
            body: const Center(child: CircularProgressIndicator()),
          );
        }
        final data = snapshot.data!;
        if (data.questions.isEmpty) {
          return Scaffold(
            appBar: AppBar(title: Text(widget.config.title)),
            body: const Center(child: Text('该范围下没有可用的客观题，请返回调整范围')),
          );
        }

        final question = data.questions[_index];
        final selected = _answers[question.id] ?? <String>{};

        return Scaffold(
          appBar: AppBar(
            title: Text(widget.config.title),
            actions: [
              Padding(
                padding: const EdgeInsets.only(right: 16),
                child: Center(
                  child: Text(
                    _formattedTime,
                    style: TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.w700,
                      color: _remainingSeconds <= 60
                          ? Theme.of(context).colorScheme.error
                          : null,
                    ),
                  ),
                ),
              ),
            ],
          ),
          body: Column(
            children: [
              _ProgressHeader(
                index: _index,
                total: data.questions.length,
                answered: _answeredCount,
                onShowSheet: () => _showAnswerSheet(data),
              ),
              Expanded(
                child: ListView(
                  padding: const EdgeInsets.fromLTRB(16, 12, 16, 24),
                  children: [
                    Text(
                      question.title,
                      style: Theme.of(context)
                          .textTheme
                          .titleMedium
                          ?.copyWith(fontWeight: FontWeight.w700),
                    ),
                    const SizedBox(height: 12),
                    Card(
                      child: Padding(
                        padding: const EdgeInsets.all(16),
                        child: MarkdownView(data: question.question),
                      ),
                    ),
                    const SizedBox(height: 12),
                    for (final option in _optionTiles(question, selected))
                      option,
                  ],
                ),
              ),
              _BottomBar(
                index: _index,
                total: data.questions.length,
                submitting: _submitting,
                onPrevious: () => setState(() {
                  if (_index > 0) _index--;
                }),
                onNext: () => setState(() {
                  if (_index < data.questions.length - 1) _index++;
                }),
                onSubmit: () => _confirmSubmit(data),
              ),
            ],
          ),
        );
      },
    );
  }

  List<Widget> _optionTiles(Question question, Set<String> selected) {
    if (question.questionType.isChoice && question.options.isNotEmpty) {
      return [
        for (final option in question.options)
          _OptionTile(
            option: option,
            selected: selected.contains(option.key),
            multiple: question.questionType == QuestionType.multiple,
            onTap: () => _select(question, option.key),
          ),
      ];
    }
    if (question.questionType == QuestionType.judge) {
      return [
        for (final entry in const [('true', '正确'), ('false', '错误')])
          _OptionTile(
            option: QuestionOption(key: entry.$1, text: entry.$2),
            selected: selected.contains(entry.$1),
            multiple: false,
            onTap: () => _select(question, entry.$1),
          ),
      ];
    }
    return [
      const Padding(
        padding: EdgeInsets.all(16),
        child: Text('本题型不支持客观题作答，请在普通练习中训练。'),
      ),
    ];
  }

  void _showAnswerSheet(_ExamData data) {
    showModalBottomSheet<void>(
      context: context,
      builder: (context) => SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Row(
                children: [
                  Text('答题卡（已答 $_answeredCount/${data.questions.length}）',
                      style: Theme.of(context).textTheme.titleMedium),
                  const Spacer(),
                  TextButton(
                    onPressed: () => Navigator.of(context).pop(),
                    child: const Text('关闭'),
                  ),
                ],
              ),
              const SizedBox(height: 8),
              Wrap(
                spacing: 8,
                runSpacing: 8,
                children: [
                  for (var i = 0; i < data.questions.length; i++)
                    SizedBox(
                      width: 48,
                      child: OutlinedButton(
                        onPressed: () {
                          setState(() => _index = i);
                          Navigator.of(context).pop();
                        },
                        style: OutlinedButton.styleFrom(
                          backgroundColor: (_answers[data.questions[i].id] ??
                                  <String>{})
                                  .isNotEmpty
                              ? Theme.of(context).colorScheme.primaryContainer
                              : null,
                        ),
                        child: Text('${i + 1}'),
                      ),
                    ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }

  Future<void> _confirmSubmit(_ExamData data) async {
    final confirmed = await showDialog<bool>(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('交卷'),
        content: Text(
          '已作答 $_answeredCount / ${data.questions.length} 题，'
          '${_answeredCount < data.questions.length ? '有未作答题目将计为错误。' : '确定交卷吗？'}',
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(context).pop(false),
            child: const Text('再检查一下'),
          ),
          FilledButton(
            onPressed: () => Navigator.of(context).pop(true),
            child: const Text('确定交卷'),
          ),
        ],
      ),
    );
    if (confirmed == true) await _submit();
  }
}

class _ProgressHeader extends StatelessWidget {
  const _ProgressHeader({
    required this.index,
    required this.total,
    required this.answered,
    required this.onShowSheet,
  });

  final int index;
  final int total;
  final int answered;
  final VoidCallback onShowSheet;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Padding(
      padding: const EdgeInsets.fromLTRB(16, 8, 16, 0),
      child: Column(
        children: [
          Row(
            children: [
              Text('第 ${index + 1} / $total 题 · 已答 $answered',
                  style: theme.textTheme.bodySmall),
              const Spacer(),
              TextButton.icon(
                onPressed: onShowSheet,
                icon: const Icon(Icons.grid_view_outlined, size: 16),
                label: const Text('答题卡'),
              ),
            ],
          ),
          const SizedBox(height: 6),
          ClipRRect(
            borderRadius: BorderRadius.circular(4),
            child: LinearProgressIndicator(
              value: total == 0 ? 0 : (index + 1) / total,
              minHeight: 4,
            ),
          ),
        ],
      ),
    );
  }
}

class _OptionTile extends StatelessWidget {
  const _OptionTile({
    required this.option,
    required this.selected,
    required this.multiple,
    required this.onTap,
  });

  final QuestionOption option;
  final bool selected;
  final bool multiple;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Padding(
      padding: const EdgeInsets.only(bottom: 8),
      child: InkWell(
        borderRadius: BorderRadius.circular(12),
        onTap: onTap,
        child: Container(
          padding: const EdgeInsets.all(12),
          decoration: BoxDecoration(
            color: selected
                ? theme.colorScheme.primaryContainer.withValues(alpha: 0.5)
                : null,
            borderRadius: BorderRadius.circular(12),
            border: Border.all(
              color: selected
                  ? theme.colorScheme.primary
                  : theme.colorScheme.outlineVariant,
            ),
          ),
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Icon(
                multiple
                    ? (selected
                        ? Icons.check_box
                        : Icons.check_box_outline_blank)
                    : (selected
                        ? Icons.radio_button_checked
                        : Icons.radio_button_unchecked),
                size: 20,
                color: selected
                    ? theme.colorScheme.primary
                    : theme.colorScheme.onSurfaceVariant,
              ),
              const SizedBox(width: 10),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(option.key,
                        style: theme.textTheme.labelMedium
                            ?.copyWith(fontWeight: FontWeight.w700)),
                    const SizedBox(height: 2),
                    MarkdownView(data: option.text),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _BottomBar extends StatelessWidget {
  const _BottomBar({
    required this.index,
    required this.total,
    required this.submitting,
    required this.onPrevious,
    required this.onNext,
    required this.onSubmit,
  });

  final int index;
  final int total;
  final bool submitting;
  final VoidCallback onPrevious;
  final VoidCallback onNext;
  final VoidCallback onSubmit;

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Container(
        padding: const EdgeInsets.fromLTRB(16, 12, 16, 12),
        decoration: BoxDecoration(
          color: Theme.of(context).colorScheme.surface,
          border: Border(
            top: BorderSide(
              color: Theme.of(context).colorScheme.outlineVariant,
            ),
          ),
        ),
        child: Row(
          children: [
            OutlinedButton(
              onPressed: index == 0 ? null : onPrevious,
              child: const Text('上一题'),
            ),
            const SizedBox(width: 8),
            if (index < total - 1)
              Expanded(
                child: FilledButton(
                  onPressed: onNext,
                  child: const Text('下一题'),
                ),
              )
            else
              Expanded(
                child: FilledButton.icon(
                  onPressed: submitting ? null : onSubmit,
                  icon: submitting
                      ? const SizedBox(
                          width: 16,
                          height: 16,
                          child: CircularProgressIndicator(strokeWidth: 2),
                        )
                      : const Icon(Icons.check),
                  label: Text(submitting ? '交卷中…' : '交卷'),
                ),
              ),
          ],
        ),
      ),
    );
  }
}

class _ReportView extends StatelessWidget {
  const _ReportView({required this.report, required this.onExit});

  final ExamReport report;
  final VoidCallback onExit;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final accuracy = (report.accuracy * 100).round();
    final minutes = report.durationSeconds ~/ 60;

    return Scaffold(
      appBar: AppBar(
        title: const Text('考试分析报告'),
        automaticallyImplyLeading: false,
        actions: [
          IconButton(
            tooltip: '完成',
            icon: const Icon(Icons.check),
            onPressed: onExit,
          ),
        ],
      ),
      body: ListView(
        padding: const EdgeInsets.only(bottom: 24),
        children: [
          Padding(
            padding: const EdgeInsets.all(16),
            child: Card(
              color: theme.colorScheme.primaryContainer.withValues(alpha: 0.5),
              child: Padding(
                padding: const EdgeInsets.all(24),
                child: Column(
                  children: [
                    Icon(Icons.emoji_events_outlined,
                        size: 48, color: theme.colorScheme.primary),
                    const SizedBox(height: 12),
                    Text(report.title, style: theme.textTheme.titleLarge),
                    const SizedBox(height: 16),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                      children: [
                        _Metric(label: '得分', value: '$accuracy%'),
                        _Metric(label: '正确', value: '${report.correct}'),
                        _Metric(label: '错误', value: '${report.wrong}'),
                        _Metric(label: '用时', value: '$minutes 分'),
                      ],
                    ),
                  ],
                ),
              ),
            ),
          ),
          const SectionHeader(
            title: '薄弱知识点',
            subtitle: '按正确率升序排列，优先复习靠前的知识点',
          ),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16),
            child: Card(
              child: Column(
                children: [
                  for (final point in report.weakestPoints.take(10))
                    ListTile(
                      dense: true,
                      title: Text(point.point),
                      trailing: Text(
                        '${point.correct}/${point.total} · '
                        '${(point.correct / point.total * 100).round()}%',
                        style: theme.textTheme.bodySmall,
                      ),
                    ),
                ],
              ),
            ),
          ),
          const SectionHeader(title: '逐题回顾'),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16),
            child: Card(
              child: Column(
                children: [
                  for (var i = 0; i < report.answers.length; i++)
                    ListTile(
                      dense: true,
                      leading: CircleAvatar(
                        radius: 14,
                        backgroundColor: report.answers[i].isCorrect
                            ? theme.colorScheme.primaryContainer
                            : theme.colorScheme.errorContainer,
                        child: Icon(
                          report.answers[i].isCorrect ? Icons.check : Icons.close,
                          size: 14,
                        ),
                      ),
                      title: Text('第 ${i + 1} 题 · ${report.answers[i].title}',
                          maxLines: 2, overflow: TextOverflow.ellipsis),
                      subtitle: Text(
                        '你的答案：${report.answers[i].selected.isEmpty ? '未作答' : report.answers[i].selected.join('、')}'
                        '　正确答案：${report.answers[i].correctKeys.join('、')}',
                        style: theme.textTheme.bodySmall,
                      ),
                    ),
                ],
              ),
            ),
          ),
        ],
      ),
      bottomNavigationBar: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: FilledButton(
            onPressed: onExit,
            child: const Text('完成'),
          ),
        ),
      ),
    );
  }
}

class _Metric extends StatelessWidget {
  const _Metric({required this.label, required this.value});

  final String label;
  final String value;

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Text(
          value,
          style: Theme.of(context)
              .textTheme
              .titleLarge
              ?.copyWith(fontWeight: FontWeight.w700),
        ),
        const SizedBox(height: 2),
        Text(label, style: Theme.of(context).textTheme.bodySmall),
      ],
    );
  }
}
