import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/material.dart';

import 'package:provider/provider.dart';
import 'core/theme/theme_provider.dart';
import 'core/providers/snow_provider.dart';
import 'core/widgets/snow_effect.dart';

import 'firebase_options.dart';
import 'features/quiz/data/question_repository.dart';
import 'features/quiz/viewmodels/quiz_view_model.dart';
import 'features/quiz/views/screens/home_screen.dart';
// import 'dev/seed_firestore.dart'; // <-- on le commente pour le moment

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();

  await Firebase.initializeApp(options: DefaultFirebaseOptions.currentPlatform);

  // ⬇ crée le repository + viewmodel APRÈS l'init Firebase
  final repository = QuestionRepository();
  final quizViewModel = QuizViewModel(repository);

  //  TEMPORAIREMENT DÉSACTIVÉ
  // try {
  //   await seedAll();
  //   debugPrint('✅ Firestore seed terminé');
  // } catch (e, st) {
  //   debugPrint('❌ Erreur seedAll: $e');
  //   debugPrint(st.toString());
  // }

  await quizViewModel.init();

  runApp(
    MultiProvider(
      providers: [
        ChangeNotifierProvider<QuizViewModel>.value(value: quizViewModel),
        ChangeNotifierProvider<ThemeProvider>(create: (_) => ThemeProvider()),
        ChangeNotifierProvider<SnowProvider>(create: (_) => SnowProvider()),
      ],
      child: const QuizApp(),
    ),
  );
}

class QuizApp extends StatelessWidget {
  const QuizApp({super.key});

  @override
  Widget build(BuildContext context) {
    final themeProvider = Provider.of<ThemeProvider>(context);
    return MaterialApp(
      title: 'Quiz Master',
      debugShowCheckedModeBanner: false,
      theme: ThemeData.light(),
      darkTheme: ThemeData.dark(),
      themeMode: themeProvider.themeMode, // Utilise le mode choisi ou système
      home: const HomeScreen(),
      builder: (context, child) {
        return SnowOverlayWrapper(child: child!);
      },
    );
  }
}

// Wrapper pour ajouter l'effet de neige sur toute l'application
class SnowOverlayWrapper extends StatelessWidget {
  final Widget child;

  const SnowOverlayWrapper({super.key, required this.child});

  @override
  Widget build(BuildContext context) {
    return Consumer<SnowProvider>(
      builder: (context, snowProvider, _) {
        return Stack(
          children: [
            child,
            if (snowProvider.showSnow)
              Positioned.fill(
                child: IgnorePointer(
                  child: Material(
                    type: MaterialType.transparency,
                    child: SnowEffect(),
                  ),
                ),
              ),
          ],
        );
      },
    );
  }
}
