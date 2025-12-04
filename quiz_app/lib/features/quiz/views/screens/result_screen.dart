import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../viewmodels/quiz_view_model.dart';

class ResultScreen extends StatelessWidget {
  const ResultScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final viewModel = context.watch<QuizViewModel>();

    final total = viewModel.questions.length;
    final score = viewModel.score;
    final wrong = viewModel.wrongAnswers;

    return Scaffold(
      appBar: AppBar(
        title: const Text('Résultat'),
        backgroundColor: Theme.of(context).brightness == Brightness.dark
            ? const Color.fromARGB(255, 64, 18, 116)
            : Colors.purple.shade400,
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
              Text(
                'Score : $score / $total',
                style: const TextStyle(
                  fontSize: 24,
                  fontWeight: FontWeight.bold,
                ),
                textAlign: TextAlign.center,
              ),
              const SizedBox(height: 8),
              Text(
                'Meilleur score : ${viewModel.bestScore}',
                textAlign: TextAlign.center,
              ),
              const SizedBox(height: 24),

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
                          return Card(
                            color:
                                Theme.of(context).brightness == Brightness.dark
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
