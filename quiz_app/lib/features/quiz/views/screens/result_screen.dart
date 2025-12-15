import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import 'package:quiz_app/core/widgets/snow_button.dart';
import '../../viewmodels/quiz_view_model.dart';

class ResultScreen extends StatelessWidget {
  const ResultScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final viewModel = context.watch<QuizViewModel>();

    final totalAnswered = viewModel.answered.length;
    final wrongCount = viewModel.wrongAnswers.length;
    final correctCount = totalAnswered - wrongCount;

    final precision = totalAnswered == 0
        ? 0
        : ((correctCount / totalAnswered) * 100).round();

    return Scaffold(
      appBar: AppBar(
        title: const Text('Résultat'),
        backgroundColor: Theme.of(context).brightness == Brightness.dark
            ? const Color.fromARGB(255, 64, 18, 116)
            : Colors.purple.shade400,
        actions: const [
          SnowButton(),
        ],
      ),
      body: Container(
        decoration: BoxDecoration(
          gradient: LinearGradient(
            colors: Theme.of(context).brightness == Brightness.dark
                ? [
                    const Color.fromARGB(255, 91, 32, 159),
                    const Color.fromARGB(255, 44, 2, 108),
                  ]
                : [Colors.purple.shade200, Colors.purple],
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
          ),
        ),
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              // ===== SCORE =====
              Text(
                'Score : ${viewModel.score} points',
                style: const TextStyle(
                  fontSize: 26,
                  fontWeight: FontWeight.bold,
                ),
                textAlign: TextAlign.center,
              ),
              const SizedBox(height: 8),

              Text(
                'Meilleur score : ${viewModel.bestScore}',
                textAlign: TextAlign.center,
              ),

              const SizedBox(height: 8),

              Text(
                'Max streak : ${viewModel.maxStreak}',
                textAlign: TextAlign.center,
              ),

              const SizedBox(height: 8),

              Text(
                'Précision : $precision %',
                textAlign: TextAlign.center,
              ),

              const SizedBox(height: 24),

              // ===== ERREURS =====
              const Text(
                'Questions mal répondues :',
                style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
              ),
              const SizedBox(height: 8),

              Expanded(
                child: viewModel.wrongAnswers.isEmpty
                    ? const Center(
                        child: Text(
                          'Parfait ! Aucune erreur 👏',
                          style: TextStyle(fontSize: 16),
                        ),
                      )
                    : ListView.builder(
                        itemCount: viewModel.wrongAnswers.length,
                        itemBuilder: (context, index) {
                          final a = viewModel.wrongAnswers[index];
                          return Card(
                            color: Theme.of(context).brightness ==
                                    Brightness.dark
                                ? const Color.fromARGB(255, 62, 28, 104)
                                : Colors.purple.shade100,
                            child: ListTile(
                              title: Text(a.question.question),
                              subtitle: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  if (a.userText != null &&
                                      a.userText!.isNotEmpty)
                                    Text('Votre réponse : ${a.userText}'),

                                  if (a.question.correctText != null)
                                    Text(
                                      'Bonne réponse : ${a.question.correctText}',
                                    ),

                                  if (a.question.explanation.isNotEmpty)
                                    Text(
                                      'Explication : ${a.question.explanation}',
                                    ),
                                ],
                              ),
                            ),
                          );
                        },
                      ),
              ),

              const SizedBox(height: 16),

              // ===== BOUTON ACCUEIL =====
              ElevatedButton(
                style: ElevatedButton.styleFrom(
                  backgroundColor:
                      Theme.of(context).brightness == Brightness.dark
                          ? const Color.fromARGB(255, 62, 28, 104)
                          : Colors.purple.shade100,
                ),
                onPressed: () {
                  viewModel.resetQuiz();
                  Navigator.of(context).popUntil((route) => route.isFirst);
                },
                child: const Text('Retour à l\'accueil'),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
