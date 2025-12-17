
import 'package:flutter_test/flutter_test.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'package:quiz_app/features/quiz/models/category.dart';
import 'package:quiz_app/features/quiz/models/question.dart';
import 'package:quiz_app/features/quiz/data/question_repository.dart';
import 'package:quiz_app/features/quiz/viewmodels/quiz_view_model.dart';

/// Repository "fake" pour avoir des questions 100% déterministes en test.
class FakeQuestionRepository extends QuestionRepository {
  final List<Category> _cats;
  final List<Question> _byCategory;
  final List<Question> _random;

  FakeQuestionRepository({
    required List<Category> categories,
    required List<Question> questionsByCategory,
    required List<Question> randomQuestions,
  })  : _cats = categories,
        _byCategory = questionsByCategory,
        _random = randomQuestions;

  @override
  List<Category> getCategories() => _cats;

  @override
  List<Question> getQuestionsByCategory(String categoryId) =>
      _byCategory.where((q) => q.categoryId == categoryId).toList();

  @override
  List<Question> getRandomQuestions(int count) {
    if (count >= _random.length) return List<Question>.from(_random);
    return _random.take(count).toList();
  }
}

Question _mcq({
  required String id,
  required String categoryId,
  required int correctIndex,
  required String difficulty, // 'easy' | 'medium' | 'hard'
}) {
  return Question(
    id: id,
    categoryId: categoryId,
    question: 'Q $id',
    options: const ['A', 'B', 'C', 'D'],
    correctIndex: correctIndex,
    correctBool: null,
    correctText: null,
    explanation: 'exp',
    difficulty: difficulty,
    imageUrl: null,
    type: QuestionType.mcq,
  );
}

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  setUp(() async {
    // Permet d’éviter les accès réels au stockage en test
    SharedPreferences.setMockInitialValues({});
  });

  group('QuizViewModel score system', () {
    test('Correct answer adds base + speed + streakBonus (and stores details in AnsweredQuestion)', () async {
      const catId = 'culture_generale';
      final repo = FakeQuestionRepository(
        categories: const [Category(id: catId, name: 'Culture générale')],
        // 3 questions faciles pour tester la streak (3 => streakBonus = 2 dans ton code)
        questionsByCategory: [
          _mcq(id: 'q1', categoryId: catId, correctIndex: 0, difficulty: 'easy'),
          _mcq(id: 'q2', categoryId: catId, correctIndex: 0, difficulty: 'easy'),
          _mcq(id: 'q3', categoryId: catId, correctIndex: 0, difficulty: 'easy'),
        ],
        randomQuestions: const [],
      );

      final vm = QuizViewModel(repo);
      await vm.init();
      vm.setMode(GameMode.normal);
      vm.selectCategory(const Category(id: catId, name: 'Culture générale'));
      vm.startQuiz();

      // Répondre immédiatement => remainingSeconds == timePerQuestion
      // => speedBonus attendu = 5 (ratio 1.0)
      vm.answerCurrentQuestion(0);
      expect(vm.answered.length, 1);
      expect(vm.answered.last.isCorrect, true);
      expect(vm.answered.last.basePoints, 10);
      expect(vm.answered.last.speedBonus, 5);
      expect(vm.answered.last.streakBonus, 0);
      expect(vm.answered.last.penalty, 0);
      expect(vm.answered.last.pointsDelta, 15);
      expect(vm.score, 15);
      expect(vm.streak, 1);

      vm.answerCurrentQuestion(0);
      expect(vm.answered.length, 2);
      expect(vm.answered.last.pointsDelta, 15);
      expect(vm.score, 30);
      expect(vm.streak, 2);

      vm.answerCurrentQuestion(0);
      expect(vm.answered.length, 3);
      // streak=3 => streakBonus attendu = 2 (selon ton _streakBonus)
      expect(vm.answered.last.basePoints, 10);
      expect(vm.answered.last.speedBonus, 5);
      expect(vm.answered.last.streakBonus, 2);
      expect(vm.answered.last.pointsDelta, 17);
      expect(vm.score, 47);
      expect(vm.streak, 3);
    });

    test('Wrong answer applies penalty, resets streak, score never goes below 0', () async {
      const catId = 'technologie';
      final repo = FakeQuestionRepository(
        categories: const [Category(id: catId, name: 'Technologie')],
        questionsByCategory: [
          _mcq(id: 'hard1', categoryId: catId, correctIndex: 0, difficulty: 'hard'),
        ],
        randomQuestions: const [],
      );

      final vm = QuizViewModel(repo);
      await vm.init();
      vm.setMode(GameMode.normal);
      vm.selectCategory(const Category(id: catId, name: 'Technologie'));
      vm.startQuiz();

      // Mauvaise réponse (correct = 0, on choisit 1)
      vm.answerCurrentQuestion(1);

      expect(vm.answered.length, 1);
      expect(vm.answered.last.isCorrect, false);
      expect(vm.answered.last.basePoints, 0);
      expect(vm.answered.last.speedBonus, 0);
      expect(vm.answered.last.streakBonus, 0);
      expect(vm.answered.last.penalty, 8);      // hard => 8 dans ton code
      expect(vm.answered.last.pointsDelta, -8);
      expect(vm.streak, 0);
      expect(vm.score, 0); // clamp à 0
    });

    test('Best score is persisted in SharedPreferences at finish', () async {
      const catId = 'culture_generale';
      final repo = FakeQuestionRepository(
        categories: const [Category(id: catId, name: 'Culture générale')],
        questionsByCategory: [
          _mcq(id: 'q1', categoryId: catId, correctIndex: 0, difficulty: 'easy'),
        ],
        randomQuestions: const [],
      );

      final vm = QuizViewModel(repo);
      await vm.init();
      vm.setMode(GameMode.normal);
      vm.selectCategory(const Category(id: catId, name: 'Culture générale'));
      vm.startQuiz();

      vm.answerCurrentQuestion(0);

      // Le quiz a 1 question => après la réponse, il doit finir
      expect(vm.isFinished, true);

      // Recharger prefs pour vérifier
      final prefs = await SharedPreferences.getInstance();
      final best = prefs.getInt('best_score');
      expect(best, vm.score);
      expect(vm.bestScore, vm.score);
    });
  });
}
