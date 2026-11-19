import '../models/content_block.dart';

/// Markdown مصغّر: فقرات، قوائم نقطية/رقمية، **عريض**، `كود`، بلوك ``` أو $$ للمعادلات.
/// مقصود يكون خفيف وبدون حزم خارجية — بيتنفذ مرة وحدة لكل تحديث (مش داخل build).
/// بيتحمّل النص الناقص أثناء البث (مثلاً ** أو ``` غير مغلقة).

final _bullet = RegExp(r'^\s*([-*•]|\d+[.)])\s+(.*)$');
final _heading = RegExp(r'^\s{0,3}#{1,6}\s+(.*)$');
final _fenceOpen = RegExp(r'^\s*```(.*)$');
final _fenceClose = RegExp(r'^\s*```\s*$');
final _rule = RegExp(r'^\s*([-*_])(\s*\1){2,}\s*$');

List<ContentBlock> parseMarkdownLite(String text) {
  final blocks = <ContentBlock>[];
  final lines = text.replaceAll('\r\n', '\n').split('\n');

  final para = <String>[];
  var rawItems = <String>[];
  var ordered = false;
  var lastWasBlank = false;

  void flushPara() {
    if (para.isEmpty) return;
    blocks.add(ParagraphBlock(parseInline(para.join('\n'))));
    para.clear();
  }

  void flushList() {
    if (rawItems.isEmpty) return;
    blocks.add(
      BulletsBlock([for (final r in rawItems) _toItem(r)], ordered: ordered),
    );
    rawItems = <String>[];
  }

  for (var i = 0; i < lines.length; i++) {
    final line = lines[i];

    // ``` ... ```  → معادلة/كود
    final open = _fenceOpen.firstMatch(line);
    if (open != null) {
      flushPara();
      flushList();
      final info = open.group(1)!.trim();
      final code = <String>[];
      i++;
      while (i < lines.length && !_fenceClose.hasMatch(lines[i])) {
        code.add(lines[i]);
        i++;
      }
      blocks.add(
        FormulaBlock(
          code.join('\n').trimRight(),
          label: info.toLowerCase().startsWith('formula') ? info : null,
        ),
      );
      lastWasBlank = false;
      continue;
    }

    // $$ ... $$
    final t = line.trim();
    if (t.startsWith(r'$$')) {
      flushPara();
      flushList();
      if (t.length > 4 && t.endsWith(r'$$')) {
        blocks.add(FormulaBlock(t.substring(2, t.length - 2).trim()));
      } else {
        final code = <String>[];
        final first = t.substring(2).trim();
        if (first.isNotEmpty) code.add(first);
        i++;
        while (i < lines.length && !lines[i].trim().startsWith(r'$$')) {
          code.add(lines[i]);
          i++;
        }
        blocks.add(FormulaBlock(code.join('\n').trim()));
      }
      lastWasBlank = false;
      continue;
    }

    if (t.isEmpty) {
      flushPara();
      lastWasBlank = true;
      continue;
    }

    if (_rule.hasMatch(line)) {
      flushPara();
      flushList();
      lastWasBlank = false;
      continue;
    }

    final bullet = _bullet.firstMatch(line);
    if (bullet != null) {
      flushPara();
      if (rawItems.isEmpty) ordered = RegExp(r'^\s*\d').hasMatch(line);
      rawItems.add(bullet.group(2)!);
      lastWasBlank = false;
      continue;
    }

    final heading = _heading.firstMatch(line);
    if (heading != null) {
      flushPara();
      flushList();
      blocks.add(
        ParagraphBlock([
          for (final r in parseInline(heading.group(1)!))
            r.copyWith(bold: true),
        ]),
      );
      lastWasBlank = false;
      continue;
    }

    // سطر متابعة لبند قائمة (مسافة بادئة، بدون سطر فاضي قبله)
    if (rawItems.isNotEmpty &&
        !lastWasBlank &&
        RegExp(r'^\s{2,}\S').hasMatch(line)) {
      rawItems[rawItems.length - 1] = '${rawItems.last} $t';
      continue;
    }

    flushList();
    para.add(line);
    lastWasBlank = false;
  }

  flushPara();
  flushList();
  return blocks;
}

BulletItem _toItem(String raw) {
  final runs = parseInline(raw);
  var n = 0;
  while (n < runs.length && runs[n].bold) {
    n++;
  }
  if (n == 0) return BulletItem(body: runs);

  final title = [...runs.sublist(0, n)];
  var body = [...runs.sublist(n)];
  if (body.isNotEmpty) {
    var first = body.first.text.trimLeft();
    if (first.startsWith(':') && !title.last.text.trimRight().endsWith(':')) {
      title[title.length - 1] = title.last.copyWith(
        text: '${title.last.text.trimRight()}:',
      );
      first = first.substring(1).trimLeft();
    }
    body[0] = body.first.copyWith(text: first);
    if (body.first.text.isEmpty) body = body.sublist(1);
  }
  return BulletItem(title: title, body: body);
}

/// **عريض** و`كود` داخل السطر. ** غير المغلقة بتخلّي الباقي عريض (مناسب للبث).
List<TextRun> parseInline(String input) {
  final runs = <TextRun>[];
  final buf = StringBuffer();
  var bold = false;

  void flush() {
    if (buf.isEmpty) return;
    runs.add(TextRun(buf.toString(), bold: bold));
    buf.clear();
  }

  var i = 0;
  while (i < input.length) {
    if (input.startsWith('**', i)) {
      flush();
      bold = !bold;
      i += 2;
      continue;
    }
    if (input[i] == '`') {
      final end = input.indexOf('`', i + 1);
      if (end > i) {
        flush();
        runs.add(TextRun(input.substring(i + 1, end), bold: bold, code: true));
        i = end + 1;
        continue;
      }
    }
    buf.write(input[i]);
    i++;
  }
  flush();
  return runs;
}
