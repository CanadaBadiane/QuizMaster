import 'dart:async';
import 'dart:math';

import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../data/question_repository.dart';
import '../models/category.dart';
import '../models/question.dart';
import '../models/answered_question.dart';

/// Modes de jeu
enum GameMode {
  normal,        // 20 questions (catégorie)
  rapide,        // 10 questions aléatoires
  marathon,      // 50 questions (5s/question)
  survie,        // arrêt à la première erreur
  defiQuotidien, // 20 questions / jour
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

  // =========================
  // SCORE
  // =========================
  int _score = 0;
  int get score => _score;

  int _bestScore = 0;
  int get bestScore => _bestScore;

  int _streak = 0;
  int get streak => _streak;

  // =========================
  // TIMER
  // =========================
  int _remainingSeconds = 15;
  int get remainingSeconds => _remainingSeconds;
  Timer? _timer;

  int get _timePerQuestion {
    switch (_mode) {
      case GameMode.marathon:
        return 5;
      case GameMode.rapide:
      case GameMode.normal:
      case GameMode.survie:
      case GameMode.defiQuotidien:
        return 15;
    }
  }

  // =========================
  // RÉPONSES
  // =========================
  final List<AnsweredQuestion> _answered = [];
  List<AnsweredQuestion> get answered => _answered;

  List<AnsweredQuestion> get wrongAnswers =>
      _answered.where((a) => !a.isCorrect).toList();

  bool get hasQuizStarted => _questions.isNotEmpty;

  bool get isLastQuestion =>
      _questions.isNotEmpty && _currentIndex == _questions.length - 1;

  bool _isFinished = false;
  bool get isFinished => _isFinished;

  // =========================
  // DÉFI QUOTIDIEN
  // =========================
  String? _lastDailyDate;

  bool get hasPlayedDailyToday => _lastDailyDate == _todayKey();
  bool get canStartDailyToday => !hasPlayedDailyToday;

  String _todayKey() {
    final now = DateTime.now();
    return '${now.year}-${now.month.toString().padLeft(2, '0')}-${now.day.toString().padLeft(2, '0')}';
  }

  // =========================
  // INITIALISATION
  // =========================
  Future<void> init() async {
    _categories = _repository.getCategories();

    final prefs = await SharedPreferences.getInstance();
    _bestScore = prefs.getInt('best_score') ?? 0;
    _lastDailyDate = prefs.getString('last_daily_date');

    notifyListeners();
  }

  void selectCategory(Category? category) {
    _selectedCategory = category;
    notifyListeners();
  }

  // =========================
  // DÉMARRAGE DU QUIZ
  // =========================
  void startQuiz() {
    _timer?.cancel();
    _score = 0;
    _streak = 0;
    _currentIndex = 0;
    _answered.clear();
    _isFinished = false;

    switch (_mode) {
      case GameMode.normal:
        if (_selectedCategory == null) return;
        final list = _repository
            .getQuestionsByCategory(_selectedCategory!.id)
            .toList();
        list.shuffle(Random());
        _questions = list.take(20).toList();
        break;

      case GameMode.rapide:
        _questions = _repository.getRandomQuestions(10);
        break;

      case GameMode.marathon:
        _questions = _repository.getRandomQuestions(50);
        break;

      case GameMode.survie:
        if (_selectedCategory == null) return;
        _questions =
            _repository.getQuestionsByCategory(_selectedCategory!.id).toList();
        _questions.shuffle(Random());
        break;

      case GameMode.defiQuotidien:
        if (_selectedCategory == null) return;
        final list = _repository
            .getQuestionsByCategory(_selectedCategory!.id)
            .toList();
        final seed = int.parse(_todayKey().replaceAll('-', ''));
        list.shuffle(Random(seed));
        _questions = list.take(20).toList();
        break;
    }

    if (_questions.isEmpty) return;

    _startTimer();
    notifyListeners();
  }

  // =========================
  // TIMER
  // =========================
  void _startTimer() {
    _remainingSeconds = _timePerQuestion;
    _timer?.cancel();

    _timer = Timer.periodic(const Duration(seconds: 1), (timer) {
      _remainingSeconds--;

      if (_remainingSeconds <= 0) {
        timer.cancel();
        final isCorrect = _registerAnswer();
        _handleAfterAnswer(isCorrect);
      }

      notifyListeners();
    });
  }

  // =========================
  // SCORE – CALCUL
  // =========================
  int _basePoints(String diff) {
    switch (diff) {
      case 'hard':
        return 20;
      case 'medium':
        return 15;
      default:
        return 10;
    }
  }

  int _speedBonus(int remaining, int total) {
    final ratio = remaining / total;
    if (ratio >= 0.8) return 5;
    if (ratio >= 0.6) return 4;
    if (ratio >= 0.4) return 3;
    if (ratio >= 0.2) return 2;
    return 1;
  }

  int _streakBonus(int streak) {
    if (streak >= 10) return 10;
    if (streak >= 5) return 5;
    if (streak >= 3) return 2;
    return 0;
  }

  // =========================
  // VÉRIFICATION RÉPONSE
  // =========================
  bool isUserAnswerCorrect({
    required Question question,
    int? selectedIndex,
    bool? selectedBool,
    String? userText,
  }) {
    switch (question.type) {
      case QuestionType.mcq:
      case QuestionType.imageMcq:
        return selectedIndex == question.correctIndex;

      case QuestionType.trueFalse:
        return selectedBool == question.correctBool;

      case QuestionType.short:
        return userText?.trim().toLowerCase() ==
            question.correctText?.trim().toLowerCase();
    }
  }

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

    int base = 0;
    int speed = 0;
    int streakBonus = 0;
    int penalty = 0;
    int delta = 0;

    if (isCorrect) {
      _streak++;
      base = _basePoints(question.difficulty);
      speed = _speedBonus(_remainingSeconds, _timePerQuestion);
      streakBonus = _streakBonus(_streak);
      delta = base + speed + streakBonus;
      _score += delta;
    } else {
      _streak = 0;
      penalty = question.difficulty == 'hard' ? 8 : 5;
      delta = -penalty;
      _score += delta;
      if (_score < 0) _score = 0;
    }

    _answered.add(
      AnsweredQuestion(
        question: question,
        selectedIndex: selectedIndex,
        selectedBool: selectedBool,
        userText: userText,
        isCorrect: isCorrect,
        basePoints: base,
        speedBonus: speed,
        streakBonus: streakBonus,
        penalty: penalty,
        pointsDelta: delta,
      ),
    );

    return isCorrect;
  }

  void _handleAfterAnswer(bool isCorrect) {
    if (!isCorrect && _mode == GameMode.survie) {
      _finishQuiz();
    } else {
      _goToNextOrFinish();
    }
  }

  // =========================
  // UI ACTIONS
  // =========================
  void answerCurrentQuestion(int index) {
    _timer?.cancel();

    bool? selectedBool;
    if (currentQuestion?.type == QuestionType.trueFalse) {
      selectedBool = index == 0;
    }

    final isCorrect = _registerAnswer(
      selectedIndex: index,
      selectedBool: selectedBool,
    );

    _handleAfterAnswer(isCorrect);
  }

  void answerShortQuestion(String text) {
    _timer?.cancel();
    final isCorrect = _registerAnswer(userText: text.trim());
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
    if (_score > _bestScore) {
      _bestScore = _score;
      await prefs.setInt('best_score', _bestScore);
    }

    if (_mode == GameMode.defiQuotidien) {
      _lastDailyDate = _todayKey();
      await prefs.setString('last_daily_date', _lastDailyDate!);
    }

    notifyListeners();
  }

  void resetQuiz() {
    _timer?.cancel();
    _questions = [];
    _currentIndex = 0;
    _score = 0;
    _streak = 0;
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
