/// الأيقونات المتاحة للأزرار السريعة (الـ UI بيحوّلها لـ IconData).
enum QuickActionIcon { sparkle, document, quiz, homework }

/// زر سريع فوق الشات: بيرسل الـ [prompt] مباشرة.
class QuickAction {
  const QuickAction(this.label, this.prompt, this.icon);

  final String label;
  final String prompt;
  final QuickActionIcon icon;
}

const defaultQuickActions = <QuickAction>[
  QuickAction(
    'Explain Chapter 1',
    'Explain Chapter 1 step by step, with the key ideas and an example.',
    QuickActionIcon.sparkle,
  ),
  QuickAction(
    'Summarize Quiz',
    'Summarize the main points I should remember for the quiz.',
    QuickActionIcon.document,
  ),
  QuickAction(
    'Practice Exam',
    'Create a 5-question multiple-choice quiz from my enrolled lectures only. '
        'For each question give 4 options (A-D), mark the correct answer, '
        'and add a short explanation from the lecture.',
    QuickActionIcon.quiz,
  ),
  QuickAction(
    'Homework Review',
    'Help me review my homework: list the concepts I should double check.',
    QuickActionIcon.homework,
  ),
];

const quickCheckPrompt =
    'Give me a 60-second concept check on what we just covered: 3 short questions, one at a time.';
const simplerPrompt =
    'Explain that again in simpler terms, with an everyday example.';
