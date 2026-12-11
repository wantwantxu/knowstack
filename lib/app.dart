import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';

import 'application/providers/core_providers.dart';
import 'application/providers/settings_provider.dart';
import 'core/router/app_router.dart';
import 'core/theme/app_theme.dart';

class KnowStackApp extends ConsumerWidget {
  const KnowStackApp({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final settings = ref.watch(settingsProvider);
    final bootstrap = ref.watch(bootstrapProvider);
    final router = ref.watch(routerProvider);

    // 始终挂载 Router，避免 bootstrap 完成后整树替换导致 #/tech 深链空白。
    return MaterialApp.router(
      title: 'KnowStack',
      debugShowCheckedModeBanner: false,
      theme: AppTheme.light(),
      darkTheme: AppTheme.dark(),
      themeMode: settings.themeMode,
      routerConfig: router,
      builder: (context, child) {
        final content = child ?? const SizedBox.shrink();
        return bootstrap.when(
          data: (_) => content,
          loading: () => Stack(
            fit: StackFit.expand,
            children: [
              content,
              const ColoredBox(
                color: Color(0xCC0E1211),
                child: _BootstrapScaffold(message: '正在准备题库…'),
              ),
            ],
          ),
          error: (error, _) => _BootstrapScaffold(
            message: '题库初始化失败：$error',
            onRetry: () => ref.invalidate(bootstrapProvider),
          ),
        );
      },
    );
  }
}

class _BootstrapScaffold extends StatelessWidget {
  const _BootstrapScaffold({required this.message, this.onRetry});

  final String message;
  final VoidCallback? onRetry;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Material(
      color: theme.scaffoldBackgroundColor,
      child: Center(
        child: Padding(
          padding: const EdgeInsets.all(32),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              if (onRetry == null) const CircularProgressIndicator(),
              const SizedBox(height: 16),
              Text(
                message,
                textAlign: TextAlign.center,
                style: theme.textTheme.bodyMedium,
              ),
              if (onRetry != null) ...[
                const SizedBox(height: 16),
                FilledButton(onPressed: onRetry, child: const Text('重试')),
              ],
            ],
          ),
        ),
      ),
    );
  }
}
