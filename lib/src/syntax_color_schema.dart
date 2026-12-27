import 'package:flutter/foundation.dart';
import 'package:flutter/painting.dart';

/// The colors used to highlight each kind of token.
///
/// To create a custom theme, instantiate this class, extend it, or adapt an
/// existing theme with [copyWith].
///
/// ### Example
/// ```dart
/// class MyCustomTheme extends SyntaxColorSchema {
///   const MyCustomTheme()
///       : super(
///           baseColor: const Color(0xFFFFFFFF),
///           commentColor: const Color(0xFF9E9E9E),
///           keywordColor: const Color(0xFF82AAFF),
///           // ... other colors
///         );
/// }
/// ```
@immutable
class SyntaxColorSchema {
  /// Creates a color scheme.
  const SyntaxColorSchema({
    required this.baseColor,
    required this.lineNumberColor,
    required this.keywordColor,
    required this.specialKeywordColor,
    required this.storageModifierColor,
    required this.typeColor,
    required this.functionColor,
    required this.literalColor,
    required this.commentColor,
    required this.punctuationColor,
    required this.stringColor,
    required this.numberColor,
    required this.bracket1Color,
    required this.bracket2Color,
    required this.bracket3Color,
    required this.variableColor,
    this.backgroundColor,
    this.annotationColor,
    this.highlightedLineColor,
  });

  /// Base color applied to code fragments that do not have a specific color.
  final Color baseColor;

  /// Color assigned to line numbers displayed in the side gutter.
  final Color lineNumberColor;

  /// Color for language keywords (e.g., `if`, `for`, `while`, `class`, `void`).
  final Color keywordColor;

  /// Color for special keywords that modify control flow.
  ///
  /// Examples: `return`, `await`, `yield`, `break`.
  /// Can match [keywordColor] if the theme does not differentiate.
  final Color specialKeywordColor;

  /// Color applied to storage modifiers (e.g., `const`, `final`, `static`).
  final Color storageModifierColor;

  /// Color for type names, including native types and user-defined classes
  /// (e.g., `int`, `String`, `List`, `MyClass`).
  final Color typeColor;

  /// Color used for function and method names.
  final Color functionColor;

  /// Color for language literals (e.g., `true`, `false`, `null`).
  final Color literalColor;

  /// Color applied to code comments.
  final Color commentColor;

  /// Color for punctuation characters (e.g., comma, semicolon, colon).
  final Color punctuationColor;

  /// Color applied to string literals (e.g., `"Hello, World!"`).
  final Color stringColor;

  /// Color used for numeric literals (e.g., `123`, `0.5`, `0xFF`).
  final Color numberColor;

  /// Color for the first type of brackets.
  final Color bracket1Color;

  /// Color for the second type of brackets.
  final Color bracket2Color;

  /// Color for the third type of brackets.
  final Color bracket3Color;

  /// Color applied to variables, including local variables, parameters,
  /// and class attributes.
  final Color variableColor;

  /// Color painted behind the code when the widget shows its background.
  final Color? backgroundColor;

  /// Color for annotations (e.g., `@override`).
  ///
  /// Defaults to [storageModifierColor].
  final Color? annotationColor;

  /// Color painted behind highlighted lines.
  ///
  /// Defaults to a translucent [baseColor].
  final Color? highlightedLineColor;

  /// Creates a copy of this scheme with the given colors replaced.
  SyntaxColorSchema copyWith({
    Color? baseColor,
    Color? lineNumberColor,
    Color? keywordColor,
    Color? specialKeywordColor,
    Color? storageModifierColor,
    Color? typeColor,
    Color? functionColor,
    Color? literalColor,
    Color? commentColor,
    Color? punctuationColor,
    Color? stringColor,
    Color? numberColor,
    Color? bracket1Color,
    Color? bracket2Color,
    Color? bracket3Color,
    Color? variableColor,
    Color? backgroundColor,
    Color? annotationColor,
    Color? highlightedLineColor,
  }) {
    return SyntaxColorSchema(
      baseColor: baseColor ?? this.baseColor,
      lineNumberColor: lineNumberColor ?? this.lineNumberColor,
      keywordColor: keywordColor ?? this.keywordColor,
      specialKeywordColor: specialKeywordColor ?? this.specialKeywordColor,
      storageModifierColor: storageModifierColor ?? this.storageModifierColor,
      typeColor: typeColor ?? this.typeColor,
      functionColor: functionColor ?? this.functionColor,
      literalColor: literalColor ?? this.literalColor,
      commentColor: commentColor ?? this.commentColor,
      punctuationColor: punctuationColor ?? this.punctuationColor,
      stringColor: stringColor ?? this.stringColor,
      numberColor: numberColor ?? this.numberColor,
      bracket1Color: bracket1Color ?? this.bracket1Color,
      bracket2Color: bracket2Color ?? this.bracket2Color,
      bracket3Color: bracket3Color ?? this.bracket3Color,
      variableColor: variableColor ?? this.variableColor,
      backgroundColor: backgroundColor ?? this.backgroundColor,
      annotationColor: annotationColor ?? this.annotationColor,
      highlightedLineColor: highlightedLineColor ?? this.highlightedLineColor,
    );
  }

  List<Color?> get _colors => [
    baseColor,
    lineNumberColor,
    keywordColor,
    specialKeywordColor,
    storageModifierColor,
    typeColor,
    functionColor,
    literalColor,
    commentColor,
    punctuationColor,
    stringColor,
    numberColor,
    bracket1Color,
    bracket2Color,
    bracket3Color,
    variableColor,
    backgroundColor,
    annotationColor,
    highlightedLineColor,
  ];

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is SyntaxColorSchema && listEquals(other._colors, _colors);

  @override
  int get hashCode => Object.hashAll(_colors);
}
