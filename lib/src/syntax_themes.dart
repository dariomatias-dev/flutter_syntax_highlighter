import 'package:flutter_syntax_highlighter/src/syntax_color_schema.dart';
import 'package:flutter_syntax_highlighter/src/themes/a11y_dark_theme.dart';
import 'package:flutter_syntax_highlighter/src/themes/a11y_light_theme.dart';
import 'package:flutter_syntax_highlighter/src/themes/androidstudio_dark_theme.dart';
import 'package:flutter_syntax_highlighter/src/themes/androidstudio_light_theme.dart';
import 'package:flutter_syntax_highlighter/src/themes/atom_one_dark_theme.dart';
import 'package:flutter_syntax_highlighter/src/themes/atom_one_light_theme.dart';
import 'package:flutter_syntax_highlighter/src/themes/cobalt2_theme.dart';
import 'package:flutter_syntax_highlighter/src/themes/dark_high_contrast_theme.dart';
import 'package:flutter_syntax_highlighter/src/themes/dracula_theme.dart';
import 'package:flutter_syntax_highlighter/src/themes/github_dark_theme.dart';
import 'package:flutter_syntax_highlighter/src/themes/github_light_theme.dart';
import 'package:flutter_syntax_highlighter/src/themes/light_high_contrast_theme.dart';
import 'package:flutter_syntax_highlighter/src/themes/material_oceanic_theme.dart';
import 'package:flutter_syntax_highlighter/src/themes/monokai_theme.dart';
import 'package:flutter_syntax_highlighter/src/themes/night_owl_theme.dart';
import 'package:flutter_syntax_highlighter/src/themes/nord_theme.dart';
import 'package:flutter_syntax_highlighter/src/themes/one_dark_pro_theme.dart';
import 'package:flutter_syntax_highlighter/src/themes/panda_syntax_theme.dart';
import 'package:flutter_syntax_highlighter/src/themes/solarized_dark_theme.dart';
import 'package:flutter_syntax_highlighter/src/themes/solarized_light_theme.dart';
import 'package:flutter_syntax_highlighter/src/themes/stackoverflow_dark_theme.dart';
import 'package:flutter_syntax_highlighter/src/themes/stackoverflow_light_theme.dart';
import 'package:flutter_syntax_highlighter/src/themes/synthwave_84_theme.dart';
import 'package:flutter_syntax_highlighter/src/themes/vs_code_dark_theme.dart';
import 'package:flutter_syntax_highlighter/src/themes/vs_code_light_theme.dart';
import 'package:flutter_syntax_highlighter/src/themes/xcode_dark_theme.dart';
import 'package:flutter_syntax_highlighter/src/themes/xcode_light_theme.dart';

/// The color schemes bundled with the package.
abstract final class SyntaxThemes {
  /// The A11y Dark theme.
  static const SyntaxColorSchema a11yDark = A11yDarkTheme();

  /// The A11y Light theme.
  static const SyntaxColorSchema a11yLight = A11yLightTheme();

  /// The Android Studio Dark theme.
  static const SyntaxColorSchema androidstudioDark = AndroidStudioDarkTheme();

  /// The Android Studio Light theme.
  static const SyntaxColorSchema androidstudioLight = AndroidStudioLightTheme();

  /// The Atom One Dark theme.
  static const SyntaxColorSchema atomOneDark = AtomOneDarkTheme();

  /// The Atom One Light theme.
  static const SyntaxColorSchema atomOneLight = AtomOneLightTheme();

  /// The Cobalt2 theme.
  static const SyntaxColorSchema cobalt2 = Cobalt2Theme();

  /// The Dark High Contrast theme.
  static const SyntaxColorSchema darkHighContrast = DarkHighContrastTheme();

  /// The Dracula theme.
  static const SyntaxColorSchema dracula = DraculaTheme();

  /// The GitHub Dark theme.
  static const SyntaxColorSchema githubDark = GitHubDarkTheme();

  /// The GitHub Light theme.
  static const SyntaxColorSchema githubLight = GitHubLightTheme();

  /// The Light High Contrast theme.
  static const SyntaxColorSchema lightHighContrast = LightHighContrastTheme();

  /// The Material Oceanic theme.
  static const SyntaxColorSchema materialOceanic = MaterialOceanicTheme();

  /// The Monokai theme.
  static const SyntaxColorSchema monokai = MonokaiTheme();

  /// The Night Owl theme.
  static const SyntaxColorSchema nightOwl = NightOwlTheme();

  /// The Nord theme.
  static const SyntaxColorSchema nord = NordTheme();

  /// The One Dark Pro theme.
  static const SyntaxColorSchema oneDarkPro = OneDarkProTheme();

  /// The Panda Syntax theme.
  static const SyntaxColorSchema pandaSyntax = PandaSyntaxTheme();

  /// The Solarized Dark theme.
  static const SyntaxColorSchema solarizedDark = SolarizedDarkTheme();

  /// The Solarized Light theme.
  static const SyntaxColorSchema solarizedLight = SolarizedLightTheme();

  /// The Stack Overflow Dark theme.
  static const SyntaxColorSchema stackoverflowDark = StackOverflowDarkTheme();

  /// The Stack Overflow Light theme.
  static const SyntaxColorSchema stackoverflowLight = StackOverflowLightTheme();

  /// The SynthWave '84 theme.
  static const SyntaxColorSchema synthwave84 = SynthWave84Theme();

  /// The VS Code Dark theme.
  static const SyntaxColorSchema vsCodeDark = VSCodeDarkTheme();

  /// The VS Code Light theme.
  static const SyntaxColorSchema vsCodeLight = VSCodeLightTheme();

  /// The Xcode Dark theme.
  static const SyntaxColorSchema xcodeDark = XcodeDarkTheme();

  /// The Xcode Light theme.
  static const SyntaxColorSchema xcodeLight = XcodeLightTheme();
}
