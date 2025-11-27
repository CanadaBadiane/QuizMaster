class Question {
  final String id;
  final String categoryId;
  final String text;
  final List<String> options; // 4 choix
  final int correctIndex;

  const Question({
    required this.id,
    required this.categoryId,
    required this.text,
    required this.options,
    required this.correctIndex,
  });
}
