import 'package:flutter/foundation.dart';

import '../Models/answer.dart';

class QuizController extends ChangeNotifier {

  final Map<int, Answer> _answers = {};

  Map<int, Answer> get answers => _answers;

  void selectAnswer(int questionId, Answer answer) {
    _answers[questionId] = answer;
    notifyListeners();
  }

  int get totalScore {
    int score = 0;

    for (final answer in _answers.values) {
      score += answer.score;
    }

    return score;
  }

  void clear() {
    _answers.clear();
    notifyListeners();
  }
}