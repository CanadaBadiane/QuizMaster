import 'dart:async';
import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../data/question_repository.dart';
import '../models/category.dart';
import '../models/question.dart';
import '../models/answered_question.dart';

class QuizViewModel extends ChangeNotifier {
  final QuestionRepository _repository;

  QuizViewModel(this._repository);

  // Données de base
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
  List<AnsweredQuestion> get wrongAnswers =>
      _answered.where((a) => !a.isCorrect).toList();

  bool get hasQuizStarted => _questions.isNotEmpty;
  bool get isLastQuestion =>
      _questions.isNotEmpty && _currentIndex == _questions.length - 1;

  // Initialisation (à appeler au démarrage)
  Future<void> init() async {
    _categories = _repository.getCategories();
    await _loadBestScore();
    notifyListeners();
  }

  Future<void> _loadBestScore() async {
    final prefs = await SharedPreferences.getInstance();
    _bestScore = prefs.getInt('best_score') ?? 0;
  }

  void selectCategory(Category? category) {
    _selectedCategory = category;
    notifyListeners();
  }

  void startQuiz() {
    if (_selectedCategory == null) return;

    _questions = _repository.getQuestionsByCategory(_selectedCategory!.id);
    _currentIndex = 0;
    _score = 0;
    _answered.clear();

    _startTimer();
    notifyListeners();
  }

  void _startTimer() {
    _remainingSeconds = 15;
    _timer?.cancel();

    _timer = Timer.periodic(const Duration(seconds: 1), (timer) {
      _remainingSeconds--;

      if (_remainingSeconds <= 0) {
        timer.cancel();
        _registerAnswer(-1); // aucune réponse
        _goToNextOrFinish();
      }

      notifyListeners();
    });
  }

  void answerCurrentQuestion(int selectedIndex) {
    _timer?.cancel();
    _registerAnswer(selectedIndex);
    _goToNextOrFinish();
  }

  void _registerAnswer(int selectedIndex) {
    final question = currentQuestion;
    if (question == null) return;

    final isCorrect = selectedIndex == question.correctIndex;

    if (isCorrect) {
      _score++;
    }

    _answered.add(
      AnsweredQuestion(
        question: question,
        selectedIndex: selectedIndex,
        isCorrect: isCorrect,
      ),
    );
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

    if (_score > _bestScore) {
      _bestScore = _score;
      final prefs = await SharedPreferences.getInstance();
      await prefs.setInt('best_score', _bestScore);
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
    notifyListeners();
  }

  @override
  void dispose() {
    _timer?.cancel();
    super.dispose();
  }
}
