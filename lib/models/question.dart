/*
Nome: Question
Descrição: classe responsavel pelo parsing de uma pergunta vinda do backend
Autor: Guilherme Leao
 */

import 'answer.dart';

enum QuestionCategory {
  vulnerability,
  threat,
  financial,
  psychological,
  physical,
  social,
}

class Question {
  final int id;
  final String title;
  final QuestionCategory category;
  final List<Answer> answers;

  Answer? selectedAnswer;

  Question({
    required this.id,
    required this.title,
    required this.category,
    required this.answers,
    this.selectedAnswer,
  });

  factory Question.fromJson(Map<String, dynamic> json) {
    return Question(
      id: json['id'] ?? 0,
      title: json['title'] ?? '',
      category: QuestionCategory.values.firstWhere(
        (category) => category.name == json['category'],
        orElse: () => QuestionCategory.vulnerability,
      ),
      answers: (json['answers'] as List)
          .map((item) => Answer.fromJson(item))
          .toList(),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'title': title,
      'category': category.name,
      'answers': answers.map((answer) => answer.toJson()).toList(),
    };
  }
}