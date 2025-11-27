# quiz_app

A new Flutter project.

## Architecture recommandée
On garde l’idée suivante :

- **Model** → tes classes de données (Question, Category, etc.)

- **ViewModel** → la logique du quiz (ton QuizProvider)

- **View** → les écrans (HomeScreen, QuizScreen, ResultScreen, …) + widgets UI (AnswerOption, etc.)

````text
lib/
  main.dart

  core/
    theme/
      app_theme.dart        // (optionnel) couleurs, styles texte
    utils/
      validators.dart       // (optionnel) fonctions utilitaires
    features/
        quiz/
            models/                   // = Models (le "M" de MVVM)
                question.dart
                category.dart

            viewmodels/               // = ViewModels (le "VM")
                quiz_provider.dart

            views/                    // = Views (le "V")
                screens/
                home_screen.dart
                quiz_screen.dart
                result_screen.dart
                review_screen.dart
                widgets/
                answer_option.dart
                timer_badge.dart      // (optionnel) petit widget pour afficher le temps


````

Architecture du projet

- **Models** : représentent les données de l’application (Question, Category).

- **ViewModel (QuizProvider)** : contient la logique du quiz (gestion des questions, score, timer, réponses).

- **Views (Screens + Widgets)** : affichent l’interface utilisateur et écoutent les changements d’état via Provider.

Cette séparation permet :

- de garder un code plus lisible,

- de faciliter les modifications (logique vs interface),

- et de respecter les bonnes pratiques vues en cours (gestion d’état avec Provider).

## 2- Architecture appliquée


###  Couches

Pour le Quiz :

- **View (UI)**

    - HomeScreen (choix catégorie + bouton “Commencer”)

    - QuizScreen (question + 4 réponses + timer)

    - ResultScreen (score + pourcentage + boutons)

    - ReviewScreen (mauvaises réponses)

- **ViewModel**

    - QuizViewModel = ton QuizProvider (ChangeNotifier)

        - connaît la liste de questions du quiz en cours

        - gère l’index de la question

        - calcule le score

        - gère le Timer.periodic

    - sauvegarde/charge le meilleur score via shared_preferences

- **Repository / Model**

    - Question & Category (modèles)

    - QuestionRepository

        - fournit la banque de questions (20+)

        - plus tard, pourrait les charger depuis JSON, API, etc.

### Qui parle à qui ? (version “restaurant” adaptée au quiz)

1. **HomeScreen (View)**

    - L’utilisateur choisit une catégorie et appuie sur “Commencer le quiz”.

2. **HomeScreen** → QuizViewModel (ViewModel)

    - quizViewModel.startQuiz(selectedCategory)

    - Ici, la View ne fait pas de logique, elle délègue.

3. **QuizViewModel** → QuestionRepository (Repository)

    - QuestionRepository.getQuestionsByCategory(selectedCategory.id)

    - Le ViewModel ne “connaît” pas la source, il demande juste des questions.

4. **QuestionRepository** retourne la liste de questions (List<Question>).

5. **QuizViewModel** :

    - stocke ces questions,

    - met currentIndex = 0,

    - démarre le Timer.periodic,

    - fait notifyListeners().

6. **QuizScreen (View)** écoute QuizViewModel avec Consumer / context.watch() :

    - affiche la question actuelle, le score, le timer, les 4 réponses.

7. **Quand l’utilisateur clique sur une réponse :**

    - View → QuizViewModel.answerQuestion(index).

    - QuizViewModel met à jour le score, avance la question, redémarre le timer, notifyListeners().

    - La View se reconstruit avec les nouvelles données.

8. **À la fin :**

    - QuizViewModel._finishQuiz() calcule le score, met à jour le meilleur score (shared_preferences).

    - ResultScreen affiche tout ça.

 ### Important :

- La View ne fait que afficher et envoyer des commandes.

- Le ViewModel ne fait que de la logique, il ne fait pas de Scaffold, ni de Text, ni de GestureDetector.

- Le Repository ne fait que retourner des données (liste de Question).