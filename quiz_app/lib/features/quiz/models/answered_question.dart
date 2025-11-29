import 'question.dart';

class AnsweredQuestion {
  final Question question;

  /// Index choisi pour les QCM / vrai-faux / imageMcq
  /// -1 si la question n’utilise pas d’index (réponse courte)
  final int selectedIndex;

  /// Texte saisi par l'utilisateur pour les questions à réponse courte
  final String? userText;

  /// Résultat de la réponse
  final bool isCorrect;

  AnsweredQuestion({
    required this.question,
    required this.selectedIndex,
    required this.isCorrect,
    this.userText,
  });

  /// Texte lisible de la réponse de l'utilisateur
  String get userAnswerText {
    if (question.type == QuestionType.short) {
      return userText ?? '';
    }

    if (selectedIndex >= 0 && selectedIndex < question.options.length) {
      return question.options[selectedIndex];
    }

    return '';
  }
}
