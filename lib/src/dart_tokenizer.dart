import 'package:flutter_syntax_highlighter/src/syntax_token.dart';
import 'package:flutter_syntax_highlighter/src/token_type.dart';

/// Splits Dart source code into tokens for highlighting.
///
/// Concatenating the value of every returned token always yields [source],
/// even when the code is incomplete or invalid.
List<SyntaxToken> tokenizeDart(String source) => _DartScanner(source).scan();

/// Words that are always keywords, except after a `.`.
const Map<String, TokenType> _reservedWords = {
  'as': TokenType.keyword,
  'is': TokenType.keyword,
  'in': TokenType.keyword,
  'assert': TokenType.specialKeyword,
  'class': TokenType.specialKeyword,
  'const': TokenType.specialKeyword,
  'enum': TokenType.specialKeyword,
  'extends': TokenType.specialKeyword,
  'final': TokenType.specialKeyword,
  'new': TokenType.specialKeyword,
  'super': TokenType.specialKeyword,
  'this': TokenType.specialKeyword,
  'var': TokenType.specialKeyword,
  'void': TokenType.specialKeyword,
  'with': TokenType.specialKeyword,
  'async': TokenType.storageModifier,
  'await': TokenType.storageModifier,
  'break': TokenType.storageModifier,
  'case': TokenType.storageModifier,
  'catch': TokenType.storageModifier,
  'continue': TokenType.storageModifier,
  'default': TokenType.storageModifier,
  'do': TokenType.storageModifier,
  'else': TokenType.storageModifier,
  'finally': TokenType.storageModifier,
  'for': TokenType.storageModifier,
  'if': TokenType.storageModifier,
  'rethrow': TokenType.storageModifier,
  'return': TokenType.storageModifier,
  'switch': TokenType.storageModifier,
  'throw': TokenType.storageModifier,
  'try': TokenType.storageModifier,
  'while': TokenType.storageModifier,
  'yield': TokenType.storageModifier,
  'bool': TokenType.type,
  'double': TokenType.type,
  'dynamic': TokenType.type,
  'int': TokenType.type,
  'num': TokenType.type,
  'true': TokenType.literal,
  'false': TokenType.literal,
  'null': TokenType.literal,
};

/// Words that Dart also accepts as ordinary names (`map.get`, `on: value`).
///
/// They are keywords only when followed by something they can introduce.
const Set<String> _contextualWords = {
  'abstract',
  'base',
  'covariant',
  'deferred',
  'export',
  'extension',
  'external',
  'factory',
  'get',
  'hide',
  'implements',
  'import',
  'interface',
  'late',
  'library',
  'mixin',
  'on',
  'part',
  'required',
  'sealed',
  'set',
  'show',
  'static',
  'typedef',
};

final RegExp _typeName = RegExp(r'^[_$]*[A-Z][a-zA-Z0-9$]*$');

final RegExp _number = RegExp(
  r'0[xX][0-9a-fA-F]+(?:_+[0-9a-fA-F]+)*'
  r'|(?:\d+(?:_+\d+)*)?\.\d+(?:_+\d+)*(?:[eE][+-]?\d+(?:_+\d+)*)?'
  r'|\d+(?:_+\d+)*(?:[eE][+-]?\d+(?:_+\d+)*)?',
);

final RegExp _annotation = RegExp(
  r'@[a-zA-Z_$][a-zA-Z0-9_$]*(?:\.[a-zA-Z_$][a-zA-Z0-9_$]*)*',
);

final RegExp _overridableOperator = RegExp(
  r'\s*(?:==|<<|<=?|>>>?|>=?|[+\-*%&|^~]|~?/|\[\]=?)\s*\(',
);

/// What can follow a contextual keyword: a name that is not itself an
/// operator keyword, a string (`import '...'`), an annotation, or a record
/// type separated by whitespace (`late (int, int) pair`).
final RegExp _contextualFollower = RegExp(
  r'''\s+(?!(?:as|is|in)\b)[a-zA-Z_$(@]|\s*['"]''',
);

final RegExp _guardFollower = RegExp(r'\s+(?!(?:as|is|in)\b)[^\s=;,.:?)\]}]');

/// A string literal whose interpolation is currently being scanned.
class _OpenString {
  _OpenString(this.quote, this.outerLevel, this.outerBraces);

  final String quote;
  final int outerLevel;
  final int outerBraces;
}

class _DartScanner {
  _DartScanner(this.source);

  final String source;
  final List<SyntaxToken> _tokens = [];
  final List<_OpenString> _openStrings = [];

  int _index = 0;
  int _level = 0;

  /// Unclosed `{` since the start of the code or current interpolation.
  int _braces = 0;

  /// Whether the last meaningful token was a member access dot.
  bool _afterDot = false;

  List<SyntaxToken> scan() {
    while (_index < source.length) {
      final wasAfterDot = _afterDot;
      _afterDot = false;
      _scanToken(wasAfterDot);
    }

    return _tokens;
  }

  void _emit(TokenType type, int end, {int level = 0}) {
    _tokens.add(SyntaxToken(type, source.substring(_index, end), level: level));
    _index = end;
  }

  void _scanToken(bool wasAfterDot) {
    final char = source.codeUnitAt(_index);

    if (char == _Char.newline) {
      _afterDot = wasAfterDot;
      _emit(TokenType.newline, _index + 1);
    } else if (_isBlank(char)) {
      _afterDot = wasAfterDot;
      _emit(TokenType.identifier, _skipWhile(_index + 1, _isBlank));
    } else if (_isIdentifierStart(char)) {
      _scanWord(wasAfterDot);
    } else if (_isDigit(char) ||
        (char == _Char.dot && _isDigit(_charAt(_index + 1)))) {
      _emit(TokenType.number, _number.matchAsPrefix(source, _index)!.end);
    } else if (char == _Char.singleQuote || char == _Char.doubleQuote) {
      _openString(quoteStart: _index);
    } else if (char == _Char.slash && _charAt(_index + 1) == _Char.slash) {
      final end = source.indexOf('\n', _index);
      _emit(TokenType.comment, end == -1 ? source.length : end);
    } else if (char == _Char.slash && _charAt(_index + 1) == _Char.asterisk) {
      _emit(TokenType.comment, _blockCommentEnd());
    } else if (char == _Char.at) {
      final match = _annotation.matchAsPrefix(source, _index);
      if (match == null) {
        _emit(TokenType.identifier, _index + 1);
      } else {
        _emit(TokenType.annotation, match.end);
      }
    } else if (_isOpeningBracket(char)) {
      if (char == _Char.openBrace) _braces++;
      _emit(TokenType.bracket, _index + 1, level: _level++);
    } else if (_isClosingBracket(char)) {
      _scanClosingBracket(char);
    } else if (_isPunctuation(char)) {
      // A spread (`...`) is not a member access.
      _afterDot = char == _Char.dot && !source.startsWith('...', _index);
      final isSpread = char == _Char.dot && !_afterDot;
      _emit(TokenType.punctuation, _index + (isSpread ? 3 : 1));
    } else {
      // Keeps surrogate pairs and combining characters in a single token.
      _emit(TokenType.identifier, _skipWhile(_index + 1, _isNonAscii));
    }
  }

  void _scanWord(bool wasAfterDot) {
    final end = _skipWhile(_index + 1, _isIdentifierPart);
    final word = source.substring(_index, end);
    final next = _charAt(end);

    if (word == 'r' &&
        (next == _Char.singleQuote || next == _Char.doubleQuote)) {
      _openString(quoteStart: end, isRaw: true);
      return;
    }

    _emit(_classifyWord(word, end, wasAfterDot), end);
  }

  TokenType _classifyWord(String word, int end, bool wasAfterDot) {
    if (!wasAfterDot) {
      final reserved = _reservedWords[word];
      if (reserved != null) return reserved;

      if (_contextualWords.contains(word) &&
          _contextualFollower.matchAsPrefix(source, end) != null) {
        return TokenType.specialKeyword;
      }
      if (word == 'library' &&
          _charAt(end) == _Char.semicolon &&
          (_tokens.isEmpty || _tokens.last.type == TokenType.newline)) {
        return TokenType.specialKeyword;
      }
      if (word == 'of' && _isAfterPart) return TokenType.specialKeyword;
      if (word == 'operator' &&
          _overridableOperator.matchAsPrefix(source, end) != null) {
        return TokenType.specialKeyword;
      }
      if (word == 'when' && _guardFollower.matchAsPrefix(source, end) != null) {
        return TokenType.storageModifier;
      }
      if (word == 'sync' && _charAt(end) == _Char.asterisk) {
        return TokenType.storageModifier;
      }
    } else if (word == 'new') {
      // Constructor tear-off: `Foo.new`.
      return TokenType.specialKeyword;
    }

    if (_typeName.hasMatch(word)) return TokenType.type;
    if (_charAt(end) == _Char.openParen) return TokenType.function;
    return TokenType.variable;
  }

  bool get _isAfterPart =>
      _tokens.length > 1 && _tokens[_tokens.length - 2].value == 'part';

  void _scanClosingBracket(int char) {
    if (char == _Char.closeBrace) {
      if (_braces == 0 && _openStrings.isNotEmpty) {
        final string = _openStrings.removeLast();
        _level = string.outerLevel;
        _braces = string.outerBraces;
        _emit(TokenType.punctuation, _index + 1);
        _scanStringContent(string.quote, _index);
        return;
      }
      if (_braces > 0) _braces--;
    }

    if (_level > 0) _level--;
    _emit(TokenType.bracket, _index + 1, level: _level);
  }

  void _openString({required int quoteStart, bool isRaw = false}) {
    final char = source[quoteStart];
    final triple = char * 3;
    final quote = source.startsWith(triple, quoteStart) ? triple : char;

    _scanStringContent(quote, quoteStart + quote.length, isRaw: isRaw);
  }

  /// Scans string text from [position] until the string or its line ends, or
  /// until an interpolated expression starts.
  ///
  /// The pending token starts at [_index], which may be before [position].
  void _scanStringContent(String quote, int position, {bool isRaw = false}) {
    final isMultiline = quote.length == 3;

    void emitPending() {
      if (position > _index) _emit(TokenType.string, position);
    }

    while (position < source.length) {
      final char = source.codeUnitAt(position);

      if (source.startsWith(quote, position)) {
        _emit(TokenType.string, position + quote.length);
        return;
      }

      // An unterminated string must not swallow the following lines.
      if (char == _Char.newline && !isMultiline) break;

      if (!isRaw && char == _Char.backslash) {
        final escaped = _charAt(position + 1);
        final hasEscaped =
            escaped != -1 && (escaped != _Char.newline || isMultiline);
        position += hasEscaped ? 2 : 1;
        continue;
      }

      if (!isRaw && char == _Char.dollar) {
        final next = _charAt(position + 1);

        if (next == _Char.openBrace) {
          emitPending();
          _emit(TokenType.punctuation, position + 2);
          _openStrings.add(_OpenString(quote, _level, _braces));
          _level = 0;
          _braces = 0;
          return;
        }

        if (_isIdentifierStart(next) && next != _Char.dollar) {
          emitPending();
          _emit(TokenType.punctuation, position + 1);
          final end = _skipWhile(
            _index,
            (c) => _isIdentifierPart(c) && c != _Char.dollar,
          );
          _emit(
            source.substring(_index, end) == 'this'
                ? TokenType.specialKeyword
                : TokenType.variable,
            end,
          );
          position = _index;
          continue;
        }
      }

      position++;
    }

    emitPending();
  }

  /// Dart block comments can be nested.
  int _blockCommentEnd() {
    var depth = 0;
    var position = _index;

    while (position < source.length) {
      if (source.startsWith('/*', position)) {
        depth++;
        position += 2;
      } else if (source.startsWith('*/', position)) {
        depth--;
        position += 2;
        if (depth == 0) return position;
      } else {
        position++;
      }
    }

    return source.length;
  }

  /// The code unit at [position], or -1 past the end.
  int _charAt(int position) =>
      position < source.length ? source.codeUnitAt(position) : -1;

  int _skipWhile(int position, bool Function(int char) test) {
    while (position < source.length && test(source.codeUnitAt(position))) {
      position++;
    }
    return position;
  }
}

abstract final class _Char {
  static const int tab = 0x09;
  static const int newline = 0x0A;
  static const int carriageReturn = 0x0D;
  static const int space = 0x20;
  static const int doubleQuote = 0x22;
  static const int dollar = 0x24;
  static const int singleQuote = 0x27;
  static const int openParen = 0x28;
  static const int closeParen = 0x29;
  static const int asterisk = 0x2A;
  static const int comma = 0x2C;
  static const int dot = 0x2E;
  static const int slash = 0x2F;
  static const int colon = 0x3A;
  static const int semicolon = 0x3B;
  static const int question = 0x3F;
  static const int at = 0x40;
  static const int openSquare = 0x5B;
  static const int backslash = 0x5C;
  static const int closeSquare = 0x5D;
  static const int underscore = 0x5F;
  static const int openBrace = 0x7B;
  static const int closeBrace = 0x7D;
}

bool _isBlank(int c) =>
    c == _Char.space || c == _Char.tab || c == _Char.carriageReturn;

bool _isDigit(int c) => c >= 0x30 && c <= 0x39;

bool _isIdentifierStart(int c) =>
    (c >= 0x61 && c <= 0x7A) ||
    (c >= 0x41 && c <= 0x5A) ||
    c == _Char.underscore ||
    c == _Char.dollar;

bool _isIdentifierPart(int c) => _isIdentifierStart(c) || _isDigit(c);

bool _isNonAscii(int c) => c > 0x7F;

bool _isOpeningBracket(int c) =>
    c == _Char.openParen || c == _Char.openSquare || c == _Char.openBrace;

bool _isClosingBracket(int c) =>
    c == _Char.closeParen || c == _Char.closeSquare || c == _Char.closeBrace;

bool _isPunctuation(int c) =>
    c == _Char.dot ||
    c == _Char.comma ||
    c == _Char.semicolon ||
    c == _Char.colon ||
    c == _Char.question;
