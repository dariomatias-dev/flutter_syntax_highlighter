/// The syntactic category of a token.
enum TokenType {
  /// Whitespace, operators and any text without a more specific category.
  identifier,

  /// An operator keyword (e.g. `as`, `is`, `in`).
  keyword,

  /// A declaration keyword (e.g. `class`, `final`, `import`, `void`).
  specialKeyword,

  /// A control-flow keyword (e.g. `return`, `if`, `await`).
  storageModifier,

  /// A type name (e.g. `int`, `String`, custom class names).
  type,

  /// The name of a function or method being declared or called.
  function,

  /// A literal keyword (`true`, `false`, `null`).
  literal,

  /// A comment (e.g. `//`, `/* */`, `///`).
  comment,

  /// An annotation (e.g. `@override`).
  annotation,

  /// A punctuation character (e.g. `;`, `,`, `.`).
  punctuation,

  /// A string literal, or part of one when it contains interpolations.
  string,

  /// A numeric literal (e.g. `42`, `3.14`, `0xFF`, `1_000`).
  number,

  /// A bracket character (e.g. `{}`, `[]`, `()`).
  bracket,

  /// A line break outside strings and comments.
  newline,

  /// A variable, parameter or property name.
  variable,
}
