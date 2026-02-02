class QuizQuestion {
  final String question;
  final String correctAnswer;
  final List<String> wrongAnswers;

  const QuizQuestion({
    required this.question,
    required this.correctAnswer,
    required this.wrongAnswers,
  });

  List<String> get allOptions {
    final list = [correctAnswer, ...wrongAnswers];
    list.shuffle();
    return list;
  }
}
