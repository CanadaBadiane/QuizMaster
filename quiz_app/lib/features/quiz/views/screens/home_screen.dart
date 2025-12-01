import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../models/category.dart';
import '../../viewmodels/quiz_view_model.dart';
import 'quiz_screen.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final viewModel = context.watch<QuizViewModel>();

    // true seulement pour le mode marathon
    final bool isMarathon = viewModel.mode == GameMode.marathon;

    // Peut-on démarrer ? (marathon = pas besoin de catégorie)
    final bool canStart =
        isMarathon ? true : (viewModel.selectedCategory != null);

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

            // =========================
            // Dropdown catégories
            // =========================
            DropdownButton<Category>(
              value: isMarathon ? null : viewModel.selectedCategory,
              isExpanded: true,
              hint: Text(
                isMarathon
                    ? 'Toutes catégories (mode marathon)'
                    : 'Sélectionner une catégorie',
              ),
              items: viewModel.categories.map((c) {
                return DropdownMenuItem<Category>(
                  value: c,
                  child: Text(c.name),
                );
              }).toList(),
              onChanged: isMarathon
                  ? null // désactivé uniquement en marathon
                  : (Category? value) {
                      if (value != null) {
                        viewModel.selectCategory(value);
                      }
                    },
            ),

            const SizedBox(height: 24),

            const Text(
              'Mode de jeu :',
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 8),

            // =========================
            // Dropdown modes de jeu
            // =========================
            DropdownButton<GameMode>(
              value: viewModel.mode,
              isExpanded: true,
              items: const [
                DropdownMenuItem(
                  value: GameMode.normal,
                  child: Text('Mode normal (20 questions)'),
                ),
                DropdownMenuItem(
                  value: GameMode.rapide,
                  child: Text('Mode rapide (10 questions, 15 sec)'),
                ),
                DropdownMenuItem(
                  value: GameMode.marathon,
                  child: Text('Mode marathon (50 questions, 5 sec)'),
                ),
                DropdownMenuItem(
                  value: GameMode.survie,
                  child: Text('Mode survie (stop à la 1ère erreur)'),
                ),
                DropdownMenuItem(
                  value: GameMode.defiQuotidien,
                  child: Text('Défi quotidien (20 questions / jour)'),
                ),
              ],
              onChanged: (GameMode? mode) {
                if (mode != null) {
                  viewModel.setMode(mode);
                }
              },
            ),

            const SizedBox(height: 24),

            // =========================
            // Bouton démarrer
            // =========================
            ElevatedButton(
              onPressed: canStart
                  ? () {
                      viewModel.resetQuiz();
                      viewModel.startQuiz();

                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (_) => const QuizScreen(),
                        ),
                      );
                    }
                  : null,
              child: const Text('Commencer le quiz'),
            ),

            const SizedBox(height: 24),

            // =========================
            // Meilleur score
            // =========================
            Text('Meilleur score : ${viewModel.bestScore}'),
          ],
        ),
      ),
    );
  }
}
