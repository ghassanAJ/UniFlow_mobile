import 'package:equatable/equatable.dart';

/// جزء نص بتنسيق (عادي / عريض / كود / مميّز بالبرتقالي).
class TextRun extends Equatable {
  const TextRun(
    this.text, {
    this.bold = false,
    this.code = false,
    this.highlight = false,
  });

  final String text;
  final bool bold;
  final bool code;
  final bool highlight;

  TextRun copyWith({String? text, bool? bold}) => TextRun(
    text ?? this.text,
    bold: bold ?? this.bold,
    code: code,
    highlight: highlight,
  );

  @override
  List<Object?> get props => [text, bold, code, highlight];
}

/// بلوكات المحتوى الغني اللي بيرسمها الـ UI (بتنحسب مرة وحدة بالـ Cubit مش وقت الرسم).
sealed class ContentBlock extends Equatable {
  const ContentBlock();
}

class ParagraphBlock extends ContentBlock {
  const ParagraphBlock(this.runs);
  final List<TextRun> runs;

  @override
  List<Object?> get props => [runs];
}

class BulletItem extends Equatable {
  const BulletItem({this.title = const [], this.body = const []});

  /// العنوان العريض بأول البند (مثل "Tensile Equilibrium:") — ممكن يكون فاضي.
  final List<TextRun> title;
  final List<TextRun> body;

  @override
  List<Object?> get props => [title, body];
}

class BulletsBlock extends ContentBlock {
  const BulletsBlock(this.items, {this.ordered = false});
  final List<BulletItem> items;
  final bool ordered;

  @override
  List<Object?> get props => [items, ordered];
}

/// معادلة / كود (بلوك ``` أو $$).
class FormulaBlock extends ContentBlock {
  const FormulaBlock(this.code, {this.label});
  final String code;
  final String? label;

  @override
  List<Object?> get props => [code, label];
}
