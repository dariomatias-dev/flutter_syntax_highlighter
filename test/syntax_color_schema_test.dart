import 'package:flutter/painting.dart';
import 'package:flutter_syntax_highlighter/flutter_syntax_highlighter.dart';
import 'package:flutter_syntax_highlighter/src/highlighted_code.dart';
import 'package:flutter_syntax_highlighter/src/syntax_token.dart';
import 'package:flutter_syntax_highlighter/src/token_type.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  test('schemes with the same colors are equal', () {
    final copy = SyntaxThemes.dracula.copyWith();
    expect(copy, SyntaxThemes.dracula);
    expect(copy.hashCode, SyntaxThemes.dracula.hashCode);
    expect(copy, isNot(SyntaxThemes.nord));
  });

  test('copyWith replaces only the given colors', () {
    const red = Color(0xFFFF0000);
    final theme = SyntaxThemes.dracula.copyWith(annotationColor: red);
    expect(theme.annotationColor, red);
    expect(theme.baseColor, SyntaxThemes.dracula.baseColor);
    expect(theme.backgroundColor, SyntaxThemes.dracula.backgroundColor);
  });

  test('annotations fall back to the storage modifier color', () {
    const token = SyntaxToken(TokenType.annotation, '@override');
    expect(
      colorForToken(token, SyntaxThemes.dracula),
      SyntaxThemes.dracula.storageModifierColor,
    );
  });
}
