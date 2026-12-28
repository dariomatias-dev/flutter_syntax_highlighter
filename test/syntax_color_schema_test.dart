import 'package:flutter/painting.dart';
import 'package:flutter_syntax_highlighter/flutter_syntax_highlighter.dart';
import 'package:flutter_syntax_highlighter/src/highlighted_code.dart';
import 'package:flutter_syntax_highlighter/src/syntax_token.dart';
import 'package:flutter_syntax_highlighter/src/token_type.dart';
import 'package:flutter_test/flutter_test.dart';

/// The WCAG contrast ratio between two colors.
double _contrast(Color a, Color b) {
  final first = a.computeLuminance() + 0.05;
  final second = b.computeLuminance() + 0.05;
  return first > second ? first / second : second / first;
}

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

  group('accessible themes have a contrast of at least 4.5:1', () {
    const themes = {
      'a11yDark': SyntaxThemes.a11yDark,
      'a11yLight': SyntaxThemes.a11yLight,
      'darkHighContrast': SyntaxThemes.darkHighContrast,
      'lightHighContrast': SyntaxThemes.lightHighContrast,
    };

    themes.forEach((name, theme) {
      test(name, () {
        for (final type in TokenType.values) {
          for (var level = 0; level < 3; level++) {
            final color = colorForToken(
              SyntaxToken(type, '', level: level),
              theme,
            );
            expect(
              _contrast(color, theme.backgroundColor!),
              greaterThanOrEqualTo(4.5),
              reason: type.name,
            );
          }
        }
        expect(
          _contrast(theme.lineNumberColor, theme.backgroundColor!),
          greaterThanOrEqualTo(4.5),
          reason: 'line numbers',
        );
      });
    });
  });

  test('annotations fall back to the storage modifier color', () {
    const token = SyntaxToken(TokenType.annotation, '@override');
    expect(
      colorForToken(token, SyntaxThemes.dracula),
      SyntaxThemes.dracula.storageModifierColor,
    );
  });
}
