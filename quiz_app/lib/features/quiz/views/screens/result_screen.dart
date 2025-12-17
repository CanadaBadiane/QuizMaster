import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../models/answered_question.dart';
import '../../models/question.dart';
import '../../viewmodels/quiz_view_model.dart';
import 'review_screen.dart';
import 'package:quiz_app/core/widgets/snow_button.dart';

class ResultScreen extends StatelessWidget {
  const ResultScreen({super.key});

  String _userAnswerText(AnsweredQuestion a) {
    final q = a.question;

    switch (q.type) {
      case QuestionType.short:
        return (a.userText ?? '').trim().isEmpty ? '—' : a.userText!.trim();

      case QuestionType.trueFalse:
        if (a.selectedBool != null) return a.selectedBool! ? 'Vrai' : 'Faux';
        if (a.selectedIndex != null) {
          return a.selectedIndex == 0 ? 'Vrai' : 'Faux';
        }
        return '—';

      case QuestionType.mcq:
      case QuestionType.imageMcq:
        if (a.selectedIndex == null) return '—';
        final i = a.selectedIndex!;
        if (i < 0 || i >= q.options.length) return '—';
        return q.options[i];
    }
  }

  String _correctAnswerText(Question q) {
    switch (q.type) {
      case QuestionType.short:
        return (q.correctText ?? '—').trim().isEmpty
            ? '—'
            : q.correctText!.trim();

      case QuestionType.trueFalse:
        if (q.correctBool != null) return q.correctBool! ? 'Vrai' : 'Faux';
        if (q.correctIndex != null)
          return q.correctIndex == 0 ? 'Vrai' : 'Faux';
        return '—';

      case QuestionType.mcq:
      case QuestionType.imageMcq:
        if (q.correctIndex == null) return '—';
        final i = q.correctIndex!;
        if (i < 0 || i >= q.options.length) return '—';
        return q.options[i];
    }
  }

  String _formatPointsDelta(int v) {
    if (v > 0) return '+$v';
    return '$v';
  }

  @override
  Widget build(BuildContext context) {
    final viewModel = context.watch<QuizViewModel>();

    final total = viewModel.questions.length;
    final points = viewModel.score;
    final wrong = viewModel.wrongAnswers;

    // ✅ % basé sur nb de bonnes réponses (pas sur les points)
    final correctCount = viewModel.answered.where((a) => a.isCorrect).length;
    final percent = total == 0 ? 0 : ((correctCount / total) * 100).round();

    final isDark = Theme.of(context).brightness == Brightness.dark;

    return Scaffold(
      appBar: AppBar(
        title: const Text('Résultat'),
        backgroundColor: isDark
            ? const Color.fromARGB(255, 64, 18, 116)
            : Colors.purple.shade400,
        actions: const [SnowButton()], // Ajout du bouton neige
      ),
      body: Container(
        decoration: BoxDecoration(
          gradient: LinearGradient(
            colors: isDark
                ? const [
                    Color.fromARGB(255, 91, 32, 159),
                    Color.fromARGB(255, 44, 2, 108),
                  ]
                : [Colors.purple.shade200, Colors.purple],
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
          ),
        ),
        child: SafeArea(
          child: Padding(
            padding: const EdgeInsets.all(16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                // ✅ Points (score avancé)
                Text(
                  'Points : $points',
                  style: const TextStyle(
                    fontSize: 26,
                    fontWeight: FontWeight.bold,
                  ),
                  textAlign: TextAlign.center,
                ),
                const SizedBox(height: 8),

                // ✅ Bonnes réponses
                Text(
                  'Bonnes réponses : $correctCount / $total',
                  textAlign: TextAlign.center,
                  style: const TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.w600,
                  ),
                ),
                const SizedBox(height: 6),

                // ✅ Pourcentage (basé sur correctCount)
                Text(
                  'Pourcentage : $percent%',
                  textAlign: TextAlign.center,
                  style: const TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.w500,
                  ),
                ),
                const SizedBox(height: 6),

                Text(
                  'Meilleur score : ${viewModel.bestScore}',
                  textAlign: TextAlign.center,
                ),
                const SizedBox(height: 18),

                // ✅ Bouton Révision si erreurs
                if (wrong.isNotEmpty)
                  ElevatedButton.icon(
                    style: ElevatedButton.styleFrom(
                      backgroundColor: isDark
                          ? const Color.fromARGB(255, 62, 28, 104)
                          : Colors.purple.shade100,
                      foregroundColor: Colors.black,
                      padding: const EdgeInsets.symmetric(vertical: 14),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(14),
                      ),
                    ),
                    onPressed: () {
                      Navigator.of(context).push(
                        MaterialPageRoute(builder: (_) => const ReviewScreen()),
                      );
                    },
                    icon: Icon(
                      Icons.refresh,
                      color: isDark ? Colors.white : null,
                    ),
                    label: Text(
                      'Réviser mes erreurs',
                      style: TextStyle(
                        fontWeight: FontWeight.bold,
                        color: isDark ? Colors.white : null,
                      ),
                    ),
                  ),

                if (wrong.isNotEmpty) const SizedBox(height: 14),

                const Text(
                  'Questions mal répondues :',
                  style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                ),
                const SizedBox(height: 8),

                Expanded(
                  child: wrong.isEmpty
                      ? const Center(child: Text('Parfait ! Aucune erreur 👏'))
                      : ListView.builder(
                          itemCount: wrong.length,
                          itemBuilder: (context, index) {
                            final a = wrong[index];
                            final user = _userAnswerText(a);
                            final correct = _correctAnswerText(a.question);

                            return Card(
                              color: isDark
                                  ? const Color.fromARGB(255, 62, 28, 104)
                                  : Colors.purple.shade100,
                              child: Padding(
                                padding: const EdgeInsets.symmetric(
                                  vertical: 8,
                                ),
                                child: ListTile(
                                  title: Text(a.question.question),
                                  subtitle: Column(
                                    crossAxisAlignment:
                                        CrossAxisAlignment.start,
                                    children: [
                                      const SizedBox(height: 6),
                                      Text('Votre réponse : $user'),
                                      Text('Bonne réponse : $correct'),
                                      if (a.question.explanation.isNotEmpty)
                                        Text(
                                          'Explication : ${a.question.explanation}',
                                        ),

                                      const SizedBox(height: 8),

                                      // ✅ Détails du système de score
                                      Text(
                                        'Détails points : ${_formatPointsDelta(a.pointsDelta)}',
                                        style: const TextStyle(
                                          fontWeight: FontWeight.bold,
                                        ),
                                      ),
                                      Text('Base : ${a.basePoints}'),
                                      Text('Bonus rapidité : ${a.speedBonus}'),
                                      Text('Bonus streak : ${a.streakBonus}'),
                                      Text('Pénalité : ${a.penalty}'),
                                    ],
                                  ),
                                ),
                              ),
                            );
                          },
                        ),
                ),

                const SizedBox(height: 16),

                ElevatedButton(
                  style: ElevatedButton.styleFrom(
                    backgroundColor: isDark
                        ? const Color.fromARGB(255, 62, 28, 104)
                        : Colors.purple.shade100,
                    foregroundColor: Colors.black,
                    padding: const EdgeInsets.symmetric(vertical: 14),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(14),
                    ),
                  ),
                  onPressed: () {
                    viewModel.resetQuiz();
                    Navigator.of(context).popUntil((route) => route.isFirst);
                  },
                  child: Text(
                    'Retour à l\'accueil',
                    style: TextStyle(
                      fontWeight: FontWeight.bold,
                      color: isDark ? Colors.white : null,
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
