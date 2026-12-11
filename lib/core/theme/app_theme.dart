import 'package:material_ui/material_ui.dart';

/// KnowStack 高级科技感主题。
/// 设计语言：深邃暗底 + 精细点阵网格 + 单色霓虹青绿点缀，克制而专业。
/// 全站仅一个霓虹色相（青绿），其余为中性灰阶，靠明度与透明度营造层次。
class AppTheme {
  const AppTheme._();

  /// 唯一的霓虹强调色 —— 青绿。
  static const Color neon = Color(0xFF4FD1C5);
  static const Color neonBright = Color(0xFF7FE6D8);
  static const Color neonDeep = Color(0xFF2B8C80);

  static const Color seedColor = neon;
  static const Color accentColor = neonBright;
  static const Color signalColor = neonDeep;

  static const Color lightBg = Color(0xFFF2F5F6);
  static const Color lightSurface = Color(0xFFFFFFFF);
  static const Color darkBg = Color(0xFF0A0E14);
  static const Color darkSurface = Color(0xFF111820);

  static ThemeData light() => _build(Brightness.light);

  static ThemeData dark() => _build(Brightness.dark);

  static ThemeData _build(Brightness brightness) {
    final isLight = brightness == Brightness.light;

    final scheme = ColorScheme(
      brightness: brightness,
      primary: isLight ? const Color(0xFF0E8577) : neon,
      onPrimary: isLight ? Colors.white : const Color(0xFF04201C),
      primaryContainer:
          isLight ? const Color(0xFFCDEDE7) : const Color(0xFF123A34),
      onPrimaryContainer:
          isLight ? const Color(0xFF053B33) : const Color(0xFF94E8DC),
      secondary: isLight ? const Color(0xFF4C6472) : const Color(0xFF8FA3B0),
      onSecondary: isLight ? Colors.white : const Color(0xFF101A20),
      secondaryContainer:
          isLight ? const Color(0xFFE1E8EC) : const Color(0xFF1E2A33),
      onSecondaryContainer:
          isLight ? const Color(0xFF162832) : const Color(0xFFC5D3DC),
      tertiary: isLight ? const Color(0xFF3E7C74) : const Color(0xFF5FB3A8),
      onTertiary: isLight ? Colors.white : const Color(0xFF08221E),
      tertiaryContainer:
          isLight ? const Color(0xFFD7ECE8) : const Color(0xFF1A3430),
      onTertiaryContainer:
          isLight ? const Color(0xFF12332D) : const Color(0xFFB7E7DE),
      error: isLight ? const Color(0xFFB4544C) : const Color(0xFFDE847A),
      onError: isLight ? Colors.white : const Color(0xFF2E100D),
      errorContainer:
          isLight ? const Color(0xFFF6E3E0) : const Color(0xFF4A2622),
      onErrorContainer:
          isLight ? const Color(0xFF5C211B) : const Color(0xFFF2D5D0),
      surface: isLight ? lightSurface : darkSurface,
      onSurface: isLight ? const Color(0xFF16232A) : const Color(0xFFDCE6EA),
      onSurfaceVariant:
          isLight ? const Color(0xFF5C6E78) : const Color(0xFF8695A0),
      outline: isLight ? const Color(0xFFB8C6CD) : const Color(0xFF2A3A44),
      outlineVariant:
          isLight ? const Color(0xFFDDE5E9) : const Color(0xFF1E2A33),
      surfaceContainerLowest: isLight ? Colors.white : const Color(0xFF080C11),
      surfaceContainerLow:
          isLight ? const Color(0xFFF7FAFA) : const Color(0xFF0E151D),
      surfaceContainer:
          isLight ? const Color(0xFFF0F4F5) : const Color(0xFF131C25),
      surfaceContainerHigh:
          isLight ? const Color(0xFFE9EFF0) : const Color(0xFF18232D),
      surfaceContainerHighest:
          isLight ? const Color(0xFFE2E9EA) : const Color(0xFF1E2A35),
      inverseSurface:
          isLight ? const Color(0xFF16232A) : const Color(0xFFE6EDF0),
      onInverseSurface:
          isLight ? const Color(0xFFF2F5F6) : const Color(0xFF16232A),
      inversePrimary:
          isLight ? const Color(0xFF8FE0D6) : const Color(0xFF0E8577),
      shadow: Colors.black,
      scrim: Colors.black,
      surfaceTint: isLight ? const Color(0xFF0E8577) : neon,
    );

    final outline = scheme.outlineVariant.withValues(alpha: 0.9);
    final border = OutlineInputBorder(
      borderRadius: BorderRadius.circular(10),
      borderSide: BorderSide(color: outline),
    );

    return ThemeData(
      useMaterial3: true,
      colorScheme: scheme,
      scaffoldBackgroundColor: isLight ? lightBg : darkBg,
      fontFamily: null,
      appBarTheme: AppBarThemeData(
        backgroundColor: (isLight ? lightSurface : darkSurface)
            .withValues(alpha: 0.88),
        foregroundColor: scheme.onSurface,
        elevation: 0,
        scrolledUnderElevation: 0,
        centerTitle: false,
        titleTextStyle: TextStyle(
          fontSize: 20,
          fontWeight: FontWeight.w700,
          letterSpacing: 0.5,
          color: scheme.onSurface,
        ),
        iconTheme: IconThemeData(color: scheme.onSurfaceVariant),
      ),
      cardTheme: CardThemeData(
        elevation: 0,
        color: isLight ? Colors.white : scheme.surfaceContainerLow,
        margin: EdgeInsets.zero,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(12),
          side: BorderSide(
            color: isLight
                ? scheme.outlineVariant
                : neon.withValues(alpha: 0.14),
          ),
        ),
      ),
      listTileTheme: ListTileThemeData(
        contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 4),
        titleTextStyle: TextStyle(
          fontSize: 14.5,
          fontWeight: FontWeight.w600,
          color: scheme.onSurface,
        ),
        subtitleTextStyle: TextStyle(
          fontSize: 12.5,
          color: scheme.onSurfaceVariant,
        ),
        iconColor: scheme.primary,
      ),
      inputDecorationTheme: InputDecorationThemeData(
        filled: true,
        fillColor: isLight ? Colors.white : scheme.surfaceContainerHighest,
        contentPadding:
            const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
        border: border,
        enabledBorder: border,
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(10),
          borderSide: BorderSide(color: scheme.primary, width: 1.4),
        ),
      ),
      filledButtonTheme: FilledButtonThemeData(
        style: FilledButton.styleFrom(
          minimumSize: const Size.fromHeight(46),
          backgroundColor: scheme.primary,
          foregroundColor: scheme.onPrimary,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(10),
          ),
          textStyle: const TextStyle(
            fontWeight: FontWeight.w700,
            letterSpacing: 0.4,
          ),
        ),
      ),
      outlinedButtonTheme: OutlinedButtonThemeData(
        style: OutlinedButton.styleFrom(
          minimumSize: const Size.fromHeight(46),
          foregroundColor: scheme.primary,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(10),
          ),
          side: BorderSide(color: scheme.primary.withValues(alpha: 0.5)),
        ),
      ),
      chipTheme: ChipThemeData(
        showCheckmark: false,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(8),
          side: BorderSide(color: outline),
        ),
      ),
      navigationBarTheme: NavigationBarThemeData(
        backgroundColor: isLight ? Colors.white : const Color(0xFF0D141B),
        indicatorColor: Colors.transparent,
        elevation: 0,
        height: 68,
        labelBehavior: NavigationDestinationLabelBehavior.alwaysShow,
        iconTheme: WidgetStateProperty.resolveWith((states) {
          final selected = states.contains(WidgetState.selected);
          return IconThemeData(
            size: 22,
            color: selected ? scheme.primary : scheme.onSurfaceVariant,
          );
        }),
        labelTextStyle: WidgetStateProperty.resolveWith((states) {
          final selected = states.contains(WidgetState.selected);
          return TextStyle(
            fontSize: 11.5,
            letterSpacing: 0.3,
            fontWeight: selected ? FontWeight.w700 : FontWeight.w500,
            color: selected ? scheme.primary : scheme.onSurfaceVariant,
          );
        }),
      ),
      dividerTheme: DividerThemeData(
        color: outline,
        space: 1,
        thickness: 1,
      ),
      snackBarTheme: SnackBarThemeData(
        behavior: SnackBarBehavior.floating,
        backgroundColor:
            isLight ? scheme.inverseSurface : scheme.surfaceContainerHigh,
        contentTextStyle: TextStyle(color: scheme.onInverseSurface),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
      ),
      progressIndicatorTheme: ProgressIndicatorThemeData(
        color: scheme.primary,
        linearTrackColor: scheme.surfaceContainerHighest,
        borderRadius: BorderRadius.circular(6),
      ),
      dialogTheme: DialogThemeData(
        backgroundColor: isLight ? Colors.white : darkSurface,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(14),
          side: BorderSide(color: neon.withValues(alpha: 0.22)),
        ),
      ),
    );
  }

  /// 科技感背景：深色为底，叠加极淡的单色霓虹光晕。
  /// 精细点阵网格由 TechCanvas 的 CustomPainter 绘制。
  static BoxDecoration canvasDecoration(BuildContext context) {
    final isLight = Theme.of(context).brightness == Brightness.light;
    return BoxDecoration(
      color: isLight ? lightBg : darkBg,
      gradient: isLight
          ? const LinearGradient(
              begin: Alignment.topCenter,
              end: Alignment.bottomCenter,
              colors: [Color(0xFFF8FAFA), Color(0xFFEFF3F4)],
            )
          : const LinearGradient(
              begin: Alignment(0, -1),
              end: Alignment(0, 1),
              colors: [
                Color(0xFF0C121A),
                Color(0xFF0A0E14),
                Color(0xFF090D12),
              ],
            ),
    );
  }

  /// 分类统一使用青绿单色的不同明度，克制不花哨。
  static Color categoryAccent(String categoryId) {
    const palette = <Color>[
      neon,
      Color(0xFF45C4B8),
      Color(0xFF3EB8AC),
      Color(0xFF5BDBCF),
      Color(0xFF38A99E),
    ];
    final index = categoryId.codeUnits.fold(0, (a, b) => a + b) % palette.length;
    return palette[index];
  }

  /// 难度用青绿单色由暗到亮的明度阶：入门最淡，专家最亮。
  static Color difficultyColor(int level) => switch (level) {
        1 => const Color(0xFF6E8C87),
        2 => const Color(0xFF5AAA9F),
        3 => const Color(0xFF4FD1C5),
        4 => const Color(0xFF6FE0CE),
        5 => const Color(0xFF9BF0E1),
        _ => neon,
      };
}
