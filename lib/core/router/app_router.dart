import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

import '../../application/models/navigation_args.dart';
import '../../domain/entities/exam.dart';
import '../../presentation/exam/exam_setup_page.dart';
import '../../presentation/exam/exam_take_page.dart';
import '../../presentation/home/home_page.dart';
import '../../presentation/pm/pm_calculators_page.dart';
import '../../presentation/pm/pm_home_page.dart';
import '../../presentation/pm/pm_templates_page.dart';
import '../../presentation/practice/practice_page.dart';
import '../../presentation/practice/practice_setup_page.dart';
import '../../presentation/profile/profile_page.dart';
import '../../presentation/settings/backup_page.dart';
import '../../presentation/question_bank/question_bank_manage_page.dart';
import '../../presentation/question_list/question_list_page.dart';
import '../../presentation/search/search_page.dart';
import '../../presentation/shell/app_shell.dart';
import '../../presentation/study/study_center_page.dart';
import '../../presentation/tech/tech_bank_page.dart';
import '../../presentation/widgets/async_value_view.dart';

final routerProvider = Provider<GoRouter>((ref) {
  final rootNavigatorKey = GlobalKey<NavigatorState>();

  return GoRouter(
    navigatorKey: rootNavigatorKey,
    initialLocation: '/',
    routes: [
      StatefulShellRoute.indexedStack(
        builder: (context, state, navigationShell) =>
            AppShell(navigationShell: navigationShell),
        branches: [
          StatefulShellBranch(
            routes: [
              GoRoute(
                path: '/',
                builder: (context, state) => const HomePage(),
              ),
            ],
          ),
          StatefulShellBranch(
            preload: true,
            routes: [
              GoRoute(
                path: '/tech',
                builder: (context, state) => const TechBankPage(),
              ),
            ],
          ),
          StatefulShellBranch(
            routes: [
              GoRoute(
                path: '/pm',
                builder: (context, state) => const PmHomePage(),
              ),
            ],
          ),
          StatefulShellBranch(
            routes: [
              GoRoute(
                path: '/study',
                builder: (context, state) => const StudyCenterPage(),
              ),
            ],
          ),
          StatefulShellBranch(
            routes: [
              GoRoute(
                path: '/profile',
                builder: (context, state) => const ProfilePage(),
              ),
            ],
          ),
        ],
      ),
      GoRoute(
        path: '/questions',
        parentNavigatorKey: rootNavigatorKey,
        builder: (context, state) {
          final args = state.extra;
          if (args is! QuestionListArgs) {
            return const _MissingArgsPage();
          }
          return QuestionListPage(args: args);
        },
      ),
      GoRoute(
        path: '/practice/setup',
        parentNavigatorKey: rootNavigatorKey,
        builder: (context, state) => const PracticeSetupPage(),
      ),
      GoRoute(
        path: '/practice',
        parentNavigatorKey: rootNavigatorKey,
        builder: (context, state) {
          final request = state.extra;
          if (request is! PracticeRequest) {
            return const _MissingArgsPage();
          }
          return PracticePage(request: request);
        },
      ),
      GoRoute(
        path: '/search',
        parentNavigatorKey: rootNavigatorKey,
        builder: (context, state) => const SearchPage(),
      ),
      GoRoute(
        path: '/import',
        parentNavigatorKey: rootNavigatorKey,
        builder: (context, state) => const QuestionBankManagePage(),
      ),
      GoRoute(
        path: '/pm/calculators',
        parentNavigatorKey: rootNavigatorKey,
        builder: (context, state) => const PmCalculatorsPage(),
      ),
      GoRoute(
        path: '/pm/templates',
        parentNavigatorKey: rootNavigatorKey,
        builder: (context, state) => const PmTemplatesPage(),
      ),
      GoRoute(
        path: '/exam/setup',
        parentNavigatorKey: rootNavigatorKey,
        builder: (context, state) => const ExamSetupPage(),
      ),
      GoRoute(
        path: '/exam/take',
        parentNavigatorKey: rootNavigatorKey,
        builder: (context, state) {
          final config = state.extra;
          if (config is! ExamConfig) return const _MissingArgsPage();
          return ExamTakePage(config: config);
        },
      ),
      GoRoute(
        path: '/backup',
        parentNavigatorKey: rootNavigatorKey,
        builder: (context, state) => const BackupPage(),
      ),
    ],
  );
});

class _MissingArgsPage extends StatelessWidget {
  const _MissingArgsPage();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(),
      body: EmptyState(
        icon: Icons.link_off,
        title: '页面参数缺失',
        description: '请从题库或首页重新进入',
        action: FilledButton(
          onPressed: () => context.go('/'),
          child: const Text('返回首页'),
        ),
      ),
    );
  }
}
