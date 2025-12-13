// lib/features/quiz/models/question.dart

enum QuestionType {
  mcq,
  trueFalse,
  short,
  imageMcq,
}

class Question {
  final String id;
  final String categoryId;
  final String question;
  final List<String> options;
  final int? correctIndex;
  final bool? correctBool;
  final String? correctText;
  final String explanation;
  final String difficulty; // 'easy', 'medium', 'hard'
  final String? imageUrl;
  final QuestionType type;

  Question({
    required this.id,
    required this.categoryId,
    required this.question,
    required this.options,
    this.correctIndex,
    this.correctBool,
    this.correctText,
    required this.explanation,
    required this.difficulty,
    this.imageUrl,
    required this.type,
  });

  // ---------- pour Firestore ----------
  Map<String, dynamic> toFirestore() {
    return {
      'id': id,
      'categoryId': categoryId,
      'question': question,
      'options': options,
      'correctIndex': correctIndex,
      'correctBool': correctBool,
      'correctText': correctText,
      'explanation': explanation,
      'difficulty': difficulty,
      'imageUrl': imageUrl,
      'type': type.toString().split('.').last, // ex: "mcq", "trueFalse"
    };
  }

  // (optionnel) si tu veux relire depuis Firestore
  factory Question.fromFirestore(Map<String, dynamic> data, String docId) {
    return Question(
      id: docId,
      categoryId: data['categoryId'] as String,
      question: data['question'] as String,
      options: List<String>.from(data['options'] ?? const []),
      correctIndex: data['correctIndex'] as int?,
      correctBool: data['correctBool'] as bool?,
      correctText: data['correctText'] as String?,
      explanation: data['explanation'] as String? ?? '',
      difficulty: data['difficulty'] as String? ?? 'easy',
      imageUrl: data['imageUrl'] as String?,
      type: _mapTypeFromString(data['type'] as String? ?? 'mcq'),
    );
  }

  static QuestionType _mapTypeFromString(String value) {
    switch (value) {
      case 'trueFalse':
        return QuestionType.trueFalse;
      case 'short':
        return QuestionType.short;
      case 'imageMcq':
        return QuestionType.imageMcq;
      case 'mcq':
      default:
        return QuestionType.mcq;
    }
  }
}
