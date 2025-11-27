import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../viewmodels/quiz_view_model.dart';
import 'quiz_screen.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final viewModel = context.watch<QuizViewModel>();

    return Scaffold(
      appBar: AppBar(
        title: const Text('Quiz App'),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            const Text(
              'Choisissez une catégorie :',
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 16),
            DropdownButton(
              value: viewModel.selectedCategory,
              isExpanded: true,
              hint: const Text('Sélectionner une catégorie'),
              items: viewModel.categories.map((c) {
                return DropdownMenuItem(
                  value: c,
                  child: Text(c.name),
                );
              }).toList(),
              onChanged: (value) {
                viewModel.selectCategory(value);
              },
            ),
            const SizedBox(height: 24),
            ElevatedButton(
              onPressed: viewModel.selectedCategory == null
                  ? null
                  : () {
                      viewModel.startQuiz();
                      Navigator.of(context).push(
                        MaterialPageRoute(
                          builder: (_) => const QuizScreen(),
                        ),
                      );
                    },
              child: const Text('Commencer le quiz'),
            ),
            const SizedBox(height: 24),
            Text('Meilleur score : ${viewModel.bestScore}'),
          ],
        ),
      ),
    );
  }
}
