import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:flutter/rendering.dart';
import 'package:flutter/services.dart';
import 'package:flutter_syntax_highlighter/flutter_syntax_highlighter.dart';
import 'package:flutter_syntax_highlighter/src/code_chunk_view.dart';
import 'package:flutter_test/flutter_test.dart';

const _code = "void a() {\n  b();\n\n  c();\n\n\n  var s = '''x\n\ny''';\n}";

// The test font renders every glyph as a square of the font size.
const _glyph = 14.0;

Widget _app(Widget child, {TextScaler textScaler = TextScaler.noScaling}) {
  return MaterialApp(
    home: MediaQuery(
      data: MediaQueryData(textScaler: textScaler),
      child: Scaffold(
        body: Align(
          alignment: Alignment.topLeft,
          child: SingleChildScrollView(child: child),
        ),
      ),
    ),
  );
}

String _lines(int count) =>
    List.generate(count, (i) => 'final x$i = $i;').join('\n');

String _displayedText(WidgetTester tester) => _paragraphs(
  tester,
).map((paragraph) => paragraph.text.toPlainText()).join('\n');

/// The code paragraphs, ignoring icons.
Iterable<RenderParagraph> _paragraphs(WidgetTester tester) =>
    tester.renderObjectList<RenderParagraph>(
      find.descendant(
        of: find.byType(SyntaxHighlighter),
        matching: find.byWidgetPredicate(
          (w) => w is RichText && w.strutStyle != null,
        ),
      ),
    );

List<RenderCodeChunk> _chunks(WidgetTester tester) => tester
    .renderObjectList<RenderCodeChunk>(find.byType(CodeChunkView))
    .toList();

Set<Color?> _colorsOf(WidgetTester tester) {
  final colors = <Color?>{};
  for (final paragraph in _paragraphs(tester)) {
    paragraph.text.visitChildren((span) {
      if (span is TextSpan && span.text != null) colors.add(span.style?.color);
      return true;
    });
  }
  return colors;
}

void main() {
  String? clipboard;

  setUp(() {
    clipboard = null;
    TestDefaultBinaryMessengerBinding.instance.defaultBinaryMessenger
        .setMockMethodCallHandler(SystemChannels.platform, (call) async {
          if (call.method == 'Clipboard.setData') {
            clipboard = (call.arguments as Map)['text'] as String;
          }
          return null;
        });
  });

  Future<void> pressControl(WidgetTester tester, LogicalKeyboardKey key) async {
    await tester.sendKeyDownEvent(LogicalKeyboardKey.controlLeft);
    await tester.sendKeyEvent(key);
    await tester.sendKeyUpEvent(LogicalKeyboardKey.controlLeft);
    await tester.pump();
  }

  Future<String?> copyWithKeyboard(WidgetTester tester) async {
    clipboard = null;
    await pressControl(tester, LogicalKeyboardKey.keyC);
    return clipboard;
  }

  Future<String?> selectAll(WidgetTester tester) async {
    await tester.pump();
    await tester.tapAt(
      _paragraphs(tester).first.localToGlobal(const Offset(1, 1)),
      kind: PointerDeviceKind.mouse,
    );
    await tester.pump(const Duration(seconds: 1));
    await pressControl(tester, LogicalKeyboardKey.keyA);
    return copyWithKeyboard(tester);
  }

  /// Drags the mouse between two (column, row) positions, visiting each row.
  Future<String?> drag(
    WidgetTester tester,
    (int, int) from,
    (int, int) to,
  ) async {
    final paragraphs = _paragraphs(tester).toList();
    final origin = paragraphs.first.localToGlobal(Offset.zero);
    final rowHeight =
        tester
            .widget<SyntaxHighlighter>(find.byType(SyntaxHighlighter))
            .lineHeight *
        _glyph;
    Offset at(int column, int row) =>
        origin + Offset(column * _glyph + 1, (row + 0.5) * rowHeight.round());

    await tester.pump(const Duration(seconds: 1));
    final gesture = await tester.startGesture(
      at(from.$1, from.$2),
      kind: PointerDeviceKind.mouse,
    );
    await tester.pump();
    final step = to.$2 >= from.$2 ? 1 : -1;
    for (var row = from.$2; row != to.$2; row += step) {
      await gesture.moveTo(at(2, row));
      await tester.pump();
    }
    await gesture.moveTo(at(to.$1, to.$2));
    await tester.pump();
    await gesture.up();
    await tester.pump();
    return copyWithKeyboard(tester);
  }

  group('selection copies the original code', () {
    for (final softWrap in [true, false]) {
      testWidgets('softWrap: $softWrap', (tester) async {
        await tester.pumpWidget(
          _app(SyntaxHighlighter(code: _code, softWrap: softWrap)),
        );
        final expected = _code.substring(1, _code.indexOf('var s') + 1);

        expect(await selectAll(tester), _code);
        expect(await drag(tester, (1, 0), (3, 6)), expected);
        expect(await drag(tester, (3, 6), (1, 0)), expected);
      });

      testWidgets('across chunks, softWrap: $softWrap', (tester) async {
        final code = '${_lines(99)}\n\n\n${_lines(150)}';
        await tester.pumpWidget(
          _app(SyntaxHighlighter(code: code, softWrap: softWrap)),
        );
        expect(_paragraphs(tester).length, 3);
        expect(await selectAll(tester), code);

        final lines = code.split('\n');
        await tester.drag(
          find.byType(SingleChildScrollView).first,
          const Offset(0, -1750),
        );
        final expected = [
          lines[97].substring(1),
          ...lines.sublist(98, 103),
          lines[103].substring(0, 3),
        ].join('\n');
        expect(await drag(tester, (1, 97), (3, 103)), expected);
        expect(await drag(tester, (3, 103), (1, 97)), expected);
      });
    }

    testWidgets('after the code changes', (tester) async {
      await tester.pumpWidget(_app(const SyntaxHighlighter(code: 'a')));
      await selectAll(tester);
      final code = _lines(250);
      await tester.pumpWidget(_app(SyntaxHighlighter(code: code)));
      expect(await selectAll(tester), code);
    });

    testWidgets('inside an outer SelectionArea', (tester) async {
      await tester.pumpWidget(
        _app(
          const SelectionArea(
            child: SyntaxHighlighter(code: _code, enableCodeSelection: false),
          ),
        ),
      );
      expect(await selectAll(tester), _code);
    });

    testWidgets('by touch', (tester) async {
      await tester.pumpWidget(
        _app(const SyntaxHighlighter(code: 'first line\nsecond line')),
      );
      await tester.pump();
      final origin = _paragraphs(tester).first.localToGlobal(Offset.zero);
      final gesture = await tester.startGesture(origin + const Offset(20, 9));
      await tester.pump(kLongPressTimeout + const Duration(milliseconds: 50));
      await gesture.moveTo(origin + const Offset(20, 28));
      await tester.pump();
      await gesture.up();
      await tester.pump();
      expect(await copyWithKeyboard(tester), 'first line\nsecond');
    });
  });

  testWidgets('selection can be disabled', (tester) async {
    await tester.pumpWidget(
      _app(const SyntaxHighlighter(code: 'a', enableCodeSelection: false)),
    );
    expect(find.byType(SelectionArea), findsNothing);
    expect(tester.takeException(), isNull);
  });

  testWidgets('shows the whole code', (tester) async {
    for (final (code, displayed) in [
      ('', ''),
      ('a\n', 'a'),
      ('a\n\n', 'a\n'),
      ('a\r\nb', 'a\nb'),
      ("'\${a\n+ b}'", "'\${a\n+ b}'"),
      (_lines(350), _lines(350)),
    ]) {
      await tester.pumpWidget(_app(SyntaxHighlighter(code: code)));
      expect(_displayedText(tester), displayed);
    }
  });

  group('line numbers', () {
    testWidgets('one row per line', (tester) async {
      for (final (code, lines) in [('', 1), ('a\n', 1), ('a\n\n', 2)]) {
        await tester.pumpWidget(_app(SyntaxHighlighter(code: code)));
        final chunk = _chunks(tester).single;
        expect(chunk.lineTops, hasLength(lines));
        expect(chunk.size.height, 19.0 * lines, reason: '"$code"');
      }
    });

    testWidgets('stay aligned when lines wrap and unwrap', (tester) async {
      Future<List<double>> topsAt(double width) async {
        await tester.pumpWidget(
          _app(
            SizedBox(
              width: width,
              child: SyntaxHighlighter(code: 'short\n${'word ' * 6}\nend\n\nx'),
            ),
          ),
        );
        return _chunks(tester).single.lineTops;
      }

      expect(await topsAt(700), [0, 19, 38, 57, 76]);

      final wrapped = await topsAt(200);
      final paragraph = _paragraphs(tester).single;
      final text = paragraph.text.toPlainText();
      final starts = [0, for (final m in '\n'.allMatches(text)) m.end];
      for (var i = 0; i < starts.length; i++) {
        final caret = paragraph.getOffsetForCaret(
          TextPosition(offset: starts[i]),
          Rect.zero,
        );
        expect(wrapped[i], moreOrLessEquals(caret.dy, epsilon: 1));
      }
      expect(wrapped[2], greaterThan(38));

      expect(await topsAt(700), [0, 19, 38, 57, 76]);
    });

    testWidgets('emoji do not change the line height', (tester) async {
      await tester.pumpWidget(
        _app(const SyntaxHighlighter(code: "a\n'😀 é 漢'\nb")),
      );
      expect(_chunks(tester).single.lineTops, [0, 19, 38]);
      expect(_chunks(tester).single.size.height, 57);
    });

    testWidgets('width follows digits, offset and text scale', (tester) async {
      Future<double> width(SyntaxHighlighter widget, {double scale = 1}) async {
        await tester.pumpWidget(
          _app(widget, textScaler: TextScaler.linear(scale)),
        );
        final row = tester.getTopLeft(find.byType(CodeChunkView).first);
        return _paragraphs(tester).first.localToGlobal(Offset.zero).dx - row.dx;
      }

      const gap = 8;
      expect(await width(const SyntaxHighlighter(code: 'a')), _glyph + gap);
      expect(
        await width(const SyntaxHighlighter(code: 'a', maxCharCount: 6)),
        6 * _glyph + gap,
      );
      expect(
        await width(
          const SyntaxHighlighter(code: 'a\nb', lineNumberOffset: 99),
        ),
        3 * _glyph + gap,
      );
      expect(
        await width(const SyntaxHighlighter(code: 'a'), scale: 2),
        2 * _glyph + gap,
      );
      expect(
        await width(const SyntaxHighlighter(code: 'a', showLineNumbers: false)),
        0,
      );
    });
  });

  testWidgets('scrolls horizontally without wrapping', (tester) async {
    await tester.pumpWidget(
      _app(SyntaxHighlighter(code: 'x' * 200, softWrap: false)),
    );
    expect(_paragraphs(tester).single.size, const Size(200 * _glyph, 19));

    final horizontal = find.byWidgetPredicate(
      (w) => w is SingleChildScrollView && w.scrollDirection == Axis.horizontal,
    );
    final gutter = tester.getTopLeft(find.byType(CodeChunkView));
    await tester.drag(horizontal, const Offset(-300, 0));
    await tester.pump();
    expect(
      _paragraphs(tester).single.localToGlobal(Offset.zero).dx,
      isNegative,
    );
    expect(tester.getTopLeft(find.byType(CodeChunkView)), gutter);
  });

  testWidgets('highlighted lines span wrapped rows', (tester) async {
    final color = SyntaxThemes.vsCodeLight.copyWith(
      highlightedLineColor: const Color(0xFF00FF00),
    );
    await tester.pumpWidget(
      _app(
        SizedBox(
          width: 200,
          child: SyntaxHighlighter(
            code: 'a\n${'word ' * 6}\nb',
            lineNumberOffset: 10,
            highlightedLines: const {11},
            lightColorSchema: color,
          ),
        ),
      ),
    );
    final chunk = _chunks(tester).single;
    expect(
      chunk,
      paints..rect(
        rect: Rect.fromLTRB(0, chunk.lineTops[1], 200, chunk.lineTops[2]),
        color: const Color(0xFF00FF00),
      ),
    );
  });

  testWidgets('updates colors when the theme changes', (tester) async {
    await tester.pumpWidget(
      _app(const SyntaxHighlighter(code: 'final x = 1;')),
    );
    expect(_colorsOf(tester), contains(SyntaxThemes.vsCodeLight.numberColor));

    await tester.pumpWidget(
      _app(const SyntaxHighlighter(code: 'final x = 1;', isDarkMode: true)),
    );
    expect(_colorsOf(tester), contains(SyntaxThemes.vsCodeDark.numberColor));
    expect(await selectAll(tester), 'final x = 1;');
  });

  testWidgets('follows the brightness of the app by default', (tester) async {
    Future<Set<Color?>> colorsWith(Brightness app, {bool? isDarkMode}) async {
      await tester.pumpWidget(
        Theme(
          data: ThemeData(brightness: app),
          child: Directionality(
            textDirection: TextDirection.ltr,
            child: SyntaxHighlighter(
              code: '1',
              isDarkMode: isDarkMode,
              enableCodeSelection: false,
            ),
          ),
        ),
      );
      return _colorsOf(tester);
    }

    final light = {SyntaxThemes.vsCodeLight.numberColor};
    final dark = {SyntaxThemes.vsCodeDark.numberColor};
    expect(await colorsWith(Brightness.light), light);
    expect(await colorsWith(Brightness.dark), dark);
    expect(await colorsWith(Brightness.light, isDarkMode: true), dark);
    expect(await colorsWith(Brightness.dark, isDarkMode: false), light);
    expect(await colorsWith(Brightness.light), light);
  });

  testWidgets('background is opt-in and rounded', (tester) async {
    final background = find.byWidgetPredicate(
      (w) =>
          w is ColoredBox &&
          w.color == SyntaxThemes.vsCodeLight.backgroundColor,
    );
    final inside = find.descendant(
      of: find.byType(SyntaxHighlighter),
      matching: background,
    );

    await tester.pumpWidget(_app(const SyntaxHighlighter(code: 'a')));
    expect(inside, findsNothing);

    await tester.pumpWidget(
      _app(
        const SyntaxHighlighter(
          code: 'a',
          showBackground: true,
          padding: EdgeInsets.all(10),
          borderRadius: BorderRadius.all(Radius.circular(8)),
        ),
      ),
    );
    expect(inside, findsOneWidget);
    expect(tester.getSize(inside).height, 19 + 20);
    expect(find.byType(ClipRRect), findsOneWidget);
  });

  testWidgets('is only as tall as the code', (tester) async {
    for (final softWrap in [true, false]) {
      await tester.pumpWidget(
        MaterialApp(
          home: Align(
            alignment: Alignment.topLeft,
            child: SyntaxHighlighter(code: 'a\nb', softWrap: softWrap),
          ),
        ),
      );
      expect(tester.getSize(find.byType(SyntaxHighlighter)).height, 38);
    }
  });

  testWidgets('copy button copies the code and confirms', (tester) async {
    var copies = 0;
    await tester.pumpWidget(
      _app(
        SyntaxHighlighter(
          code: 'a;\n',
          showCopyButton: true,
          onCopied: () => copies++,
        ),
      ),
    );
    await tester.tap(find.byIcon(Icons.copy));
    await tester.pump();
    expect(clipboard, 'a;\n');
    expect(copies, 1);
    expect(find.byIcon(Icons.check), findsOneWidget);

    await tester.pump(const Duration(seconds: 2));
    expect(find.byIcon(Icons.copy), findsOneWidget);
  });

  testWidgets('disposes cleanly while confirming a copy', (tester) async {
    await tester.pumpWidget(
      _app(const SyntaxHighlighter(code: 'a', showCopyButton: true)),
    );
    await tester.tap(find.byIcon(Icons.copy));
    await tester.pump();
    await tester.pumpWidget(const SizedBox());
    expect(tester.takeException(), isNull);
  });

  testWidgets('supports intrinsic and right-to-left layouts', (tester) async {
    for (final softWrap in [true, false]) {
      await tester.pumpWidget(
        _app(
          Directionality(
            textDirection: TextDirection.rtl,
            child: IntrinsicHeight(
              child: SyntaxHighlighter(
                code: 'a\nb',
                softWrap: softWrap,
                showCopyButton: true,
              ),
            ),
          ),
        ),
      );
      expect(tester.takeException(), isNull);
      expect(
        _paragraphs(tester).single.localToGlobal(Offset.zero).dx,
        _glyph + 8,
      );
    }
  });

  testWidgets('estimated sizes match the layout', (tester) async {
    for (final (code, softWrap) in [
      ('final a = 1;\nb', false),
      ('final a = 1;\nb', true),
      ('', true),
    ]) {
      await tester.pumpWidget(
        _app(
          SyntaxHighlighter(
            code: code,
            softWrap: softWrap,
            enableCodeSelection: false,
          ),
        ),
      );
      for (final chunk in _chunks(tester)) {
        final size = chunk.size;
        final reason = '"$code", softWrap: $softWrap';
        expect(chunk.getDryLayout(chunk.constraints), size, reason: reason);
        expect(chunk.getMinIntrinsicHeight(size.width), size.height);
        expect(chunk.getMaxIntrinsicHeight(size.width), size.height);
        expect(
          chunk.getMinIntrinsicWidth(double.infinity),
          lessThanOrEqualTo(chunk.getMaxIntrinsicWidth(double.infinity)),
        );
      }
    }
  });

  testWidgets('fits its content inside IntrinsicWidth', (tester) async {
    await tester.pumpWidget(
      _app(const IntrinsicWidth(child: SyntaxHighlighter(code: 'abc\nabcdef'))),
    );
    // One digit, the gap after it, and the longest line.
    expect(
      tester.getSize(find.byType(SyntaxHighlighter)).width,
      _glyph + 8 + 6 * _glyph,
    );
  });
}
