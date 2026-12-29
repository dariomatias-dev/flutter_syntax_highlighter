<br>
<div align="center">
  <img src="https://img.shields.io/badge/Flutter-02569B?style=for-the-badge&logo=flutter&logoColor=white" alt="Flutter">
  <img src="https://img.shields.io/badge/Dart-0175C2?style=for-the-badge&logo=dart&logoColor=white" alt="Dart">
</div>
<br>

<p align="center">
  <strong>Idioma:</strong>
  <a href="README.md">English</a> | <a href="README.es.md">Español</a> | <strong>Português (BR)</strong>
</p>

<h1 align="center">Flutter Syntax Highlighter</h1>

<p align="center">
  Um widget Flutter que exibe código Dart e Flutter com destaque de sintaxe, temas, numeração de linhas e seleção de texto.
  <br>
  <a href="#sobre-o-projeto"><strong>Explorar a documentação »</strong></a>
  <br><br>
  <a href="https://pub.dev/packages/flutter_syntax_highlighter">Ver no pub.dev</a>
  ·
  <a href="https://dariomatias-dev.github.io/flutter_syntax_highlighter/">Demonstração</a>
  ·
  <a href="https://github.com/dariomatias-dev/flutter_syntax_highlighter/issues">Reportar Bug</a>
  ·
  <a href="https://github.com/dariomatias-dev/flutter_syntax_highlighter/issues">Solicitar Funcionalidade</a>
</p>

<div align="center">
  <a href="https://pub.dev/packages/flutter_syntax_highlighter"><img src="https://img.shields.io/pub/v/flutter_syntax_highlighter.svg" alt="Versão no pub.dev"></a>
  <a href="https://pub.dev/packages/flutter_syntax_highlighter/score"><img src="https://img.shields.io/pub/likes/flutter_syntax_highlighter" alt="Likes no pub.dev"></a>
  <a href="https://pub.dev/packages/flutter_syntax_highlighter/score"><img src="https://img.shields.io/pub/points/flutter_syntax_highlighter" alt="Pontos no pub.dev"></a>
  <a href="https://pub.dev/packages/flutter_syntax_highlighter/score"><img src="https://img.shields.io/pub/dm/flutter_syntax_highlighter" alt="Downloads mensais no pub.dev"></a>
  <a href="https://github.com/dariomatias-dev/flutter_syntax_highlighter/actions/workflows/ci.yaml"><img src="https://github.com/dariomatias-dev/flutter_syntax_highlighter/actions/workflows/ci.yaml/badge.svg?branch=main" alt="Status do CI"></a>
  <a href="LICENSE"><img src="https://img.shields.io/github/license/dariomatias-dev/flutter_syntax_highlighter" alt="Licença: MIT"></a>
</div>

## Sumário

- [Sobre o Projeto](#sobre-o-projeto)
- [Prévia](#prévia)
- [Funcionalidades](#funcionalidades)
- [Começando](#começando)
  - [Requisitos](#requisitos)
  - [Instalação](#instalação)
- [Uso](#uso)
  - [Uso Básico](#uso-básico)
  - [Aparência do Bloco de Código](#aparência-do-bloco-de-código)
  - [Temas Personalizados](#temas-personalizados)
  - [Fontes](#fontes)
- [Propriedades](#propriedades)
- [Contribuindo](#contribuindo)
- [Licença](#licença)
- [Autor](#autor)

## Sobre o Projeto

O Flutter Syntax Highlighter exibe código Dart e Flutter dentro de um aplicativo, como faria um editor de código. É indicado para tutoriais, documentação e qualquer tela que mostre código-fonte.

Ele é voltado apenas para Dart. Isso permite tratar detalhes que ferramentas genéricas costumam errar, como interpolações aninhadas, raw strings e palavras que só são reservadas em certas posições.

## Prévia

<p align="center">
  <img src="https://raw.githubusercontent.com/dariomatias-dev/flutter_syntax_highlighter/refs/heads/main/screenshots/dracula.jpg" alt="Dracula" width="270">
  <img src="https://raw.githubusercontent.com/dariomatias-dev/flutter_syntax_highlighter/refs/heads/main/screenshots/github_light.jpg" alt="GitHub Light" width="270">
  <img src="https://raw.githubusercontent.com/dariomatias-dev/flutter_syntax_highlighter/refs/heads/main/screenshots/night_owl.jpg" alt="Night Owl" width="270">
</p>

Veja [todos os 27 temas](docs/themes.md) ou [experimente no navegador](https://dariomatias-dev.github.io/flutter_syntax_highlighter/).

## Funcionalidades

- Seleção de várias linhas que copia o código original, com as quebras de linha
- 27 temas, como Dracula, Nord, GitHub e VS Code, incluindo opções acessíveis e de alto contraste
- Temas personalizados, criados do zero ou adaptados de um existente
- Modo claro e escuro, seguindo o tema do aplicativo ou definido manualmente
- Numeração que continua alinhada quando linhas longas quebram
- Quebra de linha ou rolagem horizontal
- Linhas destacadas
- Botão de copiar, fundo, espaçamento e cantos arredondados opcionais
- Exibição rápida de código com milhares de linhas

## Começando

### Requisitos

| Requisito | Versão             |
| --------- | ------------------ |
| Flutter   | 3.32.1 ou superior |
| Dart      | 3.8.1 ou superior  |

### Instalação

Adicione o pacote ao seu projeto:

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

Use uma raw string (`r'''...'''`) para código que contenha `$` ou `\`.

Veja o [aplicativo de exemplo](example/lib/main.dart) para mais opções.

### Aparência do Bloco de Código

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

Adapte um tema existente com `copyWith`:

```dart
final SyntaxColorSchema myTheme = SyntaxThemes.dracula.copyWith(
  commentColor: const Color(0xFF8BE9FD),
  annotationColor: const Color(0xFFFFB86C),
);
```

Ou defina todas as cores estendendo `SyntaxColorSchema`:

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

Passe o tema em `lightColorSchema` ou `darkColorSchema`.

### Fontes

O código usa a fonte monoespaçada da plataforma. O Flutter web não acessa as fontes do sistema, então inclua uma fonte monoespaçada no seu aplicativo e passe o nome dela em `fontFamily`.

## Propriedades

| Propriedade         | Tipo                 | Padrão                   | Descrição                                                                    |
| ------------------- | -------------------- | ------------------------ | ---------------------------------------------------------------------------- |
| code                | String               | -                        | O código-fonte a exibir. Obrigatório.                                        |
| isDarkMode          | bool?                | null                     | Seleciona o esquema escuro ou claro. Segue o tema do aplicativo quando nulo. |
| darkColorSchema     | SyntaxColorSchema?   | SyntaxThemes.vsCodeDark  | Esquema de cores do modo escuro.                                             |
| lightColorSchema    | SyntaxColorSchema?   | SyntaxThemes.vsCodeLight | Esquema de cores do modo claro.                                              |
| fontFamily          | String               | 'monospace'              | Família da fonte do código e da numeração.                                   |
| fontSize            | double               | 14.0                     | Tamanho da fonte do código e da numeração.                                   |
| lineHeight          | double               | 1.35                     | Altura de cada linha, como múltiplo do tamanho da fonte.                     |
| softWrap            | bool                 | true                     | Quebra linhas longas. Quando falso, o código rola na horizontal.             |
| showLineNumbers     | bool                 | true                     | Exibe a numeração das linhas.                                                |
| lineNumberOffset    | int                  | 1                        | Número da primeira linha.                                                    |
| maxCharCount        | int?                 | null                     | Quantidade de dígitos reservados para a numeração.                           |
| highlightedLines    | Set\<int\>           | {}                       | Números das linhas a destacar, como exibidos.                                |
| enableCodeSelection | bool                 | true                     | Permite selecionar e copiar o código.                                        |
| showCopyButton      | bool                 | false                    | Exibe um botão que copia todo o código.                                      |
| onCopied            | VoidCallback?        | null                     | Chamado depois que o botão de copiar é usado.                                |
| showBackground      | bool                 | false                    | Pinta a cor de fundo do tema.                                                |
| padding             | EdgeInsetsGeometry   | EdgeInsets.zero          | Espaço ao redor do código.                                                   |
| borderRadius        | BorderRadiusGeometry | BorderRadius.zero        | Raio dos cantos do fundo.                                                    |

## Contribuindo

1. Faça um fork do projeto e crie uma branch.
2. Ative os hooks do Git, que verificam as mensagens de commit e rodam os testes antes de cada push:

   ```bash
   git config core.hooksPath .githooks
   ```

3. Faça o commit das alterações seguindo o [Conventional Commits](https://www.conventionalcommits.org/), por exemplo `fix(tokenizer): handle nested comments`.
4. Faça o push da branch e abra um Pull Request.

Execute `./scripts/check.sh` a qualquer momento para rodar todas as verificações.

## Licença

Distribuído sob a Licença MIT. Veja o arquivo [LICENSE](LICENSE) para mais informações.

## Autor

Desenvolvido por **Dário Matias**:

- **Portfólio**: [dariomatias-dev](https://dariomatias-dev.com)
- **GitHub**: [dariomatias-dev](https://github.com/dariomatias-dev)
- **E-mail**: [dariomatias.dev@gmail.com](mailto:dariomatias.dev@gmail.com)
- **Instagram**: [@dariomatias_dev](https://instagram.com/dariomatias_dev)
- **LinkedIn**: [linkedin.com/in/dariomatias-dev](https://linkedin.com/in/dariomatias-dev)
