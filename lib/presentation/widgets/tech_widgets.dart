import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';

import '../../application/providers/settings_provider.dart';
import '../../core/theme/app_theme.dart';

/// 科技风网格背景画布。
class TechCanvas extends StatelessWidget {
  const TechCanvas({super.key, required this.child});

  final Widget child;

  @override
  Widget build(BuildContext context) {
    final isLight = Theme.of(context).brightness == Brightness.light;
    return SizedBox.expand(
      child: DecoratedBox(
        decoration: AppTheme.canvasDecoration(context),
        child: CustomPaint(
          painter: _TechGridPainter(isLight: isLight),
          // 宽屏（H5 / 平板）下将内容居中限宽，避免按手机宽度设计的布局被拉伸。
          child: Center(
            child: ConstrainedBox(
              constraints: const BoxConstraints(maxWidth: 720),
              child: child,
            ),
          ),
        ),
      ),
    );
  }
}

class _TechGridPainter extends CustomPainter {
  _TechGridPainter({required this.isLight});

  final bool isLight;

  @override
  void paint(Canvas canvas, Size size) {
    // 精细点阵：比实线网格更克制、更有呼吸感。
    final dotPaint = Paint()
      ..color = AppTheme.neon.withValues(alpha: isLight ? 0.10 : 0.14)
      ..style = PaintingStyle.fill;
    const step = 24.0;
    for (double x = step / 2; x < size.width; x += step) {
      for (double y = step / 2; y < size.height; y += step) {
        canvas.drawCircle(Offset(x, y), 0.9, dotPaint);
      }
    }

    // 顶部单色霓虹光晕：极淡，仅营造空间纵深。
    final glow = Paint()
      ..shader = RadialGradient(
        center: const Alignment(-0.2, -1.0),
        radius: 0.9,
        colors: [
          AppTheme.neon.withValues(alpha: isLight ? 0.10 : 0.14),
          Colors.transparent,
        ],
      ).createShader(Offset.zero & size);
    canvas.drawRect(Offset.zero & size, glow);
  }

  @override
  bool shouldRepaint(covariant _TechGridPainter oldDelegate) =>
      oldDelegate.isLight != isLight;
}

/// 科技面板：克制描边 + 极细霓虹左标，专业而不张扬。
class TechPanel extends StatelessWidget {
  const TechPanel({
    super.key,
    required this.child,
    this.padding = const EdgeInsets.all(16),
    this.accent,
    this.onTap,
  });

  final Widget child;
  final EdgeInsetsGeometry padding;
  final Color? accent;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final isLight = theme.brightness == Brightness.light;
    final line = accent ?? theme.colorScheme.primary;

    final panel = DecoratedBox(
      decoration: BoxDecoration(
        color: isLight
            ? Colors.white.withValues(alpha: 0.95)
            : theme.colorScheme.surfaceContainerLow,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(
          color: isLight
              ? theme.colorScheme.outlineVariant
              : AppTheme.neon.withValues(alpha: 0.13),
        ),
        boxShadow: isLight
            ? [
                BoxShadow(
                  color: Colors.black.withValues(alpha: 0.04),
                  blurRadius: 14,
                  offset: const Offset(0, 6),
                ),
              ]
            : null,
      ),
      child: ClipRRect(
        borderRadius: BorderRadius.circular(12),
        child: Stack(
          children: [
            Positioned(
              left: 0,
              top: 12,
              bottom: 12,
              child: Container(width: 2, color: line),
            ),
            Padding(padding: padding, child: child),
          ],
        ),
      ),
    );

    if (onTap == null) return panel;
    return Material(
      color: Colors.transparent,
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(12),
        child: panel,
      ),
    );
  }
}

/// 明/暗快速切换。
class ThemeModeToggle extends ConsumerWidget {
  const ThemeModeToggle({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final theme = Theme.of(context);
    ref.watch(settingsProvider).themeMode;
    final isDark = theme.brightness == Brightness.dark;

    return IconButton(
      tooltip: isDark ? '切换明亮模式' : '切换暗色模式',
      onPressed: () {
        final next = isDark ? ThemeMode.light : ThemeMode.dark;
        ref.read(settingsProvider.notifier).setThemeMode(next);
      },
      icon: Icon(
        isDark ? Icons.light_mode_outlined : Icons.dark_mode_outlined,
        color: theme.colorScheme.tertiary,
      ),
    );
  }
}

/// 设置页用的三段式主题切换。
class ThemeModeSegment extends ConsumerWidget {
  const ThemeModeSegment({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final theme = Theme.of(context);
    final current = ref.watch(settingsProvider).themeMode;

    Widget chip(ThemeMode mode, String label, IconData icon) {
      final selected = current == mode;
      return Expanded(
        child: InkWell(
          onTap: () =>
              ref.read(settingsProvider.notifier).setThemeMode(mode),
          borderRadius: BorderRadius.circular(10),
          child: AnimatedContainer(
            duration: const Duration(milliseconds: 180),
            padding: const EdgeInsets.symmetric(vertical: 10),
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(10),
              color: selected
                  ? theme.colorScheme.primary.withValues(alpha: 0.16)
                  : Colors.transparent,
              border: Border.all(
                color: selected
                    ? theme.colorScheme.primary
                    : theme.colorScheme.outlineVariant,
              ),
            ),
            child: Column(
              children: [
                Icon(
                  icon,
                  size: 18,
                  color: selected
                      ? theme.colorScheme.primary
                      : theme.colorScheme.onSurfaceVariant,
                ),
                const SizedBox(height: 4),
                Text(
                  label,
                  style: theme.textTheme.labelMedium?.copyWith(
                    fontWeight: selected ? FontWeight.w800 : FontWeight.w500,
                    color: selected
                        ? theme.colorScheme.primary
                        : theme.colorScheme.onSurfaceVariant,
                  ),
                ),
              ],
            ),
          ),
        ),
      );
    }

    return Row(
      children: [
        chip(ThemeMode.light, '明亮', Icons.light_mode_outlined),
        const SizedBox(width: 8),
        chip(ThemeMode.dark, '暗色', Icons.dark_mode_outlined),
        const SizedBox(width: 8),
        chip(ThemeMode.system, '系统', Icons.settings_suggest_outlined),
      ],
    );
  }
}
