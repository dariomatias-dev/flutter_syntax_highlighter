import 'package:example/main.dart';
import 'package:flutter/material.dart';
import 'package:flutter_syntax_highlighter/flutter_syntax_highlighter.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  testWidgets('toggles options without errors', (tester) async {
    await tester.pumpWidget(const MyApp());
    expect(find.byType(SyntaxHighlighter), findsOneWidget);

    for (final chip in find.byType(FilterChip).evaluate().toList()) {
      await tester.tap(find.byWidget(chip.widget));
      await tester.pumpAndSettle();
    }

    final highlighter = tester.widget<SyntaxHighlighter>(
      find.byType(SyntaxHighlighter),
    );
    expect(highlighter.softWrap, isFalse);
    expect(highlighter.showLineNumbers, isFalse);
  });
}
