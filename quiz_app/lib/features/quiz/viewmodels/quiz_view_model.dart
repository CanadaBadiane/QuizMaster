import 'dart:async';
import 'dart:math';

import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../data/question_repository.dart';
import '../models/category.dart';
import '../models/question.dart';
import '../models/answered_question.dart';

/// Modes de jeu :
enum GameMode {
  normal,        // 20 questions de la catégorie choisie
  rapide,        // 10 questions aléatoires (toutes catégories)
  marathon,      // 50 questions aléatoires (toutes catégories, 5s/question)
  survie,        // jusqu’à la première erreur (catégorie choisie)
  defiQuotidien, // 20 questions / jour, catégorie choisie, 1 seule fois / 24h
}

class QuizViewModel extends ChangeNotifier {
  final QuestionRepository _repository;

  QuizViewModel(this._repository);

  // =========================
  // Mode de jeu
  // =========================
  GameMode _mode = GameMode.normal;
  GameMode get mode => _mode;

  void setMode(GameMode mode) {
    _mode = mode;
    notifyListeners();
  }

  bool get isSurvivalMode => _mode == GameMode.survie;

  // =========================
  // Données de base
  // =========================
  List<Category> _categories = [];
  List<Category> get categories => _categories;

  Category? _selectedCategory;
  Category? get selectedCategory => _selectedCategory;

  List<Question> _questions = [];
  List<Question> get questions => _questions;

  int _currentIndex = 0;
  int get currentIndex => _currentIndex;

  Question? get currentQuestion =>
      _questions.isNotEmpty ? _questions[_currentIndex] : null;

  int _score = 0;
  int get score => _score;

  int _bestScore = 0;
  int get bestScore => _bestScore;

  // Timer
  int _remainingSeconds = 15;
  int get remainingSeconds => _remainingSeconds;
  Timer? _timer;

  // Réponses
  final List<AnsweredQuestion> _answered = [];
  List<AnsweredQuestion> get answered => _answered;

  List<AnsweredQuestion> get wrongAnswers =>
      _answered.where((a) => !a.isCorrect).toList();

  bool get hasQuizStarted => _questions.isNotEmpty;

  bool get isLastQuestion =>
      _questions.isNotEmpty && _currentIndex == _questions.length - 1;

  bool _isFinished = false;
  bool get isFinished => _isFinished;

  // Défi quotidien
  String? _lastDailyDate; // "yyyy-MM-dd"

  /// true si le défi quotidien a déjà été joué aujourd’hui
  bool get hasPlayedDailyToday {
    final today = _todayKey();
    return _lastDailyDate == today;
  }

  /// Utilisé par l’UI pour activer / désactiver le bouton en mode quotidien
  bool get canStartDailyToday => !hasPlayedDailyToday;

  String _todayKey() {
    final now = DateTime.now();
    return '${now.year}-${now.month.toString().padLeft(2, '0')}-${now.day.toString().padLeft(2, '0')}';
  }

  // =========================
  // Initialisation
  // =========================
  Future<void> init() async {
    _categories = _repository.getCategories();

    final prefs = await SharedPreferences.getInstance();
    _bestScore = prefs.getInt('best_score') ?? 0;
    _lastDailyDate = prefs.getString('last_daily_date');

    notifyListeners();
  }

  // =========================
  // Sélection catégorie
  // =========================
  void selectCategory(Category? category) {
    _selectedCategory = category;
    notifyListeners();
  }

  // Temps par question selon le mode

  int get _timePerQuestion {
  switch (_mode) {
    case GameMode.marathon:
      return 5; // 5 sec

    case GameMode.rapide:
      return 15;

    case GameMode.normal:
    case GameMode.survie:
    case GameMode.defiQuotidien:
      return 15;
  }
}

  // =========================
  // Démarrage du quiz
  // =========================
  void startQuiz() {
    _score = 0;
    _currentIndex = 0;
    _answered.clear();
    _isFinished = false;

    switch (_mode) {
      case GameMode.normal:
        if (_selectedCategory == null) return;
        final all = _repository
            .getQuestionsByCategory(_selectedCategory!.id)
            .toList();
        all.shuffle(Random());
        _questions = all.take(20).toList();
        break;

      case GameMode.rapide:
        _questions = _repository.getRandomQuestions(10);
        break;

      case GameMode.marathon:
        _questions = _repository.getRandomQuestions(50);
        break;

      case GameMode.survie:
        if (_selectedCategory == null) return;
        _questions = _repository
            .getQuestionsByCategory(_selectedCategory!.id)
            .toList();
        _questions.shuffle(Random());
        break;

      case GameMode.defiQuotidien:
        if (_selectedCategory == null) return;
        final all = _repository
            .getQuestionsByCategory(_selectedCategory!.id)
            .toList();
        final now = DateTime.now();
        final seed = int.parse(
            '${now.year}${now.month.toString().padLeft(2, '0')}${now.day.toString().padLeft(2, '0')}');
        final rand = Random(seed);
        all.shuffle(rand);
        _questions = all.take(20).toList();
        break;
    }

    if (_questions.isEmpty) return;

    _startTimer();
    notifyListeners();
  }

  // =========================
  // Timer
  // =========================
  void _startTimer() {
    _remainingSeconds = _timePerQuestion;
    _timer?.cancel();

    _timer = Timer.periodic(const Duration(seconds: 1), (timer) {
      _remainingSeconds--;

      if (_remainingSeconds <= 0) {
        timer.cancel();
        // temps écoulé → pas de réponse
        final isCorrect = _registerAnswer();
        _handleAfterAnswer(isCorrect);
      }

      notifyListeners();
    });
  }

  // =========================
  // Vérification de réponse
  // =========================
  bool isUserAnswerCorrect({
    required Question question,
    int? selectedIndex, // QCM / imageMcq
    bool? selectedBool, // Vrai/Faux
    String? userText, // réponse courte
  }) {
    switch (question.type) {
      case QuestionType.mcq:
      case QuestionType.imageMcq:
        if (question.correctIndex == null || selectedIndex == null) {
          return false;
        }
        return selectedIndex == question.correctIndex;

      case QuestionType.trueFalse:
        if (question.correctBool == null && question.correctIndex != null) {
          // ancien système avec index 0/1
          if (selectedIndex == null) return false;
          final bool value = selectedIndex == 1;
          return value == question.correctBool;
        }
        if (question.correctBool == null || selectedBool == null) return false;
        return selectedBool == question.correctBool;

      case QuestionType.short:
        if (question.correctText == null || userText == null) return false;
        return userText.trim().toLowerCase() ==
            question.correctText!.trim().toLowerCase();
    }
  }

  /// Enregistre une réponse (ou aucune si tout est null) et renvoie si elle est correcte
  bool _registerAnswer({
    int? selectedIndex,
    bool? selectedBool,
    String? userText,
  }) {
    final question = currentQuestion;
    if (question == null) return false;

    final isCorrect = isUserAnswerCorrect(
      question: question,
      selectedIndex: selectedIndex,
      selectedBool: selectedBool,
      userText: userText,
    );

    if (isCorrect) {
      _score++;
    }

    _answered.add(
      AnsweredQuestion(
        question: question,
        selectedIndex: selectedIndex,
        selectedBool: selectedBool,
        userText: userText,
        isCorrect: isCorrect,
      ),
    );

    return isCorrect;
  }

  void _handleAfterAnswer(bool isCorrect) {
    // Mode SURVIE → fin immédiate à la première erreur
    if (!isCorrect && _mode == GameMode.survie) {
      _finishQuiz();
    } else {
      _goToNextOrFinish();
    }
  }

  // =========================
  // Actions de l’UI
  // =========================
  void answerCurrentQuestion(int selectedIndex) {
    _timer?.cancel();
    final question = currentQuestion;
    if (question == null) return;

    bool? selectedBool;
    if (question.type == QuestionType.trueFalse) {
      // On suppose index 0 = Vrai, index 1 = Faux
      selectedBool = (selectedIndex == 0);
    }

    final isCorrect = _registerAnswer(
      selectedIndex: selectedIndex,
      selectedBool: selectedBool,
    );

    _handleAfterAnswer(isCorrect);
  }

  void answerShortQuestion(String userText) {
    _timer?.cancel();
    final isCorrect = _registerAnswer(userText: userText.trim());
    _handleAfterAnswer(isCorrect);
  }

  Future<void> _goToNextOrFinish() async {
    if (isLastQuestion) {
      await _finishQuiz();
    } else {
      _currentIndex++;
      _startTimer();
      notifyListeners();
    }
  }

  Future<void> _finishQuiz() async {
    _timer?.cancel();
    _isFinished = true;

    final prefs = await SharedPreferences.getInstance();

    // meilleur score global
    if (_score > _bestScore) {
      _bestScore = _score;
      await prefs.setInt('best_score', _bestScore);
    }

    // marquer la date du défi quotidien
    if (_mode == GameMode.defiQuotidien) {
      final today = _todayKey();
      _lastDailyDate = today;
      await prefs.setString('last_daily_date', today);
    }

    notifyListeners();
  }

  void resetQuiz() {
    _timer?.cancel();
    _questions = [];
    _currentIndex = 0;
    _score = 0;
    _remainingSeconds = 15;
    _answered.clear();
    _isFinished = false;
    notifyListeners();
  }

  @override
  void dispose() {
    _timer?.cancel();
    super.dispose();
  }
}
