import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

//import '../../viewmodels/quiz_view_model.dart';
//import 'home_screen.dart';
//import 'review_screen.dart';
import 'package:quiz_app/features/quiz/viewmodels/quiz_view_model.dart';
import 'package:quiz_app/features/quiz/views/screens/home_screen.dart';
import 'package:quiz_app/features/quiz/views/screens/review_screen.dart';

class ResultScreen extends StatelessWidget {
  const ResultScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final viewModel = context.watch<QuizViewModel>();

    final total = viewModel.questions.length;
    final score = viewModel.score;

    // garde la sécurité si jamais total = 0
    final percentage = total == 0 ? 0 : ((score / total) * 100).round();
    final feedback = _feedbackForPercentage(percentage);

    return Scaffold(
      appBar: AppBar(
        title: const Text('Résultats'),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            // Score
            Text(
              'Score : $score / $total',
              style: const TextStyle(
                fontSize: 22,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 12),

            // Pourcentage
            Text('Pourcentage : $percentage%'),
            const SizedBox(height: 8),

            // Petit message en fonction du résultat
            Text(
              feedback,
              textAlign: TextAlign.center,
              style: const TextStyle(fontStyle: FontStyle.italic),
            ),

            const SizedBox(height: 12),

            // Meilleur score
            Text('Meilleur score : ${viewModel.bestScore}'),
            const SizedBox(height: 24),

            // Bouton revoir les mauvaises réponses
            ElevatedButton(
              onPressed: viewModel.wrongAnswers.isEmpty
                  ? null
                  : () {
                      Navigator.of(context).push(
                        MaterialPageRoute(
                          builder: (_) => ReviewScreen(),
                        ),
                      );
                    },
              child: const Text('Revoir les mauvaises réponses'),
            ),
            const SizedBox(height: 16),

            // Bouton rejouer
            ElevatedButton(
              onPressed: () {
                viewModel.resetQuiz();
                Navigator.of(context).pushAndRemoveUntil(
                  MaterialPageRoute(
                    builder: (_) => const HomeScreen(),
                  ),
                  (route) => false,
                );
              },
              child: const Text('Rejouer'),
            ),
          ],
        ),
      ),
    );
  }

  /// Petit message selon le pourcentage
  String _feedbackForPercentage(int percentage) {
    if (percentage >= 90) {
      return 'Excellent ! 🎉';
    } else if (percentage >= 70) {
      return 'Très bien, continue comme ça 💪';
    } else if (percentage >= 50) {
      return 'Pas mal, encore un peu de révision 😉';
    } else {
      return 'Courage, tu peux faire mieux au prochain essai 💡';
    }
  }
}
