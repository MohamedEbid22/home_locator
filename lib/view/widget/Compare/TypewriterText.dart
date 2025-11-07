import 'dart:async';
import 'package:flutter/material.dart';
import 'package:flutter_markdown/flutter_markdown.dart';

class TypewriterText extends StatefulWidget {
  final String text;
  final Duration charDelay;
  final VoidCallback? onComplete;
  final bool respectNewlines;
  final bool renderMarkdown;

  const TypewriterText({
    Key? key,
    required this.text,
    this.charDelay = const Duration(milliseconds: 20),
    this.onComplete,
    this.respectNewlines = true,
    this.renderMarkdown = true,
  }) : super(key: key);

  @override
  State<TypewriterText> createState() => _TypewriterTextState();
}

class _TypewriterTextState extends State<TypewriterText> {
  Timer? _timer;
  String _visible = '';
  int _index = 0;
  String _source = '';

  @override
  void initState() {
    super.initState();
    _startTyping(widget.text);
  }

  @override
  void didUpdateWidget(covariant TypewriterText oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.text != widget.text) {
      _startTyping(widget.text);
    }
  }

  void _startTyping(String newText) {
    _timer?.cancel();
    _visible = '';
    _index = 0;
    _source = newText;

    if (_source.isEmpty) {
      setState(() {});
      widget.onComplete?.call();
      return;
    }

    _timer = Timer.periodic(widget.charDelay, (t) {
      if (!mounted) {
        t.cancel();
        return;
      }

      if (_index >= _source.length) {
        t.cancel();
        widget.onComplete?.call();
        return;
      }

      setState(() {
        _index++;
        _visible = _source.substring(0, _index);
      });
    });
  }

  @override
  void dispose() {
    _timer?.cancel();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    if (widget.renderMarkdown) {
      return MarkdownBody(
        data:
            widget.respectNewlines ? _visible : _visible.replaceAll('\n', ' '),
        styleSheet: MarkdownStyleSheet(
          p: const TextStyle(fontSize: 15, height: 1.6),
        ),
      );
    }

    return Text(_visible, style: const TextStyle(fontSize: 15, height: 1.6));
  }
}
