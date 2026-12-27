import 'dart:math' as math;

import 'package:flutter/foundation.dart';
import 'package:flutter/rendering.dart';
import 'package:flutter/widgets.dart';

import 'package:flutter_syntax_highlighter/src/highlighted_code.dart';

/// The text settings shared by the code and its line numbers.
@immutable
class CodeTextMetrics {
  const CodeTextMetrics({
    required this.style,
    required this.strutStyle,
    required this.textScaler,
  });

  final TextStyle style;

  /// Forces every line to the same height, whatever glyphs it contains.
  final StrutStyle strutStyle;

  final TextScaler textScaler;

  /// Creates a laid out painter. The caller must dispose it.
  TextPainter paint(String text, {Color? color, double minWidth = 0}) {
    return TextPainter(
      text: TextSpan(
        text: text,
        style: style.copyWith(color: color),
      ),
      textAlign: TextAlign.right,
      textDirection: TextDirection.ltr,
      textScaler: textScaler,
      strutStyle: strutStyle,
    )..layout(minWidth: minWidth);
  }

  @override
  bool operator ==(Object other) =>
      other is CodeTextMetrics &&
      other.style == style &&
      other.strutStyle == strutStyle &&
      other.textScaler == textScaler;

  @override
  int get hashCode => Object.hash(style, strutStyle, textScaler);
}

/// How line numbers and highlighted lines are painted.
@immutable
class CodeLineDecoration {
  const CodeLineDecoration({
    required this.metrics,
    required this.numberOffset,
    required this.numberColor,
    required this.numberWidth,
    required this.numberGap,
    required this.highlightedLines,
    required this.highlightColor,
  });

  final CodeTextMetrics metrics;

  /// The number of the first line of the code.
  final int numberOffset;

  final Color numberColor;

  /// The width reserved for the numbers, or null when they are hidden.
  final double? numberWidth;

  /// The space between the numbers and the code.
  final double numberGap;

  /// The displayed numbers of the lines to highlight.
  final Set<int> highlightedLines;

  final Color highlightColor;

  /// The total width of the line number column.
  double get gutterWidth => numberWidth == null ? 0 : numberWidth! + numberGap;

  @override
  bool operator ==(Object other) =>
      other is CodeLineDecoration &&
      other.metrics == metrics &&
      other.numberOffset == numberOffset &&
      other.numberColor == numberColor &&
      other.numberWidth == numberWidth &&
      other.numberGap == numberGap &&
      setEquals(other.highlightedLines, highlightedLines) &&
      other.highlightColor == highlightColor;

  @override
  int get hashCode => Object.hash(
    metrics,
    numberOffset,
    numberColor,
    numberWidth,
    numberGap,
    Object.hashAllUnordered(highlightedLines),
    highlightColor,
  );
}

/// Paints the line numbers and highlights of a [CodeChunk] around its text.
///
/// Reads the position of each line from the paragraph, so numbers stay aligned
/// when long lines wrap. The [child] must be a [RichText] showing the chunk, or
/// null to paint only the decoration of lines that do not wrap.
class CodeChunkView extends SingleChildRenderObjectWidget {
  const CodeChunkView({
    super.key,
    required this.chunk,
    required this.decoration,
    RichText? super.child,
  });

  final CodeChunk chunk;
  final CodeLineDecoration decoration;

  @override
  RenderCodeChunk createRenderObject(BuildContext context) =>
      RenderCodeChunk(chunk, decoration);

  @override
  void updateRenderObject(BuildContext context, RenderCodeChunk renderObject) {
    renderObject
      ..chunk = chunk
      ..decoration = decoration;
  }
}

class RenderCodeChunk extends RenderShiftedBox {
  RenderCodeChunk(this._chunk, this._decoration) : super(null);

  CodeChunk _chunk;
  set chunk(CodeChunk value) {
    if (identical(value, _chunk)) return;
    _chunk = value;
    markNeedsLayout();
  }

  CodeLineDecoration _decoration;
  set decoration(CodeLineDecoration value) {
    if (value == _decoration) return;
    _decoration = value;
    markNeedsLayout();
  }

  TextPainter? _numbers;
  double _rowHeight = 0;

  /// The first visual row of each line, followed by the total row count.
  List<int> _rows = const [0];

  /// The vertical position of each line.
  @visibleForTesting
  List<double> get lineTops => [
    for (final row in _rows.take(_chunk.lineCount)) row * _rowHeight,
  ];

  double get _gutter => _decoration.gutterWidth;

  BoxConstraints _childConstraints(BoxConstraints constraints) =>
      BoxConstraints(maxWidth: math.max(0, constraints.maxWidth - _gutter));

  @override
  double computeMinIntrinsicWidth(double height) =>
      _gutter + super.computeMinIntrinsicWidth(height);

  @override
  double computeMaxIntrinsicWidth(double height) =>
      _gutter + super.computeMaxIntrinsicWidth(height);

  @override
  double computeMinIntrinsicHeight(double width) => _intrinsicHeight(width);

  @override
  double computeMaxIntrinsicHeight(double width) => _intrinsicHeight(width);

  double _intrinsicHeight(double width) =>
      child?.getMaxIntrinsicHeight(math.max(0, width - _gutter)) ??
      _measureRowHeight() * _chunk.lineCount;

  @override
  Size computeDryLayout(BoxConstraints constraints) {
    final content =
        child?.getDryLayout(_childConstraints(constraints)) ??
        Size(0, _measureRowHeight() * _chunk.lineCount);
    return constraints.constrain(Size(_gutter + content.width, content.height));
  }

  @override
  double? computeDryBaseline(
    BoxConstraints constraints,
    TextBaseline baseline,
  ) => child?.getDryBaseline(_childConstraints(constraints), baseline);

  double _measureRowHeight() {
    final painter = _decoration.metrics.paint('0');
    final height = painter.height;
    painter.dispose();
    return height;
  }

  @override
  void performLayout() {
    _rowHeight = _measureRowHeight();
    final child = this.child;
    var content = Size(0, _rowHeight * _chunk.lineCount);

    if (child != null) {
      child.layout(_childConstraints(constraints), parentUsesSize: true);
      (child.parentData! as BoxParentData).offset = Offset(_gutter, 0);
      content = child.size;
    }

    size = constraints.constrain(Size(_gutter + content.width, content.height));
    _rows = _measureRows(child as RenderParagraph?);
    _layoutNumbers();
  }

  List<int> _measureRows(RenderParagraph? paragraph) {
    final lineCount = _chunk.lineCount;
    final rowCount = paragraph == null
        ? lineCount
        : math.max(lineCount, (paragraph.size.height / _rowHeight).round());

    if (paragraph == null || rowCount == lineCount) {
      return List.generate(lineCount + 1, (index) => index);
    }

    return [
      for (final start in _chunk.lineStarts)
        (paragraph
                    .getOffsetForCaret(TextPosition(offset: start), Rect.zero)
                    .dy /
                _rowHeight)
            .round(),
      rowCount,
    ];
  }

  void _layoutNumbers() {
    _numbers?.dispose();
    _numbers = null;
    final width = _decoration.numberWidth;
    if (width == null) return;

    // A blank row under each wrapped line keeps the next number aligned.
    final text = StringBuffer();
    final first = _decoration.numberOffset + _chunk.firstLine;
    for (var i = 0; i < _chunk.lineCount; i++) {
      if (i > 0) text.write('\n' * (_rows[i] - _rows[i - 1]));
      text.write(first + i);
    }

    _numbers = _decoration.metrics.paint(
      text.toString(),
      color: _decoration.numberColor,
      minWidth: width,
    );
  }

  @override
  void paint(PaintingContext context, Offset offset) {
    final highlighted = _decoration.highlightedLines;
    if (highlighted.isNotEmpty) {
      final paint = Paint()..color = _decoration.highlightColor;
      final first = _decoration.numberOffset + _chunk.firstLine;
      for (var i = 0; i < _chunk.lineCount; i++) {
        if (!highlighted.contains(first + i)) continue;
        context.canvas.drawRect(
          Rect.fromLTRB(
            offset.dx,
            offset.dy + _rows[i] * _rowHeight,
            offset.dx + size.width,
            offset.dy + _rows[i + 1] * _rowHeight,
          ),
          paint,
        );
      }
    }

    final numbers = _numbers;
    if (numbers != null) {
      final right = _decoration.numberWidth!;
      numbers.paint(context.canvas, offset + Offset(right - numbers.width, 0));
    }

    super.paint(context, offset);
  }

  @override
  void dispose() {
    _numbers?.dispose();
    super.dispose();
  }
}
