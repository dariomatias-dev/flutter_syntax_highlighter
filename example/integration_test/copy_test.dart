import 'package:example/main.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_syntax_highlighter/flutter_syntax_highlighter.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:integration_test/integration_test.dart';

/// Checks copying with the real clipboard and fonts of the platform.
void main() {
  IntegrationTestWidgetsFlutterBinding.ensureInitialized();

  Future<String?> clipboardText() async =>
      (await Clipboard.getData(Clipboard.kTextPlain))?.text;

  Future<Offset> openApp(WidgetTester tester) async {
    await Clipboard.setData(const ClipboardData(text: 'unchanged'));
    await tester.pumpWidget(const MyApp());
    await tester.pumpAndSettle();
    return tester.getTopLeft(find.byType(SyntaxHighlighter));
  }

  /// Selects by dragging from the first line of the code to a later one.
  Future<void> select(
    WidgetTester tester,
    Offset origin,
    PointerDeviceKind kind,
  ) async {
    final gesture = await tester.startGesture(
      origin + const Offset(70, 26),
      kind: kind,
    );
    if (kind == PointerDeviceKind.touch) {
      await tester.pump(kLongPressTimeout + const Duration(milliseconds: 100));
    }
    for (var i = 0; i < 10; i++) {
      await gesture.moveBy(const Offset(8, 12));
      await tester.pump(const Duration(milliseconds: 20));
    }
    await gesture.up();
    await tester.pumpAndSettle();
  }

  void expectCopiedLines(String? copied) {
    expect(sampleCode, contains(copied));
    expect('\n'.allMatches(copied!).length, greaterThanOrEqualTo(4));
  }

  testWidgets('copies the whole code with the button', (tester) async {
    await openApp(tester);
    await tester.tap(
      find.descendant(
        of: find.byType(SyntaxHighlighter),
        matching: find.byType(IconButton),
      ),
    );
    await tester.pump();

    expect(await clipboardText(), sampleCode);
    await tester.pumpAndSettle(const Duration(seconds: 1));
  });

  testWidgets('copies multiple lines selected by touch', (tester) async {
    final origin = await openApp(tester);
    await select(tester, origin, PointerDeviceKind.touch);
    await tester.tap(find.text('Copy'));
    await tester.pumpAndSettle();

    expectCopiedLines(await clipboardText());
  });

  testWidgets('copies multiple lines selected with the mouse', (tester) async {
    final origin = await openApp(tester);
    await select(tester, origin, PointerDeviceKind.mouse);
    final modifier = switch (defaultTargetPlatform) {
      TargetPlatform.iOS || TargetPlatform.macOS => LogicalKeyboardKey.meta,
      _ => LogicalKeyboardKey.control,
    };
    await tester.sendKeyDownEvent(modifier);
    await tester.sendKeyEvent(LogicalKeyboardKey.keyC);
    await tester.sendKeyUpEvent(modifier);
    await tester.pumpAndSettle();

    expectCopiedLines(await clipboardText());
  });
}
