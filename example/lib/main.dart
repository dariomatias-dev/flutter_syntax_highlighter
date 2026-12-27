import 'package:flutter/material.dart';
import 'package:flutter_syntax_highlighter/flutter_syntax_highlighter.dart';

void main() {
  runApp(const MyApp());
}

const sampleCode = '''
import 'package:flutter/material.dart';

class CounterPage extends StatefulWidget {
  const CounterPage({super.key});

  @override
  State<CounterPage> createState() => _CounterPageState();
}

class _CounterPageState extends State<CounterPage> {
  int _count = 0;

  void _increment() {
    setState(() {
      _count++;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Counter'),
      ),
      body: Center(
        child: Text(
          'Count: \$_count',
          style: Theme.of(context).textTheme.headlineMedium,
        ),
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: _increment,
        child: const Icon(Icons.add),
      ),
    );
  }
}

''';

const themes = <String, SyntaxColorSchema>{
  'VS Code Light': SyntaxThemes.vsCodeLight,
  'VS Code Dark': SyntaxThemes.vsCodeDark,
  'Dracula': SyntaxThemes.dracula,
  'GitHub Light': SyntaxThemes.githubLight,
  'Nord': SyntaxThemes.nord,
  'Solarized Light': SyntaxThemes.solarizedLight,
};

class MyApp extends StatefulWidget {
  const MyApp({super.key});

  @override
  State<MyApp> createState() => _MyAppState();
}

class _MyAppState extends State<MyApp> {
  final _messengerKey = GlobalKey<ScaffoldMessengerState>();

  String _theme = themes.keys.first;
  bool _showLineNumbers = true;
  bool _enableCodeSelection = true;
  bool _softWrap = true;
  bool _highlightLines = false;
  double _fontSize = 14.0;

  void _showCopiedMessage() {
    _messengerKey.currentState?.showSnackBar(
      const SnackBar(content: Text('Code copied')),
    );
  }

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Flutter Syntax Highlighter',
      scaffoldMessengerKey: _messengerKey,
      debugShowCheckedModeBanner: false,
      home: Scaffold(
        appBar: AppBar(title: const Text('Flutter Syntax Highlighter')),
        body: SafeArea(
          child: ListView(
            padding: const EdgeInsets.all(16.0),
            children: <Widget>[
              Wrap(
                spacing: 8.0,
                runSpacing: 8.0,
                crossAxisAlignment: WrapCrossAlignment.center,
                children: <Widget>[
                  DropdownButton<String>(
                    value: _theme,
                    items: [
                      for (final name in themes.keys)
                        DropdownMenuItem(value: name, child: Text(name)),
                    ],
                    onChanged: (value) => setState(() => _theme = value!),
                  ),
                  FilterChip(
                    label: const Text('Line numbers'),
                    selected: _showLineNumbers,
                    onSelected: (value) =>
                        setState(() => _showLineNumbers = value),
                  ),
                  FilterChip(
                    label: const Text('Selection'),
                    selected: _enableCodeSelection,
                    onSelected: (value) =>
                        setState(() => _enableCodeSelection = value),
                  ),
                  FilterChip(
                    label: const Text('Wrap lines'),
                    selected: _softWrap,
                    onSelected: (value) => setState(() => _softWrap = value),
                  ),
                  FilterChip(
                    label: const Text('Highlight lines'),
                    selected: _highlightLines,
                    onSelected: (value) =>
                        setState(() => _highlightLines = value),
                  ),
                ],
              ),
              Slider(
                label: 'Font size',
                value: _fontSize,
                min: 10.0,
                max: 24.0,
                divisions: 14,
                onChanged: (value) => setState(() => _fontSize = value),
              ),
              SyntaxHighlighter(
                code: sampleCode,
                lightColorSchema: themes[_theme],
                fontSize: _fontSize,
                showLineNumbers: _showLineNumbers,
                enableCodeSelection: _enableCodeSelection,
                softWrap: _softWrap,
                highlightedLines: _highlightLines
                    ? const {14, 15, 16, 17, 18}
                    : const {},
                showBackground: true,
                padding: const EdgeInsets.all(16.0),
                borderRadius: BorderRadius.circular(12.0),
                showCopyButton: true,
                onCopied: _showCopiedMessage,
              ),
            ],
          ),
        ),
      ),
    );
  }
}
