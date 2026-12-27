import 'package:flutter/material.dart';

import 'package:flutter_syntax_highlighter/src/dart_tokenizer.dart';
import 'package:flutter_syntax_highlighter/src/syntax_color_schema.dart';
import 'package:flutter_syntax_highlighter/src/syntax_token.dart';
import 'package:flutter_syntax_highlighter/src/token_type.dart';

/// A syntax highlighter that tokenizes and Colors source code.
///
/// This class parses a source code string into a list of Colord tokens
/// for syntax highlighting purposes.
class Highlighter {
  /// The theme that defines the Colors for different token types.
  final SyntaxColorSchema syntaxColorSchema;

  /// Creates a new [Highlighter] instance.
  ///
  /// The [syntaxColorSchema] provides the [Color] for each token type.
  Highlighter(this.syntaxColorSchema);

  /// Gets the [Color] for a given [SyntaxToken] based on the theme.
  ///
  /// The color is determined by the token's [TokenType]. For brackets,
  /// the nesting level is used to cycle through three different colors.
  Color getColorForToken(SyntaxToken token) {
    switch (token.type) {
      case TokenType.bracket:
        final level = token.level % 3;
        if (level == 0) return syntaxColorSchema.bracket1Color;
        if (level == 1) return syntaxColorSchema.bracket2Color;
        return syntaxColorSchema.bracket3Color;

      case TokenType.keyword:
        return syntaxColorSchema.keywordColor;
      case TokenType.specialKeyword:
        return syntaxColorSchema.specialKeywordColor;
      case TokenType.storageModifier:
        return syntaxColorSchema.storageModifierColor;
      case TokenType.type:
        return syntaxColorSchema.typeColor;
      case TokenType.function:
        return syntaxColorSchema.functionColor;
      case TokenType.comment:
        return syntaxColorSchema.commentColor;
      case TokenType.annotation:
        return syntaxColorSchema.annotationColor ??
            syntaxColorSchema.storageModifierColor;
      case TokenType.string:
        return syntaxColorSchema.stringColor;
      case TokenType.number:
        return syntaxColorSchema.numberColor;
      case TokenType.literal:
        return syntaxColorSchema.literalColor;
      case TokenType.variable:
        return syntaxColorSchema.variableColor;
      case TokenType.punctuation:
        return syntaxColorSchema.punctuationColor;
      case TokenType.identifier:
      case TokenType.newline:
        return syntaxColorSchema.baseColor;
    }
  }

  /// Splits [source] into [SyntaxToken]s.
  List<SyntaxToken> tokenize(String source) => tokenizeDart(source);
}
