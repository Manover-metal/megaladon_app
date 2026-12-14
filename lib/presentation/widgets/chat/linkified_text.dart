import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:url_launcher/url_launcher.dart';

/// Текст сообщения, в котором ссылки и телефоны кликабельны.
class LinkifiedText extends StatefulWidget {
  const LinkifiedText(this.text, {this.style, super.key});

  final String text;
  final TextStyle? style;

  static final pattern =
      RegExp(r'(https?://[^\s]*[^\s.,;:!?)]|www\.[^\s]*[^\s.,;:!?)]|\+?\d[\d\s\-()]{8,}\d)');

  /// Адрес для launchUrl: ссылка — как есть (www. → https://), номер — tel:.
  static Uri uriFor(String match) {
    if (match.startsWith('http')) return Uri.parse(match);
    if (match.startsWith('www.')) return Uri.parse('https://$match');
    return Uri.parse('tel:${match.replaceAll(RegExp(r'[^\d+]'), '')}');
  }

  @override
  State<LinkifiedText> createState() => _LinkifiedTextState();
}

class _LinkifiedTextState extends State<LinkifiedText> {
  final _recognizers = <TapGestureRecognizer>[];

  @override
  void dispose() {
    for (final r in _recognizers) {
      r.dispose();
    }
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    for (final r in _recognizers) {
      r.dispose();
    }
    _recognizers.clear();
    final linkStyle = TextStyle(
      color: Theme.of(context).colorScheme.primary,
      decoration: TextDecoration.underline,
    );
    final spans = <InlineSpan>[];
    var last = 0;
    for (final m in LinkifiedText.pattern.allMatches(widget.text)) {
      if (m.start > last) {
        spans.add(TextSpan(text: widget.text.substring(last, m.start)));
      }
      final value = m.group(0)!;
      final r = TapGestureRecognizer()
        ..onTap = () => launchUrl(LinkifiedText.uriFor(value),
            mode: LaunchMode.externalApplication);
      _recognizers.add(r);
      spans.add(TextSpan(text: value, style: linkStyle, recognizer: r));
      last = m.end;
    }
    if (last < widget.text.length) {
      spans.add(TextSpan(text: widget.text.substring(last)));
    }
    return Text.rich(TextSpan(style: widget.style, children: spans));
  }
}
