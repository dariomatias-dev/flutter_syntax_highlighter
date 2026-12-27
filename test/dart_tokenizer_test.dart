import 'dart:math';

import 'package:flutter_syntax_highlighter/src/dart_tokenizer.dart';
import 'package:flutter_syntax_highlighter/src/token_type.dart';
import 'package:flutter_test/flutter_test.dart';

String _join(String source) => tokenizeDart(source).map((t) => t.value).join();

/// The non-blank tokens as `type(value)`.
List<String> _tokens(String source) => [
  for (final token in tokenizeDart(source))
    if (token.value.trim().isNotEmpty) '$token',
];

TokenType _typeOf(String word, String source) =>
    tokenizeDart(source).firstWhere((t) => t.value == word).type;

void main() {
  group('preserves the source', () {
    const samples = {
      'empty code': '',
      'blank lines': '\n\n',
      'windows line breaks': 'a\r\nb',
      'line break inside an interpolation': "'\${a\n+ b}'",
      'unclosed interpolation': r"'${a",
      'unclosed string': "'abc\nint x;",
      'unclosed multi-line string': "'''abc\nint x;",
      'unclosed comment': '/* a\nb',
      'trailing backslash': r"'a\",
      'escaped line break': "'a\\\nb",
      'unbalanced brackets': ')}]({[',
      'non-ASCII text': "ação 😀 // é 😀\n'😀'",
      'lone symbols': r'@ # $ \ `',
    };

    samples.forEach((name, source) {
      test(name, () => expect(_join(source), source));
    });

    test('random fragments', () {
      const pieces = [
        "'", '"', "'''", '"""', r'$', r'${', '{', '}', '(', ')', '\n', '\r', //
        r'\',
        '/*',
        '*/',
        '//',
        'r',
        'a',
        'get ',
        '@',
        '.',
        '1',
        '0x',
        '_',
        '😀',
      ];
      final random = Random(1);
      for (var i = 0; i < 5000; i++) {
        final source = [
          for (var j = random.nextInt(20); j >= 0; j--)
            pieces[random.nextInt(pieces.length)],
        ].join();
        expect(_join(source), source);
      }
    });
  });

  group('strings', () {
    test('raw strings are not interpolated', () {
      expect(_tokens(r"r'\d$x' y"), [r"string(r'\d$x')", 'variable(y)']);
    });

    test('interpolated expressions can contain braces and strings', () {
      expect(_tokens(r"'${m['}']}' z"), [
        "string(')",
        r'punctuation(${)',
        'variable(m)',
        'bracket([)',
        "string('}')",
        'bracket(])',
        'punctuation(})',
        "string(')",
        'variable(z)',
      ]);
    });

    test('nested interpolations', () {
      expect(_tokens(r"'${'${a}'}' b").last, 'variable(b)');
    });

    test('simple interpolation stops at a dollar sign', () {
      expect(_tokens(r"'$a$b'"), [
        "string(')",
        r'punctuation($)',
        'variable(a)',
        r'punctuation($)',
        'variable(b)',
        "string(')",
      ]);
    });

    test('an unclosed string ends with its line', () {
      expect(_tokens("'abc\nint x;").sublist(1), [
        'type(int)',
        'variable(x)',
        'punctuation(;)',
      ]);
    });

    test('escaped quotes and dollars', () {
      expect(_tokens(r"'\'\$a'"), [r"string('\'\$a')"]);
    });
  });

  test('numbers', () {
    for (final number in [
      '42',
      '3.14',
      '0xFF',
      '1e10',
      '1.5e-3',
      '1_000',
      '.5',
    ]) {
      expect(_tokens(number), ['number($number)']);
    }
    expect(_tokens('1.toString()').first, 'number(1)');
  });

  test('block comments can be nested', () {
    expect(_tokens('/* a /* b */ c */ d'), [
      'comment(/* a /* b */ c */)',
      'variable(d)',
    ]);
  });

  test('annotations', () {
    expect(_tokens('@override'), ['annotation(@override)']);
    expect(_tokens('@meta.Since("1")').first, 'annotation(@meta.Since)');
  });

  test('identifiers containing dollar signs', () {
    expect(_tokens(r'_$Foo $foo'), [r'type(_$Foo)', r'variable($foo)']);
  });

  test('declaration keywords', () {
    const declarations = {
      'sealed': 'sealed class A {}',
      'mixin': 'mixin B {}',
      'get': 'int get x => 1;',
      'set': 'set x(int v) {}',
      'on': 'mixin B on A {}',
      'of': "part of 'a.dart';",
      'operator': 'bool operator ==(Object o) => true;',
      'library': 'library;',
      'required': 'f({required this.x}) {}',
    };
    declarations.forEach((word, source) {
      expect(_typeOf(word, source), TokenType.specialKeyword, reason: source);
    });
    expect(_typeOf('when', 'case A when a > 1:'), TokenType.storageModifier);
    expect(_typeOf('dynamic', 'dynamic x;'), TokenType.type);
  });

  test('contextual keywords used as names', () {
    const names = {
      'get': 'map.get (x)',
      'of': 'Theme.of(context)',
      'on': 'f(on: a)',
      'set': 'for (final set in sets) {}',
      'show': 'show(x)',
      'when': 'when(mock.call())',
      'part': 'part = 1;',
      'library': 'final String library;',
    };
    names.forEach((word, source) {
      expect(
        _typeOf(word, source),
        isIn([TokenType.variable, TokenType.function]),
        reason: source,
      );
    });
  });

  test('bracket nesting levels restart inside interpolations', () {
    final levels = [
      for (final token in tokenizeDart(r"([{'${(a)}'}])"))
        if (token.type == TokenType.bracket) token.level,
    ];
    expect(levels, [0, 1, 2, 0, 0, 2, 1, 0]);
  });

  test('time grows linearly with the code', () {
    String code(int lines) =>
        List.filled(lines, "final x = foo('hello \$world', 42);").join('\n');
    int best(String source) {
      var best = 1 << 30;
      for (var i = 0; i < 5; i++) {
        final watch = Stopwatch()..start();
        tokenizeDart(source);
        best = min(best, watch.elapsedMicroseconds);
      }
      return best;
    }

    final small = code(5000);
    final large = code(40000);
    best(small);
    // 8 times the code: linear is about 8x, quadratic is about 64x.
    expect(best(large) / best(small), lessThan(24));
  });
}
