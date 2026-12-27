import 'dart:math' as math;

import 'package:flutter/rendering.dart';
import 'package:flutter/widgets.dart';

import 'package:flutter_syntax_highlighter/src/highlighted_code.dart';

/// Copies the selected range from the source code itself.
///
/// By default Flutter concatenates the text of each selected paragraph, which
/// drops the line breaks between them.
class CodeSelectionDelegate extends StaticSelectionContainerDelegate {
  String _code = '';
  List<int> _starts = const [];

  /// Updates the code that selections refer to.
  void update(String code, List<CodeChunk> chunks) {
    _code = code;
    // Empty paragraphs are not selectable, so they are never registered.
    _starts = [
      for (final chunk in chunks)
        if (chunk.length > 0) chunk.start,
    ];
  }

  @override
  SelectedContent? getSelectedContent() {
    // Paragraphs register one frame after the code changes.
    if (selectables.length != _starts.length) {
      return super.getSelectedContent();
    }

    int? low;
    int? high;
    for (var i = 0; i < selectables.length; i++) {
      final range = selectables[i].getSelection();
      if (range == null) continue;

      final int start =
          _starts[i] + math.min<int>(range.startOffset, range.endOffset);
      final int end =
          _starts[i] + math.max<int>(range.startOffset, range.endOffset);
      low = low == null ? start : math.min(low, start);
      high = high == null ? end : math.max(high, end);
    }

    if (low == null || high == null || low == high) return null;
    return SelectedContent(plainText: _code.substring(low, high));
  }
}
