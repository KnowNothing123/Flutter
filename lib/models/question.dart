class Question {
  final String id;
  final String imageUrl;
  final String questionText;
  final List<String> options;
  final int correctIndex;

  Question({
    required this.id,
    required this.imageUrl,
    required this.questionText,
    required this.options,
    required this.correctIndex,
  });
}
