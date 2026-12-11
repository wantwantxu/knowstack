import 'package:flutter_highlight/themes/atom-one-dark.dart';
import 'package:flutter_highlight/themes/github.dart';
import 'package:flutter_markdown_plus/flutter_markdown_plus.dart';
import 'package:highlight/highlight.dart' as hl;
import 'package:material_ui/material_ui.dart';

class MarkdownView extends StatelessWidget {
  const MarkdownView({
    super.key,
    required this.data,
    this.selectable = false,
  });

  final String data;
  final bool selectable;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final isDark = theme.brightness == Brightness.dark;
    final body = theme.textTheme.bodyMedium?.copyWith(fontSize: 15, height: 1.65);

    return MarkdownBody(
      data: data,
      selectable: selectable,
      syntaxHighlighter: _CodeSyntaxHighlighter(isDark ? atomOneDarkTheme : githubTheme),
      styleSheet: MarkdownStyleSheet(
        a: TextStyle(color: theme.colorScheme.primary),
        p: body,
        pPadding: EdgeInsets.zero,
        code: TextStyle(
          fontFamily: 'monospace',
          fontSize: 13,
          color: theme.colorScheme.onSurface,
          backgroundColor: theme.colorScheme.surfaceContainerHighest,
        ),
        h1: theme.textTheme.titleLarge?.copyWith(fontWeight: FontWeight.w700),
        h1Padding: EdgeInsets.zero,
        h2: theme.textTheme.titleMedium?.copyWith(fontWeight: FontWeight.w700),
        h2Padding: EdgeInsets.zero,
        h3: theme.textTheme.titleSmall?.copyWith(fontWeight: FontWeight.w600),
        h3Padding: EdgeInsets.zero,
        h4: theme.textTheme.bodyLarge,
        h4Padding: EdgeInsets.zero,
        h5: theme.textTheme.bodyLarge,
        h5Padding: EdgeInsets.zero,
        h6: theme.textTheme.bodyMedium,
        h6Padding: EdgeInsets.zero,
        em: const TextStyle(fontStyle: FontStyle.italic),
        strong: const TextStyle(fontWeight: FontWeight.bold),
        del: const TextStyle(decoration: TextDecoration.lineThrough),
        blockquote: body,
        img: body,
        checkbox: body,
        blockSpacing: 10,
        listIndent: 24,
        listBullet: body,
        listBulletPadding: const EdgeInsets.only(right: 4),
        tableHead: const TextStyle(fontWeight: FontWeight.w600),
        tableBody: body,
        tableHeadAlign: TextAlign.center,
        tablePadding: const EdgeInsets.only(bottom: 4),
        tableBorder: TableBorder.all(color: theme.colorScheme.outlineVariant),
        tableCellsPadding: const EdgeInsets.all(6),
        codeblockPadding: const EdgeInsets.all(12),
        codeblockDecoration: BoxDecoration(
          color: isDark ? const Color(0xFF161B22) : const Color(0xFFF6F8FA),
          borderRadius: BorderRadius.circular(10),
          border: Border.all(color: theme.colorScheme.outlineVariant),
        ),
        blockquotePadding: const EdgeInsets.all(12),
        blockquoteDecoration: BoxDecoration(
          color: theme.colorScheme.surfaceContainerHighest.withValues(alpha: 0.5),
          borderRadius: BorderRadius.circular(10),
        ),
      ),
    );
  }
}

class _CodeSyntaxHighlighter implements SyntaxHighlighter {
  const _CodeSyntaxHighlighter(this.theme);

  final Map<String, TextStyle> theme;

  @override
  TextSpan format(String source) {
    final result = hl.highlight.parse(source, autoDetection: true);
    return TextSpan(
      style: const TextStyle(fontFamily: 'monospace', fontSize: 13),
      children: _convert(result.nodes ?? const []),
    );
  }

  List<TextSpan> _convert(List<hl.Node> nodes) {
    final spans = <TextSpan>[];
    for (final node in nodes) {
      final style = node.className == null ? null : theme[node.className!];
      if (node.value != null) {
        spans.add(TextSpan(text: node.value, style: style));
      } else if (node.children != null) {
        spans.add(TextSpan(children: _convert(node.children!), style: style));
      }
    }
    return spans;
  }
}
