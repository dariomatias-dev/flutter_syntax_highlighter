<br>
<div align="center">
  <img src="https://img.shields.io/badge/Flutter-02569B?style=for-the-badge&logo=flutter&logoColor=white" alt="Flutter">
  <img src="https://img.shields.io/badge/Dart-0175C2?style=for-the-badge&logo=dart&logoColor=white" alt="Dart">
</div>
<br>

<p align="center">
  <strong>Language:</strong>
  <strong>English</strong> | <a href="README.es.md">Español</a> | <a href="README.pt-BR.md">Português (BR)</a>
</p>

<h1 align="center">Flutter Syntax Highlighter</h1>

<p align="center">
  A Flutter widget that displays Dart and Flutter code with syntax highlighting, themes, line numbers and text selection.
  <br>
  <a href="#about-the-project"><strong>Explore the docs »</strong></a>
  <br><br>
  <a href="https://pub.dev/packages/flutter_syntax_highlighter">View on pub.dev</a>
  ·
  <a href="https://dariomatias-dev.github.io/flutter_syntax_highlighter/">Live Demo</a>
  ·
  <a href="https://github.com/dariomatias-dev/flutter_syntax_highlighter/issues">Report Bug</a>
  ·
  <a href="https://github.com/dariomatias-dev/flutter_syntax_highlighter/issues">Request Feature</a>
</p>

<div align="center">
  <a href="https://pub.dev/packages/flutter_syntax_highlighter"><img src="https://img.shields.io/pub/v/flutter_syntax_highlighter.svg" alt="pub.dev version"></a>
  <a href="https://pub.dev/packages/flutter_syntax_highlighter/score"><img src="https://img.shields.io/pub/likes/flutter_syntax_highlighter" alt="pub.dev likes"></a>
  <a href="https://pub.dev/packages/flutter_syntax_highlighter/score"><img src="https://img.shields.io/pub/points/flutter_syntax_highlighter" alt="pub.dev points"></a>
  <a href="https://pub.dev/packages/flutter_syntax_highlighter/score"><img src="https://img.shields.io/pub/dm/flutter_syntax_highlighter" alt="pub.dev monthly downloads"></a>
  <a href="https://github.com/dariomatias-dev/flutter_syntax_highlighter/actions/workflows/ci.yaml"><img src="https://github.com/dariomatias-dev/flutter_syntax_highlighter/actions/workflows/ci.yaml/badge.svg?branch=main" alt="CI status"></a>
  <a href="LICENSE"><img src="https://img.shields.io/github/license/dariomatias-dev/flutter_syntax_highlighter" alt="License: MIT"></a>
</div>

## Table of Contents

- [About the Project](#about-the-project)
- [Preview](#preview)
- [Features](#features)
- [Getting Started](#getting-started)
  - [Requirements](#requirements)
  - [Installation](#installation)
- [Usage](#usage)
  - [Basic Usage](#basic-usage)
  - [Code Block Appearance](#code-block-appearance)
  - [Custom Themes](#custom-themes)
  - [Fonts](#fonts)
- [Properties](#properties)
- [Contributing](#contributing)
- [License](#license)
- [Author](#author)

## About the Project

Flutter Syntax Highlighter displays Dart and Flutter code inside an app, as a code editor would. It suits tutorials, documentation and any screen that shows source code.

It focuses on Dart only. That lets it handle details that generic highlighters often miss, such as nested interpolations, raw strings and words that are keywords only in some positions.

## Preview

<p align="center">
  <img src="https://raw.githubusercontent.com/dariomatias-dev/flutter_syntax_highlighter/refs/heads/main/screenshots/dracula.jpg" alt="Dracula" width="270">
  <img src="https://raw.githubusercontent.com/dariomatias-dev/flutter_syntax_highlighter/refs/heads/main/screenshots/github_light.jpg" alt="GitHub Light" width="270">
  <img src="https://raw.githubusercontent.com/dariomatias-dev/flutter_syntax_highlighter/refs/heads/main/screenshots/night_owl.jpg" alt="Night Owl" width="270">
</p>

See [all 27 themes](docs/themes.md), or [try them in the browser](https://dariomatias-dev.github.io/flutter_syntax_highlighter/).

## Features

- Selection across multiple lines that copies the original code, with its line breaks
- 27 themes, such as Dracula, Nord, GitHub and VS Code, including accessible and high contrast ones
- Custom themes, created from scratch or adapted from an existing one
- Light and dark mode, following the app's theme or set manually
- Line numbers that stay aligned when long lines wrap
- Line wrapping or horizontal scrolling
- Highlighted lines
- Optional copy button, background, padding and rounded corners
- Fast rendering of code with thousands of lines

## Getting Started

### Requirements

| Requirement | Version         |
| ----------- | --------------- |
| Flutter     | 3.32.1 or later |
| Dart        | 3.8.1 or later  |

### Installation

Add the package to your project:

```bash
flutter pub add flutter_syntax_highlighter
```

## Usage

### Basic Usage

```dart
import 'package:flutter/material.dart';
import 'package:flutter_syntax_highlighter/flutter_syntax_highlighter.dart';

void main() {
  runApp(const MyApp());
}

const String sampleCode = r'''
class Greeter {
  const Greeter(this.name);

  final String name;

  void greet() {
    print('Hello, $name!');
  }
}
''';

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return const MaterialApp(
      home: Scaffold(
        body: SafeArea(
          child: SingleChildScrollView(
            child: SyntaxHighlighter(code: sampleCode),
          ),
        ),
      ),
    );
  }
}
```

Use a raw string (`r'''...'''`) for code that contains `$` or `\`.

See the [example app](example/lib/main.dart) for more options.

### Code Block Appearance

```dart
SyntaxHighlighter(
  code: sampleCode,
  isDarkMode: true,
  darkColorSchema: SyntaxThemes.dracula,
  showBackground: true,
  padding: const EdgeInsets.all(16.0),
  borderRadius: BorderRadius.circular(12.0),
  highlightedLines: const {2, 3},
  softWrap: false,
  showCopyButton: true,
  onCopied: () => debugPrint('Copied'),
)
```

### Custom Themes

Adapt an existing theme with `copyWith`:

```dart
final SyntaxColorSchema myTheme = SyntaxThemes.dracula.copyWith(
  commentColor: const Color(0xFF8BE9FD),
  annotationColor: const Color(0xFFFFB86C),
);
```

Or define every color by extending `SyntaxColorSchema`:

```dart
class MyLightSyntaxTheme extends SyntaxColorSchema {
  const MyLightSyntaxTheme()
    : super(
        backgroundColor: const Color(0xFFFFFFFF),
        baseColor: const Color(0xFF2B2B2B),
        lineNumberColor: const Color(0xFFAAAAAA),
        keywordColor: const Color(0xFF8959A8),
        specialKeywordColor: const Color(0xFFAA5DCD),
        storageModifierColor: const Color(0xFFAA5DCD),
        typeColor: const Color(0xFF3E999F),
        functionColor: const Color(0xFF4271AE),
        literalColor: const Color(0xFF795E26),
        commentColor: const Color(0xFF8E908C),
        punctuationColor: const Color(0xFF2B2B2B),
        stringColor: const Color(0xFF718C00),
        numberColor: const Color(0xFF0992D6),
        bracket1Color: const Color(0xFF3E9F5E),
        bracket2Color: const Color(0xFFD67F00),
        bracket3Color: const Color(0xFFD64F4F),
        variableColor: const Color(0xFF4271AE),
      );
}
```

Pass the theme as `lightColorSchema` or `darkColorSchema`.

### Fonts

The code uses the platform's monospaced font. Flutter web cannot access system fonts, so bundle a monospaced font in your app and pass its name as `fontFamily`.

## Properties

| Property            | Type                 | Default                  | Description                                                          |
| ------------------- | -------------------- | ------------------------ | -------------------------------------------------------------------- |
| code                | String               | -                        | The source code to display. Required.                                |
| isDarkMode          | bool?                | null                     | Selects the dark or light scheme. Follows the app's theme when null. |
| darkColorSchema     | SyntaxColorSchema?   | SyntaxThemes.vsCodeDark  | Color scheme for dark mode.                                          |
| lightColorSchema    | SyntaxColorSchema?   | SyntaxThemes.vsCodeLight | Color scheme for light mode.                                         |
| fontFamily          | String               | 'monospace'              | Font family of the code and line numbers.                            |
| fontSize            | double               | 14.0                     | Font size of the code and line numbers.                              |
| lineHeight          | double               | 1.35                     | Height of each line, as a multiple of the font size.                 |
| softWrap            | bool                 | true                     | Wraps long lines. When false, the code scrolls horizontally.         |
| showLineNumbers     | bool                 | true                     | Shows the line numbers.                                              |
| lineNumberOffset    | int                  | 1                        | Number of the first line.                                            |
| maxCharCount        | int?                 | null                     | Number of digits to reserve for line numbers.                        |
| highlightedLines    | Set\<int\>           | {}                       | Numbers of the lines to highlight, as displayed.                     |
| enableCodeSelection | bool                 | true                     | Allows selecting and copying the code.                               |
| showCopyButton      | bool                 | false                    | Shows a button that copies the whole code.                           |
| onCopied            | VoidCallback?        | null                     | Called after the copy button is used.                                |
| showBackground      | bool                 | false                    | Paints the theme's background color.                                 |
| padding             | EdgeInsetsGeometry   | EdgeInsets.zero          | Space around the code.                                               |
| borderRadius        | BorderRadiusGeometry | BorderRadius.zero        | Corner radius of the background.                                     |

## Contributing

1. Fork the project and create a branch.
2. Enable the Git hooks, which check commit messages and run the tests before each push:

   ```bash
   git config core.hooksPath .githooks
   ```

3. Commit your changes following [Conventional Commits](https://www.conventionalcommits.org/), for example `fix(tokenizer): handle nested comments`.
4. Push the branch and open a Pull Request.

Run `./scripts/check.sh` at any time to run every check.

## License

Distributed under the MIT License. See the [LICENSE](LICENSE) file for more information.

## Author

Developed by **Dário Matias**:

- **Portfolio**: [dariomatias-dev](https://dariomatias-dev.com)
- **GitHub**: [dariomatias-dev](https://github.com/dariomatias-dev)
- **Email**: [dariomatias.dev@gmail.com](mailto:dariomatias.dev@gmail.com)
- **Instagram**: [@dariomatias_dev](https://instagram.com/dariomatias_dev)
- **LinkedIn**: [linkedin.com/in/dariomatias-dev](https://linkedin.com/in/dariomatias-dev)
