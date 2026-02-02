import 'package:flutter/foundation.dart';
import '../models/quiz_question.dart';
import '../data/commandments_data.dart';

class QuizProvider with ChangeNotifier {
  int _currentQuestionIndex = 0;
  int _score = 0;
  bool _isCompleted = false;
  List<QuizQuestion> _questions = [];

  QuizProvider() {
    _loadQuestions();
  }

  int get currentQuestionIndex => _currentQuestionIndex;
  int get score => _score;
  bool get isCompleted => _isCompleted;
  List<QuizQuestion> get questions => _questions;
  QuizQuestion get currentQuestion => _questions[_currentQuestionIndex];
  int get totalQuestions => _questions.length;

  void _loadQuestions() {
    _questions = List.from(churchQuizQuestions);
    _questions.shuffle();
    notifyListeners();
  }

  void answerQuestion(bool isCorrect) {
    if (isCorrect) {
      _score++;
    }

    if (_currentQuestionIndex < _questions.length - 1) {
      _currentQuestionIndex++;
    } else {
      _isCompleted = true;
    }
    notifyListeners();
  }

  void resetQuiz() {
    _currentQuestionIndex = 0;
    _score = 0;
    _isCompleted = false;
    _questions.shuffle();
    notifyListeners();
  }
}
