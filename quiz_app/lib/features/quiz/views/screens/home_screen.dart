import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import 'package:quiz_app/core/theme/theme_provider.dart';
import 'package:quiz_app/core/widgets/snow_button.dart';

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
    final bool canStart = isMarathon
        ? true
        : (viewModel.selectedCategory != null);

    final themeProvider = Provider.of<ThemeProvider>(context);
    return Scaffold(
      appBar: AppBar(
        leading: Padding(
          padding: const EdgeInsets.only(left: 12.0),
          child: Image.asset('assets/images/logo.png', height: 60, width: 60),
        ),
        title: const Text('Quizy Master'),
        backgroundColor: Theme.of(context).brightness == Brightness.dark
            ? const Color.fromARGB(255, 2, 41, 72)
            : const Color.fromARGB(255, 228, 180, 70),
        actions: [
          const SnowButton(),
          IconButton(
            icon: Icon(
              (themeProvider.themeMode == ThemeMode.dark ||
                      (themeProvider.themeMode == ThemeMode.system &&
                          Theme.of(context).brightness == Brightness.dark))
                  ? Icons.wb_sunny
                  : Icons.nightlight_round,
              color:
                  (themeProvider.themeMode == ThemeMode.dark ||
                      (themeProvider.themeMode == ThemeMode.system &&
                          Theme.of(context).brightness == Brightness.dark))
                  ? Colors.yellow
                  : Colors.black,
            ),
            tooltip:
                (themeProvider.themeMode == ThemeMode.dark ||
                    (themeProvider.themeMode == ThemeMode.system &&
                        Theme.of(context).brightness == Brightness.dark))
                ? 'Mode clair'
                : 'Mode sombre',
            onPressed: () {
              themeProvider.setThemeMode(
                (themeProvider.themeMode == ThemeMode.dark ||
                        (themeProvider.themeMode == ThemeMode.system &&
                            Theme.of(context).brightness == Brightness.dark))
                    ? ThemeMode.light
                    : ThemeMode.dark,
              );
            },
          ),
        ],
      ),
      // Dégradé d'arrière-plan
      body: Container(
        decoration: BoxDecoration(
          gradient: LinearGradient(
            colors: Theme.of(context).brightness == Brightness.dark
                ? [
                    const Color.fromARGB(255, 13, 96, 164),
                    const Color.fromARGB(255, 2, 41, 72),
                  ]
                : [
                    const Color.fromARGB(255, 230, 185, 96),
                    const Color.fromARGB(255, 130, 107, 14),
                  ],
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
          ),
        ),
        child: Padding(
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
                dropdownColor: Theme.of(context).brightness == Brightness.dark
                    ? const Color.fromARGB(255, 47, 78, 125)
                    : const Color.fromARGB(255, 206, 152, 14),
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
                dropdownColor: Theme.of(context).brightness == Brightness.dark
                    ? const Color.fromARGB(255, 47, 78, 125)
                    : const Color.fromARGB(255, 206, 152, 14),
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
                style: ElevatedButton.styleFrom(
                  backgroundColor:
                      Theme.of(context).brightness == Brightness.dark
                      ? Colors.blue.shade800
                      : const Color.fromARGB(255, 168, 128, 52),
                ),
                onPressed: canStart
                    ? () {
                        viewModel.resetQuiz();
                        viewModel.startQuiz();

                        Navigator.push(
                          context,
                          MaterialPageRoute(builder: (_) => const QuizScreen()),
                        );
                      }
                    : null,
                child: const Text(
                  'Commencer le quiz',
                  style: TextStyle(color: Colors.white),
                ),
              ),

              const SizedBox(height: 24),

              // =========================
              // Meilleur score
              // =========================
              Text('Meilleur score : ${viewModel.bestScore}'),
            ],
          ),
        ),
      ),
    );
  }
}
