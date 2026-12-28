import 'package:flutter/material.dart';
import 'package:flutter_syntax_highlighter/flutter_syntax_highlighter.dart';
import 'package:flutter_test/flutter_test.dart';

const _code = r'''
// Comment that is long enough to wrap when the width is limited
@immutable
class Counter<T> extends Base {
  final int value = 0xFF;

  String label() {
    if (value is int && true) return 'Count: ${items[0]}';
    return "$value";
  }
}
''';

/// Text is rendered as solid blocks, so the images depend only on the colors
/// and the layout, not on the fonts of the machine.
///
/// Update the images with `flutter test --update-goldens`.
void main() {
  const themes = {
    'vs_code_light': SyntaxThemes.vsCodeLight,
    'vs_code_dark': SyntaxThemes.vsCodeDark,
    'dracula': SyntaxThemes.dracula,
    'monokai': SyntaxThemes.monokai,
    'a11y_dark': SyntaxThemes.a11yDark,
  };

  Future<void> expectGolden(
    WidgetTester tester,
    String name,
    SyntaxHighlighter highlighter,
  ) async {
    await tester.pumpWidget(
      MaterialApp(
        home: Center(
          child: RepaintBoundary(
            child: SizedBox(width: 480, child: highlighter),
          ),
        ),
      ),
    );
    await expectLater(
      find.byType(SyntaxHighlighter),
      matchesGoldenFile('goldens/$name.png'),
    );
  }

  themes.forEach((name, theme) {
    testWidgets(name, (tester) async {
      await expectGolden(
        tester,
        name,
        SyntaxHighlighter(
          code: _code,
          lightColorSchema: theme,
          fontSize: 10,
          showBackground: true,
          padding: const EdgeInsets.all(8),
          highlightedLines: const {1, 4},
        ),
      );
    });
  });

  testWidgets('without wrapping', (tester) async {
    await expectGolden(
      tester,
      'no_wrap',
      const SyntaxHighlighter(
        code: _code,
        fontSize: 10,
        softWrap: false,
        showBackground: true,
        padding: EdgeInsets.all(8),
        highlightedLines: {1, 4},
      ),
    );
  });
}
