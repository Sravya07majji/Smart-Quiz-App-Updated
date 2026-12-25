class Question {
  final String question;
  final List<String> options;
  final int correctAnswer;
  final String explanation;
  final String category;

  const Question({
    required this.question,
    required this.options,
    required this.correctAnswer,
    required this.explanation,
    required this.category,
  });
}
