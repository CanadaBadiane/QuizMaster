import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:quiz_app/features/quiz/models/question.dart';

import '../../viewmodels/quiz_view_model.dart';
import '../widgets/answer_option.dart';
import '../widgets/timer_badge.dart';
import 'result_screen.dart';
import 'package:flutter_svg/flutter_svg.dart';

class QuizScreen extends StatefulWidget {
  const QuizScreen({super.key});

  @override
  State<QuizScreen> createState() => _QuizScreenState();
}

class _QuizScreenState extends State<QuizScreen> {
  final TextEditingController _shortAnswerController = TextEditingController();

  @override
  void dispose() {
    _shortAnswerController.dispose();
    super.dispose();
  }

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

                // ÉNONCÉ + IMAGE SI imageMcq
                Container(
                  padding: const EdgeInsets.all(16),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        question.question,
                        style: const TextStyle(fontSize: 18),
                      ),
                      if (question.imageUrl != null) ...[
                        question.imageUrl!.endsWith('.svg')
                            ? SvgPicture.network(
                                question.imageUrl!,
                                height: 150,
                                fit: BoxFit.contain,
                              )
                            : Image.network(
                                question.imageUrl!,
                                height: 150,
                                fit: BoxFit.contain,
                              ),
                        const SizedBox(height: 16),
                      ]
                    ],
                  ),
                ),

                const SizedBox(height: 24),

                // UI selon le type de question
                if (question.type == QuestionType.short) ...[
                  TextField(
                    controller: _shortAnswerController,
                    decoration: const InputDecoration(
                      labelText: 'Votre réponse',
                      border: OutlineInputBorder(),
                    ),
                  ),
                  const SizedBox(height: 8),
                  ElevatedButton(
                    onPressed: () {
                      final text = _shortAnswerController.text.trim();
                      if (text.isEmpty) return;

                      // ⚠️ Vérifier si c’est la dernière AVANT d’enregistrer
                      final bool isLast = viewModel.isLastQuestion;

                      viewModel.answerShortQuestion(text);
                      _shortAnswerController.clear();

                      if (isLast) {
                        Navigator.of(context).pushReplacement(
                          MaterialPageRoute(
                            builder: (_) => const ResultScreen(),
                          ),
                        );
                      }
                    },
                    child: const Text('Valider'),
                  ),
                ] else ...[
                  // QCM / vrai-faux / imageMcq -> boutons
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
              ],
            ),
          );
        },
      ),
    );
  }
}
