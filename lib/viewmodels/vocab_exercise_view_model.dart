import 'package:flutter/material.dart';
import 'package:flutter_application_1/repositories/question_repository.dart';
import '../models/question.dart';

class VocabExerciseViewModel extends ChangeNotifier {
  final QuestionRepository _repo = QuestionRepository();
  List<Question> _questions = [];

  int _currentIndex = 0;
  int? _selectedIndex;
  bool _isLoading = false;

  List<Question> get questions => _questions;
  //Question get currentQuestion => _questions[_currentIndex];
  int get currentIndex => _currentIndex;
  int? get selectedIndex => _selectedIndex;

  bool get isAnswered => _selectedIndex != null;

  bool get isLoading => _isLoading;

  Question? get currentQuestion =>
      _questions.isNotEmpty ? _questions[_currentIndex] : null;

  Future<void> loadQuestions(String type, String level, int count) async {
    _isLoading = true;
    notifyListeners();

    _questions = await _repo.getRandomQuestions(type, level, count);
    _currentIndex = 0;

    _isLoading = false;
    notifyListeners();
  }

  void selectAnswer(int index) {
    _selectedIndex = index;
    notifyListeners();
  }

  bool get isCorrect =>
      _selectedIndex != null && _selectedIndex == currentQuestion?.correctIndex;

  void nextQuestion() {
    if (_currentIndex < _questions.length - 1) {
      _currentIndex++;
      _selectedIndex = null;
      notifyListeners();
    } else {
      // test finished
      // you could set a flag isFinished = true
    }
  }
}
