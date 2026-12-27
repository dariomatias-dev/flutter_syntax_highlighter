import 'package:flutter/painting.dart';

import 'package:flutter_syntax_highlighter/src/syntax_color_schema.dart';
import 'package:flutter_syntax_highlighter/src/syntax_token.dart';
import 'package:flutter_syntax_highlighter/src/token_type.dart';

/// A group of consecutive lines rendered as a single paragraph.
class CodeChunk {
  const CodeChunk({
    required this.span,
    required this.start,
    required this.length,
    required this.firstLine,
    required this.lineStarts,
  });

  /// The colored text, without the line break that ends the chunk.
  final TextSpan span;

  /// The offset of this chunk in the source code.
  final int start;

  /// The number of characters in this chunk.
  final int length;

  /// The zero-based index of the first line.
  final int firstLine;

  /// The offset of each line, relative to [start].
  final List<int> lineStarts;

  /// The number of lines in this chunk.
  int get lineCount => lineStarts.length;
}

/// Colors [tokens] and splits them into chunks of up to [linesPerChunk] lines.
///
/// One paragraph per line makes long code slow to build, while a single
/// paragraph makes it slow to lay out. Chunks avoid both.
List<CodeChunk> buildCodeChunks(
  List<SyntaxToken> tokens,
  SyntaxColorSchema schema, {
  int linesPerChunk = 100,
}) {
  final chunks = <CodeChunk>[];
  final run = StringBuffer();
  var spans = <TextSpan>[];
  var lineStarts = <int>[0];
  var firstLine = 0;
  var chunkStart = 0;
  var offset = 0;
  Color? runColor;

  void flushRun() {
    if (run.isEmpty) return;
    spans.add(
      TextSpan(
        text: run.toString(),
        style: TextStyle(color: runColor),
      ),
    );
    run.clear();
  }

  void closeChunk() {
    flushRun();
    chunks.add(
      CodeChunk(
        span: TextSpan(children: spans),
        start: chunkStart,
        length: offset - chunkStart,
        firstLine: firstLine,
        lineStarts: lineStarts,
      ),
    );
  }

  for (final token in tokens) {
    // Whitespace has no visible color, so it extends the current run.
    if (token.value.trim().isNotEmpty) {
      final color = colorForToken(token, schema);
      if (color != runColor) {
        flushRun();
        runColor = color;
      }
    }

    var position = 0;
    while (true) {
      final lineBreak = token.value.indexOf('\n', position);
      final end = lineBreak == -1 ? token.value.length : lineBreak;
      run.write(token.value.substring(position, end));
      offset += end - position;
      if (lineBreak == -1) break;

      if (lineStarts.length == linesPerChunk) {
        closeChunk();
        offset++;
        firstLine += linesPerChunk;
        chunkStart = offset;
        spans = <TextSpan>[];
        lineStarts = <int>[0];
      } else {
        run.write('\n');
        offset++;
        lineStarts.add(offset - chunkStart);
      }
      position = lineBreak + 1;
    }
  }

  closeChunk();
  return chunks;
}

/// The color of [token] in [schema].
Color colorForToken(SyntaxToken token, SyntaxColorSchema schema) {
  return switch (token.type) {
    TokenType.identifier || TokenType.newline => schema.baseColor,
    TokenType.keyword => schema.keywordColor,
    TokenType.specialKeyword => schema.specialKeywordColor,
    TokenType.storageModifier => schema.storageModifierColor,
    TokenType.type => schema.typeColor,
    TokenType.function => schema.functionColor,
    TokenType.literal => schema.literalColor,
    TokenType.comment => schema.commentColor,
    TokenType.annotation =>
      schema.annotationColor ?? schema.storageModifierColor,
    TokenType.punctuation => schema.punctuationColor,
    TokenType.string => schema.stringColor,
    TokenType.number => schema.numberColor,
    TokenType.variable => schema.variableColor,
    TokenType.bracket => switch (token.level % 3) {
      0 => schema.bracket1Color,
      1 => schema.bracket2Color,
      _ => schema.bracket3Color,
    },
  };
}
