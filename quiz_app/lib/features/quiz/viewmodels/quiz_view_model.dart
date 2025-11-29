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


  bool isUserAnswerCorrect({
  required Question question,
  int? selectedIndex,    // pour QCM
  bool? selectedBool,    // pour vrai/faux
  String? userText,      // pour réponses courtes
}) {
  switch (question.type) {
    case QuestionType.mcq:
    case QuestionType.imageMcq:
      if (question.correctIndex == null || selectedIndex == null) return false;
      return selectedIndex == question.correctIndex;

    case QuestionType.trueFalse:
      if (question.correctBool == null || selectedBool == null) return false;
      return selectedBool == question.correctBool;

    case QuestionType.short:
      if (question.correctText == null || userText == null) return false;
      return userText.trim().toLowerCase() ==
          question.correctText!.trim().toLowerCase();
  }
}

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

  // On copie la liste puis on la mélange
  _questions = List<Question>.from(
    _repository.getQuestionsByCategory(_selectedCategory!.id),
  )..shuffle();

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

  void answerShortQuestion(String userText) {
  _timer?.cancel();
  final question = currentQuestion;
  if (question == null) return;

  final user = userText.trim().toLowerCase();
  final correct = (question.correctText ?? '').trim().toLowerCase();
  final isCorrect = user == correct;

  if (isCorrect) {
    _score++;
  }

  _answered.add(
    AnsweredQuestion(
      question: question,
      selectedIndex: -1,
      isCorrect: isCorrect,
      userText: userText,
    ),
  );

  _goToNextOrFinish();
}


  void _registerAnswer(int selectedIndex) {
  final question = currentQuestion;
  if (question == null) return;

  bool isCorrect = false;

  // -1 = aucune réponse (timeout)
  if (selectedIndex == -1) {
    isCorrect = false;
  } else {
    switch (question.type) {
      case QuestionType.mcq:
      case QuestionType.imageMcq:
        isCorrect = isUserAnswerCorrect(
          question: question,
          selectedIndex: selectedIndex,
        );
        break;

      case QuestionType.trueFalse:
        // ⚠️ IMPORTANT :
        // ici on suppose : index 0 = Vrai, index 1 = Faux
        final selectedBool = selectedIndex == 0;
        isCorrect = isUserAnswerCorrect(
          question: question,
          selectedBool: selectedBool,
        );
        break;

      case QuestionType.short:
        // Les questions "short" sont gérées dans answerShortQuestion()
        isCorrect = false;
        break;
    }
  }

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
