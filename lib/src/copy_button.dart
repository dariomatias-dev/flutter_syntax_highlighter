import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

/// Copies [code] to the clipboard and briefly shows a confirmation icon.
class CopyButton extends StatefulWidget {
  const CopyButton({
    super.key,
    required this.code,
    required this.color,
    this.onCopied,
  });

  final String code;
  final Color color;
  final VoidCallback? onCopied;

  @override
  State<CopyButton> createState() => _CopyButtonState();
}

class _CopyButtonState extends State<CopyButton> {
  static const _confirmationDuration = Duration(seconds: 2);

  Timer? _confirmation;

  Future<void> _copy() async {
    await Clipboard.setData(ClipboardData(text: widget.code));
    if (!mounted) return;

    _confirmation?.cancel();
    setState(() {
      _confirmation = Timer(_confirmationDuration, () {
        setState(() => _confirmation = null);
      });
    });
    widget.onCopied?.call();
  }

  @override
  void dispose() {
    _confirmation?.cancel();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Material(
      type: MaterialType.transparency,
      child: IconButton(
        onPressed: _copy,
        tooltip: MaterialLocalizations.of(context).copyButtonLabel,
        iconSize: 18,
        color: widget.color,
        icon: Icon(_confirmation == null ? Icons.copy : Icons.check),
      ),
    );
  }
}
