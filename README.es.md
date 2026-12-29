<br>
<div align="center">
  <img src="https://img.shields.io/badge/Flutter-02569B?style=for-the-badge&logo=flutter&logoColor=white" alt="Flutter">
  <img src="https://img.shields.io/badge/Dart-0175C2?style=for-the-badge&logo=dart&logoColor=white" alt="Dart">
</div>
<br>

<p align="center">
  <strong>Idioma:</strong>
  <a href="README.md">English</a> | <strong>Español</strong> | <a href="README.pt-BR.md">Português (BR)</a>
</p>

<h1 align="center">Flutter Syntax Highlighter</h1>

<p align="center">
  Un widget de Flutter que muestra código Dart y Flutter con resaltado de sintaxis, temas, números de línea y selección de texto.
  <br>
  <a href="#sobre-el-proyecto"><strong>Explorar la documentación »</strong></a>
  <br><br>
  <a href="https://pub.dev/packages/flutter_syntax_highlighter">Ver en pub.dev</a>
  ·
  <a href="https://dariomatias-dev.github.io/flutter_syntax_highlighter/">Demostración</a>
  ·
  <a href="https://github.com/dariomatias-dev/flutter_syntax_highlighter/issues">Reportar un Error</a>
  ·
  <a href="https://github.com/dariomatias-dev/flutter_syntax_highlighter/issues">Solicitar una Funcionalidad</a>
</p>

<div align="center">
  <a href="https://pub.dev/packages/flutter_syntax_highlighter"><img src="https://img.shields.io/pub/v/flutter_syntax_highlighter.svg" alt="Versión en pub.dev"></a>
  <a href="https://pub.dev/packages/flutter_syntax_highlighter/score"><img src="https://img.shields.io/pub/likes/flutter_syntax_highlighter" alt="Likes en pub.dev"></a>
  <a href="https://pub.dev/packages/flutter_syntax_highlighter/score"><img src="https://img.shields.io/pub/points/flutter_syntax_highlighter" alt="Puntos en pub.dev"></a>
  <a href="https://pub.dev/packages/flutter_syntax_highlighter/score"><img src="https://img.shields.io/pub/dm/flutter_syntax_highlighter" alt="Descargas mensuales en pub.dev"></a>
  <a href="https://github.com/dariomatias-dev/flutter_syntax_highlighter/actions/workflows/ci.yaml"><img src="https://github.com/dariomatias-dev/flutter_syntax_highlighter/actions/workflows/ci.yaml/badge.svg?branch=main" alt="Estado del CI"></a>
  <a href="LICENSE"><img src="https://img.shields.io/github/license/dariomatias-dev/flutter_syntax_highlighter" alt="Licencia: MIT"></a>
</div>

## Índice

- [Sobre el Proyecto](#sobre-el-proyecto)
- [Vista Previa](#vista-previa)
- [Funcionalidades](#funcionalidades)
- [Primeros Pasos](#primeros-pasos)
  - [Requisitos](#requisitos)
  - [Instalación](#instalación)
- [Uso](#uso)
  - [Uso Básico](#uso-básico)
  - [Apariencia del Bloque de Código](#apariencia-del-bloque-de-código)
  - [Temas Personalizados](#temas-personalizados)
  - [Fuentes](#fuentes)
- [Propiedades](#propiedades)
- [Contribuir](#contribuir)
- [Licencia](#licencia)
- [Autor](#autor)

## Sobre el Proyecto

Flutter Syntax Highlighter muestra código Dart y Flutter dentro de una aplicación, como lo haría un editor de código. Es adecuado para tutoriales, documentación y cualquier pantalla que muestre código fuente.

Se centra solo en Dart. Eso le permite tratar detalles en los que las herramientas genéricas suelen fallar, como interpolaciones anidadas, raw strings y palabras que solo son reservadas en ciertas posiciones.

## Vista Previa

<p align="center">
  <img src="https://raw.githubusercontent.com/dariomatias-dev/flutter_syntax_highlighter/refs/heads/main/screenshots/dracula.jpg" alt="Dracula" width="270">
  <img src="https://raw.githubusercontent.com/dariomatias-dev/flutter_syntax_highlighter/refs/heads/main/screenshots/github_light.jpg" alt="GitHub Light" width="270">
  <img src="https://raw.githubusercontent.com/dariomatias-dev/flutter_syntax_highlighter/refs/heads/main/screenshots/night_owl.jpg" alt="Night Owl" width="270">
</p>

Vea [los 27 temas](docs/themes.md) o [pruébelos en el navegador](https://dariomatias-dev.github.io/flutter_syntax_highlighter/).

## Funcionalidades

- Selección de varias líneas que copia el código original, con sus saltos de línea
- 27 temas, como Dracula, Nord, GitHub y VS Code, con opciones accesibles y de alto contraste
- Temas personalizados, creados desde cero o adaptados de uno existente
- Modo claro y oscuro, según el tema de la aplicación o definido manualmente
- Números de línea que siguen alineados cuando las líneas largas se dividen
- Ajuste de línea o desplazamiento horizontal
- Líneas destacadas
- Botón de copiar, fondo, espaciado y esquinas redondeadas opcionales
- Visualización rápida de código con miles de líneas

## Primeros Pasos

### Requisitos

| Requisito | Versión           |
| --------- | ----------------- |
| Flutter   | 3.32.1 o superior |
| Dart      | 3.8.1 o superior  |

### Instalación

Agregue el paquete a su proyecto:

```bash
flutter pub add flutter_syntax_highlighter
```

## Uso

### Uso Básico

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

Use una raw string (`r'''...'''`) para código que contenga `$` o `\`.

Vea la [aplicación de ejemplo](example/lib/main.dart) para más opciones.

### Apariencia del Bloque de Código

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

### Temas Personalizados

Adapte un tema existente con `copyWith`:

```dart
final SyntaxColorSchema myTheme = SyntaxThemes.dracula.copyWith(
  commentColor: const Color(0xFF8BE9FD),
  annotationColor: const Color(0xFFFFB86C),
);
```

O defina todos los colores extendiendo `SyntaxColorSchema`:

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

Pase el tema en `lightColorSchema` o `darkColorSchema`.

### Fuentes

El código usa la fuente monoespaciada de la plataforma. Flutter web no puede acceder a las fuentes del sistema, así que incluya una fuente monoespaciada en su aplicación y pase su nombre en `fontFamily`.

## Propiedades

| Propiedad           | Tipo                 | Predeterminado           | Descripción                                                                          |
| ------------------- | -------------------- | ------------------------ | ------------------------------------------------------------------------------------ |
| code                | String               | -                        | El código fuente a mostrar. Obligatorio.                                             |
| isDarkMode          | bool?                | null                     | Selecciona el esquema oscuro o claro. Sigue el tema de la aplicación cuando es nulo. |
| darkColorSchema     | SyntaxColorSchema?   | SyntaxThemes.vsCodeDark  | Esquema de colores del modo oscuro.                                                  |
| lightColorSchema    | SyntaxColorSchema?   | SyntaxThemes.vsCodeLight | Esquema de colores del modo claro.                                                   |
| fontFamily          | String               | 'monospace'              | Familia de la fuente del código y de los números de línea.                           |
| fontSize            | double               | 14.0                     | Tamaño de la fuente del código y de los números de línea.                            |
| lineHeight          | double               | 1.35                     | Altura de cada línea, como múltiplo del tamaño de la fuente.                         |
| softWrap            | bool                 | true                     | Ajusta las líneas largas. Cuando es falso, el código se desplaza en horizontal.      |
| showLineNumbers     | bool                 | true                     | Muestra los números de línea.                                                        |
| lineNumberOffset    | int                  | 1                        | Número de la primera línea.                                                          |
| maxCharCount        | int?                 | null                     | Cantidad de dígitos reservados para los números de línea.                            |
| highlightedLines    | Set\<int\>           | {}                       | Números de las líneas a destacar, tal como se muestran.                              |
| enableCodeSelection | bool                 | true                     | Permite seleccionar y copiar el código.                                              |
| showCopyButton      | bool                 | false                    | Muestra un botón que copia todo el código.                                           |
| onCopied            | VoidCallback?        | null                     | Se llama después de usar el botón de copiar.                                         |
| showBackground      | bool                 | false                    | Pinta el color de fondo del tema.                                                    |
| padding             | EdgeInsetsGeometry   | EdgeInsets.zero          | Espacio alrededor del código.                                                        |
| borderRadius        | BorderRadiusGeometry | BorderRadius.zero        | Radio de las esquinas del fondo.                                                     |

## Contribuir

1. Haga un fork del proyecto y cree una rama.
2. Active los hooks de Git, que verifican los mensajes de commit y ejecutan las pruebas antes de cada push:

   ```bash
   git config core.hooksPath .githooks
   ```

3. Haga el commit de los cambios siguiendo [Conventional Commits](https://www.conventionalcommits.org/), por ejemplo `fix(tokenizer): handle nested comments`.
4. Haga el push de la rama y abra un Pull Request.

Ejecute `./scripts/check.sh` en cualquier momento para correr todas las verificaciones.

## Licencia

Distribuido bajo la Licencia MIT. Vea el archivo [LICENSE](LICENSE) para más información.

## Autor

Desarrollado por **Dário Matias**:

- **Portafolio**: [dariomatias-dev](https://dariomatias-dev.com)
- **GitHub**: [dariomatias-dev](https://github.com/dariomatias-dev)
- **Correo electrónico**: [dariomatias.dev@gmail.com](mailto:dariomatias.dev@gmail.com)
- **Instagram**: [@dariomatias_dev](https://instagram.com/dariomatias_dev)
- **LinkedIn**: [linkedin.com/in/dariomatias-dev](https://linkedin.com/in/dariomatias-dev)
