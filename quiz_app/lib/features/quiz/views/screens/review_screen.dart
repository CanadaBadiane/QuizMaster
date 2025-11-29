import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../viewmodels/quiz_view_model.dart';
import '../../models/question.dart';

class ReviewScreen extends StatelessWidget {
  const ReviewScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final viewModel = context.watch<QuizViewModel>();

    return Scaffold(
      appBar: AppBar(
        title: const Text('Révision des réponses'),
      ),
      body: ListView.builder(
        padding: const EdgeInsets.all(16),
        itemCount: viewModel.wrongAnswers.length,
        itemBuilder: (context, index) {
          final answered = viewModel.wrongAnswers[index];
          final Question question = answered.question;

          return Card(
            margin: const EdgeInsets.symmetric(vertical: 10),
            child: Padding(
              padding: const EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  /// QUESTION
                  Text(
                    question.question, // 🔁 plus de question.text
                    style: const TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.bold,
                    ),
                  ),

                  const SizedBox(height: 10),

                  /// IMAGE (pour imageMcq)
                  if (question.imageUrl != null) ...[
                    ClipRRect(
                      borderRadius: BorderRadius.circular(8),
                      child: Image.network(question.imageUrl!),
                    ),
                    const SizedBox(height: 10),
                  ],

                  /// TYPE DE QUESTION
                  Text(
                    'Type : ${question.type.name}',
                    style: const TextStyle(color: Colors.grey),
                  ),

                  const SizedBox(height: 10),

                  /// MAUVAISE RÉPONSE (texte générique)
                  const Text(
                    'Votre réponse était incorrecte.',
                    style: TextStyle(
                      color: Colors.red,
                      fontWeight: FontWeight.bold,
                    ),
                  ),

                  const SizedBox(height: 6),

                  /// BONNE RÉPONSE SELON LE TYPE
                  Text(
                    'Bonne réponse : ${_correctAnswerText(question)}',
                    style: const TextStyle(
                      color: Colors.green,
                      fontWeight: FontWeight.bold,
                    ),
                  ),

                  const SizedBox(height: 10),

                  /// EXPLICATION
                  Text(
                    question.explanation,
                    style: const TextStyle(fontSize: 14),
                  ),
                ],
              ),
            ),
          );
        },
      ),
    );
  }
}

/// Retourne la bonne réponse sous forme de texte selon le type
String _correctAnswerText(Question question) {
  switch (question.type) {
    case QuestionType.mcq:
    case QuestionType.imageMcq:
      return question.correctIndex != null
          ? question.options[question.correctIndex!]
          : '-';

    case QuestionType.trueFalse:
      return question.correctBool == true ? 'Vrai' : 'Faux';

    case QuestionType.short:
      return question.correctText ?? '-';
  }
}
