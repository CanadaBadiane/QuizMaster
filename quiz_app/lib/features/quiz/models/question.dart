enum QuestionType {
  mcq,        // choix multiples
  trueFalse,  // vrai / faux
  short,      // réponse courte
  imageMcq,   // QCM avec image
}

class Question {
  final String id;
  final String categoryId;        // ex: "cyber", "reseaux"
  final String question;
  final List<String> options;     // vide pour réponse courte
  final int? correctIndex;        // QCM / imageMcq
  final bool? correctBool;        // vrai/faux
  final String? correctText;      // réponse courte
  final String explanation;
  final String difficulty;        // "easy" / "medium" / "hard"
  final String? imageUrl;
  final QuestionType type;

  Question({
    required this.id,
    required this.categoryId,
    required this.question,
    required this.options,
    required this.explanation,
    required this.difficulty,
    required this.type,
    this.correctIndex,
    this.correctBool,
    this.correctText,
    this.imageUrl,
  });

  Map<String, dynamic> toFirestore() {
    return {
      'categoryId': categoryId,
      'question': question,
      'options': options,
      'correctIndex': correctIndex,
      'correctBool': correctBool,
      'correctText': correctText,
      'explanation': explanation,
      'difficulty': difficulty,
      'imageUrl': imageUrl,
      'type': type.name, // "mcq", "trueFalse", "short", "imageMcq"
    };
  }

  factory Question.fromFirestore(String id, Map<String, dynamic> data) {
    return Question(
      id: id,
      categoryId: data['categoryId'] as String,
      question: data['question'] as String,
      options: List<String>.from(data['options'] ?? []),
      correctIndex: data['correctIndex'],
      correctBool: data['correctBool'],
      correctText: data['correctText'],
      explanation: data['explanation'] ?? '',
      difficulty: data['difficulty'] ?? 'easy',
      imageUrl: data['imageUrl'],
      type: QuestionType.values
          .firstWhere((t) => t.name == (data['type'] ?? 'mcq')),
    );
  }
}
