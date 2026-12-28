import 'package:flutter/painting.dart';
import 'package:flutter_syntax_highlighter/src/syntax_color_schema.dart';

class A11yDarkTheme extends SyntaxColorSchema {
  const A11yDarkTheme()
    : super(
        backgroundColor: const Color(0xFF2B2B2B),
        baseColor: const Color(0xFFF8F8F2),
        lineNumberColor: const Color(0xFFD4D0AB),
        keywordColor: const Color(0xFFDCC6E0),
        specialKeywordColor: const Color(0xFFDCC6E0),
        storageModifierColor: const Color(0xFFDCC6E0),
        typeColor: const Color(0xFFFFD700),
        functionColor: const Color(0xFF00E0E0),
        literalColor: const Color(0xFFF5AB35),
        commentColor: const Color(0xFFD4D0AB),
        punctuationColor: const Color(0xFFF8F8F2),
        stringColor: const Color(0xFFABE338),
        numberColor: const Color(0xFFF5AB35),
        bracket1Color: const Color(0xFFF8F8F2),
        bracket2Color: const Color(0xFFDCC6E0),
        bracket3Color: const Color(0xFFFFD700),
        variableColor: const Color(0xFFF8F8F2),
      );
}
