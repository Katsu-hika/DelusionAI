// ignore_for_file: unused_element_parameter, unused_element

import 'package:flutter/material.dart';

/// Represents a styled segment of text.
class _Segment {
  final int start;
  final int end; // exclusive
  final bool isQuoted;
  final int asteriskLevel; // 0 = none, 1 = italic, 2 = bold, 3 = bold+italic

  const _Segment({
    required this.start,
    required this.end,
    this.isQuoted = false,
    this.asteriskLevel = 0,
  });
}

List<TextSpan> parseInlineMarkdown(String text, TextStyle baseStyle) {
  // ── Step 1: find valid quote ranges ──────────────────────────────────────
  // A quote range is valid only if both open and close quotes exist.
  final List<({int start, int end})> quoteRanges = [];
  int i = 0;
  while (i < text.length) {
    if (text[i] == '"') {
      final closeIndex = text.indexOf('"', i + 1);
      if (closeIndex != -1) {
        quoteRanges.add((start: i, end: closeIndex));
        i = closeIndex + 1;
      } else {
        i++; // unmatched open quote — skip
      }
    } else {
      i++;
    }
  }

  // ── Step 2: find valid asterisk ranges (not overlapping themselves) ───────
  // Priority: try *** first, then **, then *.
  // We scan left to right and greedily match the longest run.
  final List<({int start, int end, int level})> asteriskRanges = [];
  i = 0;
  while (i < text.length) {
    if (text[i] != '*') { i++; continue; }

    // count consecutive asterisks at position i
    int runLen = 0;
    while (i + runLen < text.length && text[i + runLen] == '*') runLen++;

    // try to match level 3, 2, 1 in descending order
    bool matched = false;
    for (final level in [3, 2, 1]) {
      if (runLen < level) continue;
      final marker = '*' * level;
      final contentStart = i + level;
      final closeIndex = text.indexOf(marker, contentStart);
      if (closeIndex == -1) continue;
      // Make sure the close run is exactly `level` asterisks
      // (avoid *** matching inside *****)
      final afterClose = closeIndex + level;
      final isExactClose = afterClose >= text.length || text[afterClose] != '*';
      final isExactOpen  = i == 0 || text[i - 1] != '*';
      if (!isExactClose || !isExactOpen) continue;

      asteriskRanges.add((start: i, end: afterClose - 1, level: level));
      i = afterClose;
      matched = true;
      break;
    }
    if (!matched) i++;
  }

  // ── Step 3: build a merged segment list ──────────────────────────────────
  // For every character position, determine (isQuoted, asteriskLevel).
  // Using two flat boolean/int arrays is O(n) and cache-friendly.
  final quotedFlags    = List<bool>.filled(text.length, false);
  final asteriskLevels = List<int>.filled(text.length, 0);

  for (final q in quoteRanges) {
    for (int k = q.start; k <= q.end; k++) quotedFlags[k] = true;
  }
  for (final a in asteriskRanges) {
    for (int k = a.start; k <= a.end; k++) asteriskLevels[k] = a.level;
  }

  // ── Step 4: walk through and emit TextSpans ───────────────────────────────
  final spans = <TextSpan>[];
  int pos = 0;

  while (pos < text.length) {
    final bool q = quotedFlags[pos];
    final int  a = asteriskLevels[pos];

    // find how far this (q, a) combination extends
    int end = pos + 1;
    while (end < text.length && quotedFlags[end] == q && asteriskLevels[end] == a) end++;

    String chunk = text.substring(pos, end);

    // hide asterisk markers (the marker chars themselves, not the content)
    if (a > 0) {
      final marker = '*' * a;
      // strip leading marker if chunk starts with it
      if (chunk.startsWith(marker)) chunk = chunk.substring(a);
      // strip trailing marker if chunk ends with it
      if (chunk.endsWith(marker)) chunk = chunk.substring(0, chunk.length - a);
    }

    if (chunk.isNotEmpty) {
      final style = baseStyle.copyWith(
        color:      q ? Colors.blue : null,
        fontStyle:  (a == 1 || a == 3) ? FontStyle.italic : FontStyle.normal,
        fontWeight: (a == 2 || a == 3) ? FontWeight.bold  : FontWeight.normal,
      );
      spans.add(TextSpan(text: chunk, style: style));
    }

    pos = end;
  }

  return spans;
}

class StreamingMarkdownText extends StatelessWidget {
  final String text;
  final TextStyle? style;

  const StreamingMarkdownText({
    super.key,
    required this.text,
    this.style,
  });

  @override
  Widget build(BuildContext context) {
    final base = style ?? DefaultTextStyle.of(context).style;
    final spans = parseInlineMarkdown(text, base);

    return RichText(
      text: TextSpan(children: spans),
    );
  }
}

Future<void> simulateStreaming({
  required String fullMessage,
  required void Function(String accumulated) onUpdate,
  Duration charDelay = const Duration(milliseconds: 30),
}) async {
  String buffer = '';
  for (final char in fullMessage.runes.map(String.fromCharCode)) {
    buffer += char;
    onUpdate(buffer);
    await Future.delayed(charDelay);
  }
}

class ChatScreen extends StatefulWidget {
  const ChatScreen({super.key});

  @override
  State<ChatScreen> createState() => _ChatScreenState();
}

class _ChatScreenState extends State<ChatScreen> {
  String _buffer = '';
  bool _isStreaming = false;

  static const _testMessage =
      'This is a "quoted section" and this is **bold**, '
      'while *italic* and ***bold italic*** are also supported. '
      'You can even mix them: "*italic inside quotes*" or '
      '"**bold inside quotes**" or *"quoted inside italic"*.';

  Future<void> _startStreaming() async {
    setState(() {
      _buffer = '';
      _isStreaming = true;
    });

    await simulateStreaming(
      fullMessage: _testMessage,
      onUpdate: (accumulated) => setState(() => _buffer = accumulated),
    );

    setState(() => _isStreaming = false);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Streaming Markdown Test')),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            StreamingMarkdownText(
              text: _buffer,
              style: const TextStyle(fontSize: 16),
            ),
            const SizedBox(height: 24),
            ElevatedButton(
              onPressed: _isStreaming ? null : _startStreaming,
              child: Text(_isStreaming ? 'Streaming...' : 'Start Stream'),
            ),
          ],
        ),
      ),
    );
  }
}

