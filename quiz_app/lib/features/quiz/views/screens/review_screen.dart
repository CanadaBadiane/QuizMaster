import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../models/answered_question.dart';
import '../../viewmodels/quiz_view_model.dart';
import '../../models/question.dart';

class ReviewScreen extends StatelessWidget {
  const ReviewScreen({super.key});
  String _userAnswerText(AnsweredQuestion a) {
    final q = a.question;

    switch (q.type) {
      case QuestionType.short:
        return (a.userText ?? '').trim().isEmpty ? '—' : a.userText!.trim();

      case QuestionType.trueFalse:
        if (a.selectedBool != null) return a.selectedBool! ? 'Vrai' : 'Faux';
        if (a.selectedIndex != null)
          return a.selectedIndex == 0 ? 'Vrai' : 'Faux';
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
        return (q.correctText ?? '—').trim().isNotEmpty
            ? q.correctText!.trim()
            : '—';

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

  // ---------------------------------------
  @override
  Widget build(BuildContext context) {
    final viewModel = context.watch<QuizViewModel>();
    final wrong = viewModel.wrongAnswers;

    final isDark = Theme.of(context).brightness == Brightness.dark;

    return Scaffold(
      appBar: AppBar(
        title: const Text('Révision des réponses'),
        backgroundColor: isDark
            ? const Color.fromARGB(255, 64, 18, 116)
            : Colors.purple.shade400,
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
            child: wrong.isEmpty
                ? const Center(child: Text('Aucune erreur à réviser 👏'))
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
                          padding: const EdgeInsets.all(16),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              /// QUESTION
                              Text(
                                '${index + 1}. ${a.question.question}',
                                style: const TextStyle(
                                  fontWeight: FontWeight.bold,
                                  fontSize: 16,
                                ),
                              ),

                              const SizedBox(height: 10),
                              Text('Votre réponse : $user'),
                              Text('Bonne réponse : $correct'),
                              if (a.question.explanation.isNotEmpty) ...[
                                const SizedBox(height: 6),
                                Text('Explication : ${a.question.explanation}'),
                              ],

                              /// IMAGE (pour imageMcq)
                              if (a.question.imageUrl != null) ...[
                                const SizedBox(height: 10),
                                ClipRRect(
                                  borderRadius: BorderRadius.circular(12),
                                  child: Image.network(
                                    a.question.imageUrl!,
                                    height: 160,
                                    fit: BoxFit.contain,
                                    errorBuilder: (_, __, ___) =>
                                        const Text('Image indisponible'),
                                  ),
                                ),
                              ],
                            ],
                          ),
                        ),
                      );
                    },
                  ),
          ),
        ),
      ),
    );
  }
}
