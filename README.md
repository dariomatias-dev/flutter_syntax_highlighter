<br>
<div align="center">
<img src="https://img.shields.io/badge/Flutter-02569B?style=for-the-badge&logo=flutter&logoColor=white" alt="Flutter">
<img src="https://img.shields.io/badge/Dart-0175C2?style=for-the-badge&logo=dart&logoColor=white" alt="Dart">
</div>
<br>

# <div align="center">Flutter Syntax Highlighter</div>

<p align="center">
A widget for syntax highlighting of Dart and Flutter code, with support for light and dark themes, line numbers, and code selection.
<br>
<a href="#about-the-project"><strong>Explore the docs »</strong></a>
<br><br>
<a href="https://pub.dev/packages/flutter_syntax_highlighter">View on pub.dev</a>
·
<a href="https://github.com/dariomatias-dev/flutter_syntax_highlighter/issues">Report Bug</a>
·
<a href="https://github.com/dariomatias-dev/flutter_syntax_highlighter/issues">Request Feature</a>
</p>

<div align="center">
<img src="https://img.shields.io/pub/v/flutter_syntax_highlighter.svg" alt="Pub Version">
<img src="https://img.shields.io/pub/likes/flutter_syntax_highlighter" alt="Pub Likes">
<img src="https://img.shields.io/pub/points/flutter_syntax_highlighter" alt="Pub Points">
<img src="https://img.shields.io/pub/dm/flutter_syntax_highlighter" alt="Pub Monthly Downloads">
</div>

## Table of Contents

- [About The Project](#about-the-project)
- [Features](#features)
- [Built With](#built-with)
- [Screenshots](#screenshots)
- [Getting Started](#getting-started)
- [Usage](#usage)
  - [Basic Usage](#basic-usage)
  - [Code Block Appearance](#code-block-appearance)
  - [Using Custom Themes](#using-custom-themes)
  - [Fonts](#fonts)
- [Properties](#properties)
- [Contributing](#contributing)
- [License](#license)
- [Author](#author)

## About The Project

Flutter Syntax Highlighter is a widget designed to display Dart and Flutter code blocks cleanly and legibly within a Flutter application. It formats the code with appropriate colors and styles, simulating the appearance of a professional code editor.

The package supports multiple themes, both light and dark, and allows for customizations such as displaying line numbers and enabling text selection, making it ideal for tutorials, documentation, or any app that needs to present source code elegantly.

## Features

- **Syntax Highlighting:** Automatically formats Dart and Flutter code.
- **Multiple Themes:** Includes a vast collection of popular themes like Dracula, Nord, Atom One, GitHub, and VSCode.
- **Customizable Themes:** Define your own color schemes or adapt the existing ones.
- **Light and Dark Mode:** Follows the app's theme, or the mode set with `isDarkMode`.
- **Line Numbers:** Option to show or hide line numbers next to the code.
- **Code Selection:** Select and copy across multiple lines, preserving line breaks.
- **Copy Button:** Optional button that copies the whole code.
- **Highlighted Lines:** Draw attention to specific lines.
- **Line Wrapping:** Wrap long lines or scroll them horizontally.
- **Easy to Use:** Simple integration with a single widget.

## Built With

- **[Flutter](https://flutter.dev/)** – A UI toolkit by Google for building beautiful, natively compiled applications for mobile, web, and desktop from a single codebase.
- **[Dart](https://dart.dev/)** – The programming language used for Flutter, optimized for building fast apps on any platform.

## Screenshots

Below you can find previews for all the themes provided by the package:

| Theme 1 | Theme 2 | Theme 3 |
|---------|---------|---------|
| <img src="https://raw.githubusercontent.com/dariomatias-dev/flutter_syntax_highlighter/refs/heads/main/screenshots/a11y_light.jpg" width="300" /> | <img src="https://raw.githubusercontent.com/dariomatias-dev/flutter_syntax_highlighter/refs/heads/main/screenshots/a11y_dark.jpg" width="300" /> | <img src="https://raw.githubusercontent.com/dariomatias-dev/flutter_syntax_highlighter/refs/heads/main/screenshots/android_studio_light.jpg" width="300" /> |
| **A11y Light** | **A11y Dark** | **Android Studio Light** |

| Theme 4 | Theme 5 | Theme 6 |
|---------|---------|---------|
| <img src="https://raw.githubusercontent.com/dariomatias-dev/flutter_syntax_highlighter/refs/heads/main/screenshots/android_studio_dark.jpg" width="300" /> | <img src="https://raw.githubusercontent.com/dariomatias-dev/flutter_syntax_highlighter/refs/heads/main/screenshots/atom_one_light.jpg" width="300" /> | <img src="https://raw.githubusercontent.com/dariomatias-dev/flutter_syntax_highlighter/refs/heads/main/screenshots/atom_one_dark.jpg" width="300" /> |
| **Android Studio Dark** | **Atom One Light** | **Atom One Dark** |

| Theme 7 | Theme 8 | Theme 9 |
|---------|---------|---------|
| <img src="https://raw.githubusercontent.com/dariomatias-dev/flutter_syntax_highlighter/refs/heads/main/screenshots/cobalt2.jpg" width="300" /> | <img src="https://raw.githubusercontent.com/dariomatias-dev/flutter_syntax_highlighter/refs/heads/main/screenshots/dark_high_contrast.jpg" width="300" /> | <img src="https://raw.githubusercontent.com/dariomatias-dev/flutter_syntax_highlighter/refs/heads/main/screenshots/dracula.jpg" width="300" /> |
| **Cobalt2** | **Dark High Contrast** | **Dracula** |

| Theme 10 | Theme 11 | Theme 12 |
|----------|----------|----------|
| <img src="https://raw.githubusercontent.com/dariomatias-dev/flutter_syntax_highlighter/refs/heads/main/screenshots/github_light.jpg" width="300" /> | <img src="https://raw.githubusercontent.com/dariomatias-dev/flutter_syntax_highlighter/refs/heads/main/screenshots/github_dark.jpg" width="300" /> | <img src="https://raw.githubusercontent.com/dariomatias-dev/flutter_syntax_highlighter/refs/heads/main/screenshots/light_high_contrast.jpg" width="300" /> |
| **GitHub Light** | **GitHub Dark** | **Light High Contrast** |

| Theme 13 | Theme 14 | Theme 15 |
|----------|----------|----------|
| <img src="https://raw.githubusercontent.com/dariomatias-dev/flutter_syntax_highlighter/refs/heads/main/screenshots/material_oceanic.jpg" width="300" /> | <img src="https://raw.githubusercontent.com/dariomatias-dev/flutter_syntax_highlighter/refs/heads/main/screenshots/monokai.jpg" width="300" /> | <img src="https://raw.githubusercontent.com/dariomatias-dev/flutter_syntax_highlighter/refs/heads/main/screenshots/night_owl.jpg" width="300" /> |
| **Material Oceanic** | **Monokai** | **Night Owl** |

| Theme 16 | Theme 17 | Theme 18 |
|----------|----------|----------|
| <img src="https://raw.githubusercontent.com/dariomatias-dev/flutter_syntax_highlighter/refs/heads/main/screenshots/nord.jpg" width="300" /> | <img src="https://raw.githubusercontent.com/dariomatias-dev/flutter_syntax_highlighter/refs/heads/main/screenshots/one_dark_pro.jpg" width="300" /> | <img src="https://raw.githubusercontent.com/dariomatias-dev/flutter_syntax_highlighter/refs/heads/main/screenshots/panda_syntax.jpg" width="300" /> |
| **Nord** | **One Dark Pro** | **Panda Syntax** |

| Theme 19 | Theme 20 | Theme 21 |
|----------|----------|----------|
| <img src="https://raw.githubusercontent.com/dariomatias-dev/flutter_syntax_highlighter/refs/heads/main/screenshots/solarized_light.jpg" width="300" /> | <img src="https://raw.githubusercontent.com/dariomatias-dev/flutter_syntax_highlighter/refs/heads/main/screenshots/solarized_dark.jpg" width="300" /> | <img src="https://raw.githubusercontent.com/dariomatias-dev/flutter_syntax_highlighter/refs/heads/main/screenshots/stack_overflow_light.jpg" width="300" /> |
| **Solarized Light** | **Solarized Dark** | **StackOverflow Light** |

| Theme 22 | Theme 23 | Theme 24 |
|----------|----------|----------|
| <img src="https://raw.githubusercontent.com/dariomatias-dev/flutter_syntax_highlighter/refs/heads/main/screenshots/stack_overflow_dark.jpg" width="300" /> | <img src="https://raw.githubusercontent.com/dariomatias-dev/flutter_syntax_highlighter/refs/heads/main/screenshots/synthwave84.jpg" width="300" /> | <img src="https://raw.githubusercontent.com/dariomatias-dev/flutter_syntax_highlighter/refs/heads/main/screenshots/vs_code_light.jpg" width="300" /> |
| **StackOverflow Dark** | **SynthWave84** | **VSCode Light** |

| Theme 25 | Theme 26 | Theme 27 |
|----------|----------|----------|
| <img src="https://raw.githubusercontent.com/dariomatias-dev/flutter_syntax_highlighter/refs/heads/main/screenshots/vs_code_dark.jpg" width="300" /> | <img src="https://raw.githubusercontent.com/dariomatias-dev/flutter_syntax_highlighter/refs/heads/main/screenshots/xcode_light.jpg" width="300" /> | <img src="https://raw.githubusercontent.com/dariomatias-dev/flutter_syntax_highlighter/refs/heads/main/screenshots/xcode_dark.jpg" width="300" /> |
| **VSCode Dark** | **Xcode Light** | **Xcode Dark** |

## Getting Started

To install the package, run the following command in your project terminal:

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

See the [example app](example/lib/main.dart) for the available options.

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

### Using Custom Themes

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

| Property            | Type                 | Default                  | Description                                                  |
| ------------------- | -------------------- | ------------------------ | ------------------------------------------------------------ |
| code                | String               | –                        | The source code to be displayed.                             |
| isDarkMode          | bool?                | null                     | Selects the dark or light scheme. Follows the app's theme when null. |
| darkColorSchema     | SyntaxColorSchema?   | SyntaxThemes.vsCodeDark  | Color scheme for dark mode.                                  |
| lightColorSchema    | SyntaxColorSchema?   | SyntaxThemes.vsCodeLight | Color scheme for light mode.                                 |
| fontFamily          | String               | 'monospace'              | Font family for the code and line numbers.                   |
| fontSize            | double               | 14.0                     | Font size for the code text.                                 |
| lineHeight          | double               | 1.35                     | Height of each line of code.                                 |
| softWrap            | bool                 | true                     | Wraps long lines. When false, the code scrolls horizontally. |
| showLineNumbers     | bool                 | true                     | Displays line numbers next to the code.                      |
| lineNumberOffset    | int                  | 1                        | The starting number for line count.                          |
| maxCharCount        | int?                 | null                     | Number of digits to reserve for line numbers.                |
| highlightedLines    | Set\<int\>           | {}                       | Displayed numbers of the lines to emphasize.                 |
| enableCodeSelection | bool                 | true                     | Allows selection of the displayed text.                      |
| showCopyButton      | bool                 | false                    | Shows a button that copies the whole code.                   |
| onCopied            | VoidCallback?        | null                     | Called after the copy button is used.                        |
| showBackground      | bool                 | false                    | Paints the theme's background color.                         |
| padding             | EdgeInsetsGeometry   | EdgeInsets.zero          | Space around the code.                                       |
| borderRadius        | BorderRadiusGeometry | BorderRadius.zero        | Corner radius of the background.                             |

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

Distributed under the **MIT License**. See the [LICENSE](LICENSE) file for more information.

## Author

Developed by **Dário Matias**:

- **Portfolio**: [dariomatias-dev](https://dariomatias-dev.com)
- **GitHub**: [dariomatias-dev](https://github.com/dariomatias-dev)
- **Email**: [dariomatias.dev@gmail.com](mailto:dariomatias.dev@gmail.com)
- **Instagram**: [@dariomatias_dev](https://instagram.com/dariomatias_dev)
- **LinkedIn**: [linkedin.com/in/dariomatias-dev](https://linkedin.com/in/dariomatias-dev)
