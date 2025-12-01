import 'question.dart';

class AnsweredQuestion {
  final Question question;
  final int? selectedIndex;   // QCM / imageMcq
  final bool? selectedBool;   // vrai/faux (si tu veux plus tard)
  final String? userText;     // réponse courte
  final bool isCorrect;

  AnsweredQuestion({
    required this.question,
    required this.isCorrect,
    this.selectedIndex,
    this.selectedBool,
    this.userText,
  });
}
