import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../viewmodels/quiz_view_model.dart';
import 'home_screen.dart';
import 'review_screen.dart';

class ResultScreen extends StatelessWidget {
  const ResultScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final viewModel = context.watch<QuizViewModel>();

    final total = viewModel.questions.length;
    final score = viewModel.score;
    final percentage = total == 0 ? 0 : ((score / total) * 100).round();

    return Scaffold(
      appBar: AppBar(
        title: const Text('Résultats'),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text(
              'Score : $score / $total',
              style: const TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 12),
            Text('Pourcentage : $percentage%'),
            const SizedBox(height: 12),
            Text('Meilleur score : ${viewModel.bestScore}'),
            const SizedBox(height: 24),
            ElevatedButton(
              onPressed: viewModel.wrongAnswers.isEmpty
                  ? null
                  : () {
                      Navigator.of(context).push(
                        MaterialPageRoute(
                          builder: (_) => const ReviewScreen(),
                        ),
                      );
                    },
              child: const Text('Revoir les mauvaises réponses'),
            ),
            const SizedBox(height: 16),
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
}
