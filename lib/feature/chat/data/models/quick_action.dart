/// الأيقونات المتاحة للأزرار السريعة (الـ UI بيحوّلها لـ IconData).
enum QuickActionIcon { sparkle, document, quiz, homework }

/// زر سريع فوق الشات.
///
/// إذا [usesQuizApi] = true → `POST /api/quiz` (كويز MCQ منظم).
/// وإلا → `POST /api/chat` بنص الـ [prompt].
class QuickAction {
  const QuickAction(
    this.label,
    this.prompt,
    this.icon, {
    this.usesQuizApi = false,
    this.numQuestions = 5,
  });

  final String label;
  final String prompt;
  final QuickActionIcon icon;
  final bool usesQuizApi;
  final int numQuestions;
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
    'Practice Exam',
    QuickActionIcon.quiz,
    usesQuizApi: true,
    numQuestions: 5,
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
