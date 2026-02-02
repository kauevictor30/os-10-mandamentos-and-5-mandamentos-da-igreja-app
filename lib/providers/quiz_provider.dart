import 'package:flutter/foundation.dart';
import '../models/commandment.dart';
import '../data/commandments_data.dart';

class QuizProvider with ChangeNotifier {
  int _currentQuestionIndex = 0;
  int _score = 0;
  bool _isCompleted = false;
  List<Commandment> _questions = [];

  QuizProvider() {
    _loadQuestions();
  }

  int get currentQuestionIndex => _currentQuestionIndex;
  int get score => _score;
  bool get isCompleted => _isCompleted;
  List<Commandment> get questions => _questions;
  Commandment get currentQuestion => _questions[_currentQuestionIndex];
  int get totalQuestions => _questions.length;

  void _loadQuestions() {
    // For simplicity, we use the commandments as questions.
    // In a more complex app, we might shuffle or pick a subset.
    _questions = List.from(commandmentsData);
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

  // Helper to check if a selected roman numeral matches the current question text (or vice versa)
  bool checkAnswer(Commandment selected, Commandment correct) {
    return selected.id == correct.id;
  }
}
