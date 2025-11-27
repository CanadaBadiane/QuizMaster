import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../viewmodels/quiz_view_model.dart';
import '../widgets/answer_option.dart';
import '../widgets/timer_badge.dart';
import 'result_screen.dart';

class QuizScreen extends StatelessWidget {
  const QuizScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Question'),
      ),
      body: Consumer<QuizViewModel>(
        builder: (context, viewModel, _) {
          final question = viewModel.currentQuestion;

          if (question == null) {
            return const Center(
              child: Text('Aucune question pour cette catégorie.'),
            );
          }

          final total = viewModel.questions.length;

          return Padding(
            padding: const EdgeInsets.all(16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                Text(
                  'Catégorie : ${viewModel.selectedCategory?.name ?? ''}',
                  style: const TextStyle(fontWeight: FontWeight.bold),
                ),
                const SizedBox(height: 8),
                Text(
                  'Question ${viewModel.currentIndex + 1} / $total',
                ),
                const SizedBox(height: 8),
                Align(
                  alignment: Alignment.centerLeft,
                  child: TimerBadge(seconds: viewModel.remainingSeconds),
                ),
                const SizedBox(height: 24),
                Container(
                  padding: const EdgeInsets.all(16),
                  child: Text(
                    question.text,
                    style: const TextStyle(fontSize: 18),
                  ),
                ),
                const SizedBox(height: 24),
                ...List.generate(question.options.length, (index) {
                  final optionText = question.options[index];
                  return AnswerOption(
                    text: optionText,
                    onTap: () {
                      final isLast = viewModel.isLastQuestion;
                      viewModel.answerCurrentQuestion(index);

                      if (isLast) {
                        Navigator.of(context).pushReplacement(
                          MaterialPageRoute(
                            builder: (_) => const ResultScreen(),
                          ),
                        );
                      }
                    },
                  );
                }),
              ],
            ),
          );
        },
      ),
    );
  }
}
