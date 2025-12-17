import 'question.dart';

class AnsweredQuestion {
  final Question question;
  final int? selectedIndex;   // QCM / imageMcq
  final bool? selectedBool;   // vrai/faux
  final String? userText;     // réponse courte
  final bool isCorrect;

  // nouveaux champs pour l’écran résultat
  final int basePoints;
  final int speedBonus;
  final int streakBonus;
  final int penalty;
  final int pointsDelta; // ce qui a été ajouté (ou retiré) au score

  AnsweredQuestion({
    required this.question,
    required this.isCorrect,
    this.selectedIndex,
    this.selectedBool,
    this.userText,

    // par defaults pour ne rien casser
    this.basePoints = 0,
    this.speedBonus = 0,
    this.streakBonus = 0,
    this.penalty = 0,
    this.pointsDelta = 0,
  });
}
