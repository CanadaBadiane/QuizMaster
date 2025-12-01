import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../models/question.dart';
import '../../viewmodels/quiz_view_model.dart';
import 'result_screen.dart';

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
    final viewModel = context.watch<QuizViewModel>();

    // Si le quiz est terminé (fin normale ou survie) → écran de résultat
    if (viewModel.isFinished) {
      WidgetsBinding.instance.addPostFrameCallback((_) {
        if (mounted) {
          Navigator.of(context).pushReplacement(
            MaterialPageRoute(
              builder: (_) => const ResultScreen(),
            ),
          );
        }
      });
    }

    final question = viewModel.currentQuestion;

    if (question == null) {
      return const Scaffold(
        body: Center(child: CircularProgressIndicator()),
      );
    }

    return Scaffold(
      appBar: AppBar(
        title: const Text('Quiz'),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            // Timer
            Align(
              alignment: Alignment.centerRight,
              child: Chip(
                label: Text('Temps restant : ${viewModel.remainingSeconds}s'),
              ),
            ),
            const SizedBox(height: 16),

            // Question
            Text(
              'Question ${viewModel.currentIndex + 1} / ${viewModel.questions.length}',
              style: const TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 8),

            Text(
              question.question,
              style: const TextStyle(fontSize: 18),
            ),
            const SizedBox(height: 16),

            if (question.imageUrl != null)
              Padding(
                padding: const EdgeInsets.only(bottom: 16),
                child: Image.network(
                  question.imageUrl!,
                  height: 180,
                  fit: BoxFit.contain,
                ),
              ),

            // Réponses selon le type
            Expanded(
              child: _buildAnswerArea(context, viewModel, question),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildAnswerArea(
    BuildContext context,
    QuizViewModel viewModel,
    Question question,
  ) {
    switch (question.type) {
      case QuestionType.mcq:
      case QuestionType.imageMcq:
        return ListView.builder(
          itemCount: question.options.length,
          itemBuilder: (context, index) {
            final option = question.options[index];
            return Card(
              child: ListTile(
                title: Text(option),
                onTap: () {
                  viewModel.answerCurrentQuestion(index);
                  _shortAnswerController.clear();
                },
              ),
            );
          },
        );

      case QuestionType.trueFalse:
        final options = question.options.isNotEmpty
            ? question.options
            : ['Vrai', 'Faux'];
        return Column(
          children: List.generate(options.length, (index) {
            final option = options[index];
            return Card(
              child: ListTile(
                title: Text(option),
                onTap: () {
                  viewModel.answerCurrentQuestion(index);
                  _shortAnswerController.clear();
                },
              ),
            );
          }),
        );

      case QuestionType.short:
        return Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            TextField(
              controller: _shortAnswerController,
              decoration: const InputDecoration(
                labelText: 'Votre réponse',
                border: OutlineInputBorder(),
              ),
            ),
            const SizedBox(height: 16),
            ElevatedButton(
              onPressed: () {
                if (_shortAnswerController.text.trim().isEmpty) return;
                viewModel.answerShortQuestion(_shortAnswerController.text);
                _shortAnswerController.clear();
              },
              child: const Text('Valider'),
            ),
          ],
        );
    }
  }
}
