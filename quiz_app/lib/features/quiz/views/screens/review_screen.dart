import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../viewmodels/quiz_view_model.dart';

class ReviewScreen extends StatelessWidget {
  const ReviewScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final viewModel = context.watch<QuizViewModel>();
    final wrongs = viewModel.wrongAnswers;

    return Scaffold(
      appBar: AppBar(
        title: const Text('Révision des erreurs'),
      ),
      body: ListView.builder(
        itemCount: wrongs.length,
        itemBuilder: (context, index) {
          final answered = wrongs[index];
          final question = answered.question;
          final userIndex = answered.selectedIndex;
          final correctIndex = question.correctIndex;

          return Card(
            margin: const EdgeInsets.all(8),
            child: Padding(
              padding: const EdgeInsets.all(12),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    question.text,
                    style: const TextStyle(fontWeight: FontWeight.bold),
                  ),
                  const SizedBox(height: 8),
                  Text(
                    'Votre réponse : ${userIndex == -1 ? 'Aucune' : question.options[userIndex]}',
                  ),
                  Text('Bonne réponse : ${question.options[correctIndex]}'),
                ],
              ),
            ),
          );
        },
      ),
    );
  }
}
