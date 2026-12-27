import 'package:flutter_syntax_highlighter/src/token_type.dart';

/// A slice of source code with its syntactic category.
class SyntaxToken {
  const SyntaxToken(this.type, this.value, {this.level = 0});

  /// The category of this token.
  final TokenType type;

  /// The exact source text of this token.
  final String value;

  /// The nesting depth, used only by [TokenType.bracket].
  final int level;

  @override
  String toString() => '${type.name}($value)';
}
