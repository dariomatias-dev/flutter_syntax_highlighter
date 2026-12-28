import 'package:flutter/material.dart';
import 'package:flutter/rendering.dart';

import 'package:flutter_syntax_highlighter/src/code_chunk_view.dart';
import 'package:flutter_syntax_highlighter/src/code_selection_delegate.dart';
import 'package:flutter_syntax_highlighter/src/copy_button.dart';
import 'package:flutter_syntax_highlighter/src/dart_tokenizer.dart';
import 'package:flutter_syntax_highlighter/src/highlighted_code.dart';
import 'package:flutter_syntax_highlighter/src/syntax_color_schema.dart';
import 'package:flutter_syntax_highlighter/src/syntax_themes.dart';
import 'package:flutter_syntax_highlighter/src/syntax_token.dart';

/// Displays Dart/Flutter source code with syntax highlighting.
class SyntaxHighlighter extends StatefulWidget {
  /// Creates a widget that highlights [code].
  const SyntaxHighlighter({
    super.key,
    required this.code,
    this.isDarkMode,
    this.darkColorSchema,
    this.lightColorSchema,
    this.fontSize = 14.0,
    this.lineHeight = 1.35,
    this.showLineNumbers = true,
    this.enableCodeSelection = true,
    this.maxCharCount,
    this.lineNumberOffset = 1,
    this.fontFamily = 'monospace',
    this.softWrap = true,
    this.highlightedLines = const {},
    this.showBackground = false,
    this.padding = EdgeInsets.zero,
    this.borderRadius = BorderRadius.zero,
    this.showCopyButton = false,
    this.onCopied,
  });

  /// The Dart/Flutter source code to be highlighted.
  final String code;

  /// Whether to use [darkColorSchema] instead of [lightColorSchema].
  ///
  /// Defaults to the brightness of the app's [Theme].
  final bool? isDarkMode;

  /// The syntax theme to use when the brightness is dark.
  final SyntaxColorSchema? darkColorSchema;

  /// The syntax theme to use when the brightness is light.
  final SyntaxColorSchema? lightColorSchema;

  /// Font size for the code.
  final double fontSize;

  /// Line height for the code.
  final double lineHeight;

  /// Whether to show line numbers.
  final bool showLineNumbers;

  /// Whether to enable code selection.
  final bool enableCodeSelection;

  /// Number of digits to reserve for line numbers.
  ///
  /// Defaults to the digits of the last line number.
  final int? maxCharCount;

  /// Initial value for line numbering.
  final int lineNumberOffset;

  /// Font family for the code and line numbers.
  ///
  /// Common monospaced fonts are used when it is not available.
  final String fontFamily;

  /// Whether long lines wrap. When false, the code scrolls horizontally.
  final bool softWrap;

  /// Lines to emphasize, identified by their displayed line number.
  final Set<int> highlightedLines;

  /// Whether to paint [SyntaxColorSchema.backgroundColor] behind the code.
  final bool showBackground;

  /// Space around the code, inside the background.
  final EdgeInsetsGeometry padding;

  /// Corner radius of the background.
  final BorderRadiusGeometry borderRadius;

  /// Whether to show a button that copies the whole code.
  final bool showCopyButton;

  /// Called after the copy button copies the code.
  final VoidCallback? onCopied;

  @override
  State<SyntaxHighlighter> createState() => _SyntaxHighlighterState();
}

class _SyntaxHighlighterState extends State<SyntaxHighlighter> {
  static const _lineNumberGap = 8.0;
  static const _fontFamilyFallback = [
    'Menlo',
    'Consolas',
    'Roboto Mono',
    'Courier New',
    'Courier',
    'monospace',
  ];

  final _selectionDelegate = CodeSelectionDelegate();
  final _scrollController = ScrollController();

  late String _displayedCode;
  late List<SyntaxToken> _tokens;
  late List<CodeChunk> _chunks;

  /// The colors used in [_chunks], or null when they are outdated.
  SyntaxColorSchema? _schema;

  @override
  void initState() {
    super.initState();
    _tokenize();
  }

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    _updateSchema();
  }

  @override
  void didUpdateWidget(SyntaxHighlighter oldWidget) {
    super.didUpdateWidget(oldWidget);

    if (oldWidget.code != widget.code) {
      _tokenize();
      _schema = null;
    }
    _updateSchema();
  }

  @override
  void dispose() {
    _selectionDelegate.dispose();
    _scrollController.dispose();
    super.dispose();
  }

  /// Colors the code again only when the code or its colors change.
  void _updateSchema() {
    final isDarkMode =
        widget.isDarkMode ?? Theme.of(context).brightness == Brightness.dark;
    final schema = isDarkMode
        ? widget.darkColorSchema ?? SyntaxThemes.vsCodeDark
        : widget.lightColorSchema ?? SyntaxThemes.vsCodeLight;
    if (schema == _schema) return;

    _schema = schema;
    _chunks = buildCodeChunks(_tokens, schema);
    _selectionDelegate.update(_displayedCode, _chunks);
  }

  void _tokenize() {
    final code = widget.code.replaceAll('\r\n', '\n');
    // A final line break ends the last line instead of starting another.
    _displayedCode = code.endsWith('\n')
        ? code.substring(0, code.length - 1)
        : code;
    _tokens = tokenizeDart(_displayedCode);
  }

  CodeTextMetrics _createMetrics(BuildContext context) {
    return CodeTextMetrics(
      style: TextStyle(
        fontFamily: widget.fontFamily,
        fontFamilyFallback: _fontFamilyFallback,
        fontSize: widget.fontSize,
        height: widget.lineHeight,
        fontWeight: MediaQuery.boldTextOf(context) ? FontWeight.bold : null,
      ),
      strutStyle: StrutStyle(
        fontFamily: widget.fontFamily,
        fontFamilyFallback: _fontFamilyFallback,
        fontSize: widget.fontSize,
        height: widget.lineHeight,
        forceStrutHeight: true,
      ),
      textScaler: MediaQuery.textScalerOf(context),
    );
  }

  double _measureNumberWidth(CodeTextMetrics metrics) {
    final lastNumber =
        widget.lineNumberOffset +
        _chunks.last.firstLine +
        _chunks.last.lineCount -
        1;
    final digits = widget.maxCharCount ?? '$lastNumber'.length;
    final painter = metrics.paint('0' * digits);
    final width = painter.width;
    painter.dispose();
    return width;
  }

  @override
  Widget build(BuildContext context) {
    final schema = _schema!;
    final metrics = _createMetrics(context);
    final decoration = CodeLineDecoration(
      metrics: metrics,
      numberOffset: widget.lineNumberOffset,
      numberColor: schema.lineNumberColor,
      numberWidth: widget.showLineNumbers ? _measureNumberWidth(metrics) : null,
      numberGap: _lineNumberGap,
      highlightedLines: widget.highlightedLines,
      highlightColor:
          schema.highlightedLineColor ??
          schema.baseColor.withValues(alpha: 0.12),
    );

    Widget content = Directionality(
      textDirection: TextDirection.ltr,
      child: widget.softWrap
          ? _buildWrapped(schema, metrics, decoration)
          : _buildScrollable(schema, metrics, decoration),
    );
    if (widget.enableCodeSelection) content = SelectionArea(child: content);

    content = Padding(padding: widget.padding, child: content);

    if (widget.showCopyButton) {
      content = Stack(
        children: [
          ConstrainedBox(
            // Keeps the whole button tappable over short code.
            constraints: const BoxConstraints(
              minHeight: kMinInteractiveDimension,
            ),
            child: content,
          ),
          PositionedDirectional(
            top: 0,
            end: 0,
            child: CopyButton(
              code: widget.code,
              color: schema.baseColor,
              onCopied: widget.onCopied,
            ),
          ),
        ],
      );
    }

    final background = schema.backgroundColor;
    if (widget.showBackground && background != null) {
      content = ColoredBox(color: background, child: content);
    }

    return widget.borderRadius == BorderRadius.zero
        ? content
        : ClipRRect(borderRadius: widget.borderRadius, child: content);
  }

  Widget _buildWrapped(
    SyntaxColorSchema schema,
    CodeTextMetrics metrics,
    CodeLineDecoration decoration,
  ) {
    return _buildSelectable(
      CrossAxisAlignment.stretch,
      (chunk, registrar, selectionColor) => CodeChunkView(
        chunk: chunk,
        decoration: decoration,
        child: _buildText(chunk, schema, metrics, registrar, selectionColor),
      ),
    );
  }

  /// Scrolls the code horizontally while the line numbers stay in place.
  Widget _buildScrollable(
    SyntaxColorSchema schema,
    CodeTextMetrics metrics,
    CodeLineDecoration decoration,
  ) {
    return Stack(
      children: [
        Positioned.fill(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              for (final chunk in _chunks)
                CodeChunkView(chunk: chunk, decoration: decoration),
            ],
          ),
        ),
        Padding(
          padding: EdgeInsets.only(left: decoration.gutterWidth),
          child: Scrollbar(
            controller: _scrollController,
            child: SingleChildScrollView(
              controller: _scrollController,
              scrollDirection: Axis.horizontal,
              child: _buildSelectable(
                CrossAxisAlignment.start,
                (chunk, registrar, selectionColor) => _buildText(
                  chunk,
                  schema,
                  metrics,
                  registrar,
                  selectionColor,
                ),
              ),
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildSelectable(
    CrossAxisAlignment alignment,
    Widget Function(
      CodeChunk chunk,
      SelectionRegistrar? registrar,
      Color selectionColor,
    )
    buildChunk,
  ) {
    return SelectionContainer(
      delegate: _selectionDelegate,
      child: Builder(
        builder: (context) {
          final registrar = SelectionContainer.maybeOf(context);
          final selectionColor =
              DefaultSelectionStyle.of(context).selectionColor ??
              DefaultSelectionStyle.defaultColor;

          return Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: alignment,
            children: [
              for (final chunk in _chunks)
                buildChunk(chunk, registrar, selectionColor),
            ],
          );
        },
      ),
    );
  }

  /// Uses [RichText] because the selection of a [Text] with several spans does
  /// not reliably report the offsets needed by [CodeSelectionDelegate].
  RichText _buildText(
    CodeChunk chunk,
    SyntaxColorSchema schema,
    CodeTextMetrics metrics,
    SelectionRegistrar? registrar,
    Color selectionColor,
  ) {
    return RichText(
      text: TextSpan(
        style: metrics.style.copyWith(color: schema.baseColor),
        children: [chunk.span],
      ),
      softWrap: widget.softWrap,
      strutStyle: metrics.strutStyle,
      textScaler: metrics.textScaler,
      selectionRegistrar: registrar,
      selectionColor: selectionColor,
    );
  }
}
