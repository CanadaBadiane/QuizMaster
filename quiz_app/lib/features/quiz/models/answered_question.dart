import 'question.dart';

class AnsweredQuestion {
  final Question question;
  final int selectedIndex; // -1 = aucune réponse
  final bool isCorrect;

  const AnsweredQuestion({
    required this.question,
    required this.selectedIndex,
    required this.isCorrect,
  });
}
