/*
Nome: QuizPage
Descrição: classe responsavel pelo parsing de uma página de perguntas
Autor: Guilherme Leao
 */

import 'question.dart';

class QuizPageResponse {
  final int page;
  final int lastPage;
  final List<Question> questions;

  const QuizPageResponse({
    required this.page,
    required this.lastPage,
    required this.questions,
  });

  factory QuizPageResponse.fromJson(Map<String, dynamic> json) {
    return QuizPageResponse(
      page: json['page'] ?? 1,
      lastPage: json['lastPage'] ?? 1,
      questions: (json['questions'] as List)
          .map((item) => Question.fromJson(item))
          .toList(),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'page': page,
      'lastPage': lastPage,
      'questions': questions.map((question) => question.toJson()).toList(),
    };
  }
}