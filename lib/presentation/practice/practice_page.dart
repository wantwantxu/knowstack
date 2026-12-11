import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

import '../../application/models/navigation_args.dart';
import '../../application/providers/core_providers.dart';
import '../../application/providers/study_providers.dart';
import '../../domain/entities/enums.dart';
import '../../domain/entities/question.dart';
import '../../domain/entities/study.dart';
import '../../domain/repositories/question_repository.dart';
import '../widgets/async_value_view.dart';
import '../widgets/common_widgets.dart';
import '../widgets/markdown_view.dart';

class _Session {
  _Session({
    required this.questions,
    required this.progress,
    required this.sessionId,
  });

  final List<Question> questions;
  final Map<String, QuestionProgress> progress;
  final int? sessionId;
}

class PracticePage extends ConsumerStatefulWidget {
  const PracticePage({super.key, required this.request});

  final PracticeRequest request;

  @override
  ConsumerState<PracticePage> createState() => _PracticePageState();
}

class _PracticePageState extends ConsumerState<PracticePage> {
  late final Future<_Session> _future;
  _Session? _session;

  int _index = 0;
  final Set<String> _selected = {};
  bool _revealed = false;
  bool _answered = false;
  bool _detailed = false;
  int _keyPointsShown = 0;
  int _correctCount = 0;
  int _answeredCount = 0;
  bool _finished = false;
  DateTime _questionStartedAt = DateTime.now();
  final List<String> _touchedIds = [];

  @override
  void initState() {
    super.initState();
    _future = _load();
  }

  Future<_Session> _load() async {
    final questions = await ref
        .read(questionRepositoryProvider)
        .query(widget.request.query);
    final filtered = switch (widget.request.mode) {
      StudyMode.recall =>
        questions.where((q) => !q.questionType.isChoice).toList(),
      StudyMode.choice =>
        questions.where((q) => q.questionType.isChoice).toList(),
      _ => questions,
    };

    final study = ref.read(studyRepositoryProvider);
    final progress = await study.progressOfAll([for (final q in filtered) q.id]);
    final sessionId = filtered.isEmpty
        ? null
        : await study.startSession(
            mode: widget.request.mode,
            scope: widget.request.query.categoryId ??
                widget.request.query.module?.name ??
                'all',
            title: widget.request.title,
          );

    final session = _Session(
      questions: filtered,
      progress: progress,
      sessionId: sessionId,
    );
    _session = session;
    return session;
  }

  Question? get _currentQuestion {
    final session = _session;
    if (session == null || session.questions.isEmpty || _finished) return null;
    return session.questions[_index];
  }

  Future<void> _toggleFavorite() async {
    final question = _currentQuestion;
    final session = _session;
    if (question == null || session == null) return;

    final current = session.progress[question.id] ??
        QuestionProgress(questionId: question.id);
    final updated = current.copyWith(isFavorite: !current.isFavorite);
    await ref.read(studyRepositoryProvider).saveProgress(updated);
    ref.invalidate(questionProgressProvider(question.id));
    if (mounted) {
      setState(() => session.progress[question.id] = updated);
    }
  }

  @override
  Widget build(BuildContext context) {
    final question = _currentQuestion;
    final isFavorite =
        question == null ? false : (_session!.progress[question.id]?.isFavorite ?? false);

    return Scaffold(
      appBar: AppBar(
        title: Text(widget.request.title),
        actions: [
          if (question != null)
            IconButton(
              tooltip: isFavorite ? '取消收藏' : '收藏',
              icon: Icon(isFavorite ? Icons.bookmark : Icons.bookmark_border),
              onPressed: _toggleFavorite,
            ),
          IconButton(
            tooltip: '结束练习',
            icon: const Icon(Icons.close),
            onPressed: () => _finishAndLeave(),
          ),
        ],
      ),
      body: FutureBuilder<_Session>(
        future: _future,
        builder: (context, snapshot) {
          if (snapshot.hasError) {
            return ErrorView(message: '${snapshot.error}');
          }
          if (!snapshot.hasData) {
            return const Center(child: CircularProgressIndicator());
          }
          final session = snapshot.data!;
          if (session.questions.isEmpty) {
            return const EmptyState(
              icon: Icons.inbox_outlined,
              title: '没有可练习的题目',
              description: '请返回重新选择范围',
            );
          }
          if (_finished) {
            return _SummaryView(
              total: _answeredCount,
              correct: _correctCount,
              onRestart: () => setState(() {
                _index = 0;
                _answeredCount = 0;
                _correctCount = 0;
                _finished = false;
                _resetQuestion();
              }),
            );
          }

          final question = session.questions[_index];
          return Column(
            children: [
              _ProgressHeader(
                index: _index,
                total: session.questions.length,
              ),
              Expanded(
                child: ListView(
                  padding: const EdgeInsets.fromLTRB(16, 12, 16, 24),
                  children: [
                    _QuestionBody(
                      question: question,
                      selected: _selected,
                      answered: _answered,
                      revealed: _revealed,
                      detailed: _detailed,
                      keyPointsShown: _keyPointsShown,
                      onToggleOption: (key) => _toggleOption(question, key),
                      onShowNextKeyPoint: () => setState(() {
                        if (_keyPointsShown < question.keyPoints.length) {
                          _keyPointsShown++;
                        }
                      }),
                      onToggleDetailed: () =>
                          setState(() => _detailed = !_detailed),
                    ),
                  ],
                ),
              ),
              _BottomBar(
                question: question,
                revealed: _revealed,
                answered: _answered,
                canSubmit: _selected.isNotEmpty,
                onReveal: () => setState(() => _revealed = true),
                onSubmit: () => _submitChoice(session, question),
                onMastery: (level) => _recordRecall(session, question, level),
                onNext: _next,
              ),
            ],
          );
        },
      ),
    );
  }

  void _resetQuestion() {
    _selected.clear();
    _revealed = false;
    _answered = false;
    _detailed = false;
    _keyPointsShown = 0;
    _questionStartedAt = DateTime.now();
  }

  void _toggleOption(Question question, String key) {
    if (_answered) return;
    setState(() {
      if (question.questionType == QuestionType.multiple) {
        if (!_selected.remove(key)) _selected.add(key);
      } else {
        _selected
          ..clear()
          ..add(key);
      }
    });
  }

  int _elapsedSeconds() =>
      DateTime.now().difference(_questionStartedAt).inSeconds;

  Future<void> _recordRecall(
    _Session session,
    Question question,
    MasteryLevel level,
  ) async {
    final study = ref.read(studyRepositoryProvider);
    final current = session.progress[question.id] ??
        QuestionProgress(questionId: question.id);
    final updated =
        ref.read(spacedRepetitionProvider).review(current, level);

    await study.saveProgress(updated);
    await study.recordStudy(
      questionId: question.id,
      mode: StudyMode.recall,
      durationSeconds: _elapsedSeconds(),
      sessionId: session.sessionId,
    );

    setState(() {
      session.progress[question.id] = updated;
      _answeredCount++;
      _touchedIds.add(question.id);
    });
    _next();
  }

  Future<void> _submitChoice(_Session session, Question question) async {
    if (_answered || _selected.isEmpty) return;
    final correctKeys = question.answer.normalizedKeys.toSet();
    final isCorrect =
        _selected.length == correctKeys.length &&
        _selected.containsAll(correctKeys);

    final study = ref.read(studyRepositoryProvider);
    final current = session.progress[question.id] ??
        QuestionProgress(questionId: question.id);
    final updated = ref
        .read(spacedRepetitionProvider)
        .recordChoice(current, isCorrect: isCorrect);

    await study.saveProgress(updated);
    await study.recordStudy(
      questionId: question.id,
      mode: StudyMode.choice,
      durationSeconds: _elapsedSeconds(),
      isCorrect: isCorrect,
      selectedKeys: _selected.toList(),
      sessionId: session.sessionId,
    );

    setState(() {
      session.progress[question.id] = updated;
      _answered = true;
      _answeredCount++;
      if (isCorrect) _correctCount++;
      _touchedIds.add(question.id);
    });
  }

  void _next() {
    final session = _session;
    if (session == null) return;
    if (_index + 1 >= session.questions.length) {
      _finish();
      return;
    }
    setState(() {
      _index++;
      _resetQuestion();
    });
  }

  Future<void> _finish() async {
    final session = _session;
    if (session?.sessionId != null) {
      await ref.read(studyRepositoryProvider).endSession(
            session!.sessionId!,
            totalQuestions: _answeredCount,
            correctCount: _correctCount,
          );
    }
    for (final id in _touchedIds) {
      ref.invalidate(questionProgressProvider(id));
    }
    ref.invalidate(statsProvider);
    ref.invalidate(recentSessionsProvider);
    if (mounted) setState(() => _finished = true);
  }

  Future<void> _finishAndLeave() async {
    await _finish();
    if (mounted) context.pop();
  }
}

class _ProgressHeader extends StatelessWidget {
  const _ProgressHeader({required this.index, required this.total});

  final int index;
  final int total;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Padding(
      padding: const EdgeInsets.fromLTRB(16, 8, 16, 0),
      child: Column(
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text('第 ${index + 1} / $total 题', style: theme.textTheme.bodySmall),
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

class _QuestionBody extends StatelessWidget {
  const _QuestionBody({
    required this.question,
    required this.selected,
    required this.answered,
    required this.revealed,
    required this.detailed,
    required this.keyPointsShown,
    required this.onToggleOption,
    required this.onShowNextKeyPoint,
    required this.onToggleDetailed,
  });

  final Question question;
  final Set<String> selected;
  final bool answered;
  final bool revealed;
  final bool detailed;
  final int keyPointsShown;
  final ValueChanged<String> onToggleOption;
  final VoidCallback onShowNextKeyPoint;
  final VoidCallback onToggleDetailed;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final showAnswer = revealed || answered;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          question.title,
          style: theme.textTheme.titleMedium?.copyWith(
            fontWeight: FontWeight.w700,
          ),
        ),
        const SizedBox(height: 8),
        QuestionMetaRow(question: question),
        const SizedBox(height: 12),
        if (question.scenarioBackground != null) ...[
          _Block(
            title: '项目背景',
            child: MarkdownView(data: question.scenarioBackground!),
          ),
          const SizedBox(height: 12),
        ],
        Card(
          child: Padding(
            padding: const EdgeInsets.all(16),
            child: MarkdownView(data: question.question),
          ),
        ),
        if (question.questionType.isChoice) ...[
          const SizedBox(height: 12),
          for (final option in question.options)
            _OptionTile(
              option: option,
              selected: selected.contains(option.key),
              answered: answered,
              isCorrect:
                  question.answer.normalizedKeys.contains(option.key),
              multiple: question.questionType == QuestionType.multiple,
              onTap: () => onToggleOption(option.key),
            ),
          if (question.options.isEmpty &&
              question.questionType == QuestionType.judge) ...[
            for (final entry in const [('true', '正确'), ('false', '错误')])
              _OptionTile(
                option: QuestionOption(key: entry.$1, text: entry.$2),
                selected: selected.contains(entry.$1),
                answered: answered,
                isCorrect:
                    question.answer.normalizedKeys.contains(entry.$1),
                multiple: false,
                onTap: () => onToggleOption(entry.$1),
              ),
          ],
        ],
        if (showAnswer) ...[
          const SizedBox(height: 16),
          _AnswerSection(
            question: question,
            detailed: detailed,
            keyPointsShown: keyPointsShown,
            onShowNextKeyPoint: onShowNextKeyPoint,
            onToggleDetailed: onToggleDetailed,
          ),
        ],
      ],
    );
  }
}

class _OptionTile extends StatelessWidget {
  const _OptionTile({
    required this.option,
    required this.selected,
    required this.answered,
    required this.isCorrect,
    required this.multiple,
    required this.onTap,
  });

  final QuestionOption option;
  final bool selected;
  final bool answered;
  final bool isCorrect;
  final bool multiple;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    Color? borderColor;
    Color? fillColor;
    if (answered) {
      if (isCorrect) {
        borderColor = theme.colorScheme.primary;
        fillColor = theme.colorScheme.primaryContainer.withValues(alpha: 0.5);
      } else if (selected) {
        borderColor = theme.colorScheme.error;
        fillColor = theme.colorScheme.errorContainer.withValues(alpha: 0.5);
      }
    } else if (selected) {
      borderColor = theme.colorScheme.primary;
      fillColor = theme.colorScheme.primaryContainer.withValues(alpha: 0.4);
    }

    return Padding(
      padding: const EdgeInsets.only(bottom: 8),
      child: InkWell(
        borderRadius: BorderRadius.circular(12),
        onTap: answered ? null : onTap,
        child: Container(
          padding: const EdgeInsets.all(12),
          decoration: BoxDecoration(
            color: fillColor,
            borderRadius: BorderRadius.circular(12),
            border: Border.all(
              color: borderColor ?? theme.colorScheme.outlineVariant,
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
                color: borderColor ?? theme.colorScheme.onSurfaceVariant,
              ),
              const SizedBox(width: 10),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      option.key,
                      style: theme.textTheme.labelMedium?.copyWith(
                        fontWeight: FontWeight.w700,
                      ),
                    ),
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

class _AnswerSection extends ConsumerWidget {
  const _AnswerSection({
    required this.question,
    required this.detailed,
    required this.keyPointsShown,
    required this.onShowNextKeyPoint,
    required this.onToggleDetailed,
  });

  final Question question;
  final bool detailed;
  final int keyPointsShown;
  final VoidCallback onShowNextKeyPoint;
  final VoidCallback onToggleDetailed;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final theme = Theme.of(context);
    final answerText = question.questionType.isChoice
        ? '正确答案：${question.answer.normalizedKeys.join('、')}'
        : question.answer.text ?? '';

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          children: [
            Icon(Icons.lightbulb_outline,
                size: 18, color: theme.colorScheme.primary),
            const SizedBox(width: 6),
            Text(
              '参考答案',
              style: theme.textTheme.titleSmall?.copyWith(
                fontWeight: FontWeight.w700,
              ),
            ),
            const Spacer(),
            TextButton.icon(
              onPressed: onToggleDetailed,
              icon: Icon(
                detailed ? Icons.unfold_less : Icons.unfold_more,
                size: 18,
              ),
              label: Text(detailed ? '精简答案' : '详细答案'),
            ),
          ],
        ),
        if (question.keyPoints.isNotEmpty) ...[
          const SizedBox(height: 4),
          Wrap(
            spacing: 6,
            runSpacing: 6,
            children: [
              for (final point in question.keyPoints.take(keyPointsShown))
                Chip(
                  label: Text(point),
                  visualDensity: VisualDensity.compact,
                ),
            ],
          ),
          if (keyPointsShown < question.keyPoints.length)
            TextButton.icon(
              onPressed: onShowNextKeyPoint,
              icon: const Icon(Icons.add, size: 16),
              label: Text('展开下一个关键词（$keyPointsShown/${question.keyPoints.length}）'),
            ),
          const SizedBox(height: 8),
        ],
        Card(
          child: Padding(
            padding: const EdgeInsets.all(16),
            child: question.questionType.isChoice
                ? Text(
                    answerText,
                    style: theme.textTheme.titleSmall?.copyWith(
                      color: theme.colorScheme.primary,
                      fontWeight: FontWeight.w700,
                    ),
                  )
                : MarkdownView(data: answerText),
          ),
        ),
        if (question.mnemonic != null && question.mnemonic!.isNotEmpty) ...[
          const SizedBox(height: 12),
          _Block(
            title: '记忆口诀',
            child: MarkdownView(data: question.mnemonic!),
          ),
        ],
        if (question.relatedQuestions.isNotEmpty) ...[
          const SizedBox(height: 12),
          _RelatedFollowUps(ids: question.relatedQuestions),
        ],
        if (question.recommendedSolution != null) ...[
          const SizedBox(height: 12),
          _Block(
            title: '推荐处理方案',
            child: MarkdownView(data: question.recommendedSolution!),
          ),
        ],
        if (detailed) ...[
          if (question.theoryReference != null) ...[
            const SizedBox(height: 12),
            _Block(
              title: '理论依据',
              child: MarkdownView(data: question.theoryReference!),
            ),
          ],
          if (question.riskAnalysis != null) ...[
            const SizedBox(height: 12),
            _Block(
              title: '风险分析',
              child: MarkdownView(data: question.riskAnalysis!),
            ),
          ],
          if (question.practicalTips != null) ...[
            const SizedBox(height: 12),
            _Block(
              title: '复盘与实操建议',
              child: MarkdownView(data: question.practicalTips!),
            ),
          ],
          if (question.analysis != null) ...[
            const SizedBox(height: 12),
            _Block(
              title: '解析',
              child: MarkdownView(data: question.analysis!),
            ),
          ],
          if (question.interviewAnswer != null) ...[
            const SizedBox(height: 12),
            _Block(
              title: '面试回答话术',
              child: MarkdownView(data: question.interviewAnswer!),
            ),
          ],
          if (question.code != null && question.code!.isNotEmpty) ...[
            const SizedBox(height: 12),
            _Block(
              title: '代码示例',
              child: MarkdownView(data: question.code!),
            ),
          ],
        ],
        SourceFooter(question: question),
      ],
    );
  }
}

class _Block extends StatelessWidget {
  const _Block({required this.title, required this.child});

  final String title;
  final Widget child;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          title,
          style: theme.textTheme.labelLarge?.copyWith(
            color: theme.colorScheme.onSurfaceVariant,
          ),
        ),
        const SizedBox(height: 6),
        Card(
          child: Padding(
            padding: const EdgeInsets.all(16),
            child: child,
          ),
        ),
      ],
    );
  }
}

class _BottomBar extends StatelessWidget {
  const _BottomBar({
    required this.question,
    required this.revealed,
    required this.answered,
    required this.canSubmit,
    required this.onReveal,
    required this.onSubmit,
    required this.onMastery,
    required this.onNext,
  });

  final Question question;
  final bool revealed;
  final bool answered;
  final bool canSubmit;
  final VoidCallback onReveal;
  final VoidCallback onSubmit;
  final ValueChanged<MasteryLevel> onMastery;
  final VoidCallback onNext;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final isChoice = question.questionType.isChoice;

    return SafeArea(
      child: Container(
        padding: const EdgeInsets.fromLTRB(16, 12, 16, 12),
        decoration: BoxDecoration(
          color: theme.colorScheme.surface,
          border: Border(top: BorderSide(color: theme.colorScheme.outlineVariant)),
        ),
        child: isChoice
            ? (answered
                  ? SizedBox(
                      width: double.infinity,
                      child: FilledButton(
                        onPressed: onNext,
                        child: const Text('下一题'),
                      ),
                    )
                  : SizedBox(
                      width: double.infinity,
                      child: FilledButton(
                        onPressed: canSubmit ? onSubmit : null,
                        child: const Text('提交答案'),
                      ),
                    ))
            : (revealed
                  ? Column(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Text(
                          '这道题你掌握得怎么样？',
                          style: theme.textTheme.bodySmall?.copyWith(
                            color: theme.colorScheme.onSurfaceVariant,
                          ),
                        ),
                        const SizedBox(height: 8),
                        Row(
                          children: [
                            for (final level in MasteryLevel.values.reversed)
                              Expanded(
                                child: Padding(
                                  padding: const EdgeInsets.symmetric(
                                    horizontal: 3,
                                  ),
                                  child: OutlinedButton(
                                    onPressed: () => onMastery(level),
                                    style: OutlinedButton.styleFrom(
                                      padding: const EdgeInsets.symmetric(
                                        vertical: 10,
                                      ),
                                    ),
                                    child: Text(
                                      level.label,
                                      style: theme.textTheme.labelMedium,
                                    ),
                                  ),
                                ),
                              ),
                          ],
                        ),
                      ],
                    )
                  : SizedBox(
                      width: double.infinity,
                      child: FilledButton.icon(
                        onPressed: onReveal,
                        icon: const Icon(Icons.visibility_outlined, size: 18),
                        label: const Text('显示答案'),
                      ),
                    )),
      ),
    );
  }
}

class _SummaryView extends StatelessWidget {
  const _SummaryView({
    required this.total,
    required this.correct,
    required this.onRestart,
  });

  final int total;
  final int correct;
  final VoidCallback onRestart;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final accuracy = total == 0 ? 0 : (correct / total * 100).round();

    return Center(
      child: Padding(
        padding: const EdgeInsets.all(24),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(Icons.celebration_outlined,
                size: 48, color: theme.colorScheme.primary),
            const SizedBox(height: 12),
            Text('练习完成', style: theme.textTheme.titleLarge),
            const SizedBox(height: 8),
            Text(
              '共练习 $total 题'
              '${total == 0 ? '' : ' · 正确率 $accuracy%'}',
              style: theme.textTheme.bodyMedium,
            ),
            const SizedBox(height: 24),
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                OutlinedButton(
                  onPressed: () => context.pop(),
                  child: const Text('返回'),
                ),
                const SizedBox(width: 12),
                FilledButton(
                  onPressed: onRestart,
                  child: const Text('再来一组'),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}

class _RelatedFollowUps extends ConsumerWidget {
  const _RelatedFollowUps({required this.ids});

  final List<String> ids;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final theme = Theme.of(context);
    return FutureBuilder<List<Question>>(
      future: ref.read(questionRepositoryProvider).byIds(ids),
      builder: (context, snapshot) {
        final related = snapshot.data ?? const <Question>[];
        final byId = {for (final q in related) q.id: q};
        return _Block(
          title: '追问链 · 由浅入深',
          child: Column(
            children: [
              for (var i = 0; i < ids.length; i++)
                Padding(
                  padding: EdgeInsets.only(bottom: i == ids.length - 1 ? 0 : 8),
                  child: Material(
                    color: theme.colorScheme.primaryContainer.withValues(
                      alpha: 0.35,
                    ),
                    borderRadius: BorderRadius.circular(12),
                    child: InkWell(
                      borderRadius: BorderRadius.circular(12),
                      onTap: () {
                        final q = byId[ids[i]];
                        context.push(
                          '/practice',
                          extra: PracticeRequest(
                            mode: StudyMode.scenario,
                            title: q?.title ?? '关联追问',
                            query: QuestionQuery(ids: [ids[i]], limit: 1),
                          ),
                        );
                      },
                      child: Padding(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 12,
                          vertical: 10,
                        ),
                        child: Row(
                          children: [
                            CircleAvatar(
                              radius: 12,
                              backgroundColor: theme.colorScheme.primary,
                              foregroundColor: theme.colorScheme.onPrimary,
                              child: Text(
                                '${i + 1}',
                                style: const TextStyle(
                                  fontSize: 11,
                                  fontWeight: FontWeight.w700,
                                ),
                              ),
                            ),
                            const SizedBox(width: 10),
                            Expanded(
                              child: Text(
                                byId[ids[i]]?.title ?? ids[i],
                                style: theme.textTheme.bodyMedium?.copyWith(
                                  fontWeight: FontWeight.w600,
                                ),
                              ),
                            ),
                            Icon(
                              Icons.arrow_forward_ios,
                              size: 14,
                              color: theme.colorScheme.onSurfaceVariant,
                            ),
                          ],
                        ),
                      ),
                    ),
                  ),
                ),
            ],
          ),
        );
      },
    );
  }
}
