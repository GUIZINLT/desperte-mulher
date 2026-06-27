/*
Nome: Answer
Descrição: classe responsavel pelo parsing de uma resposta vinda do backend
Autor: Guilherme Leao
 */

class Answer {
  final String title;
  final int score;

  const Answer({
    required this.title,
    required this.score,
  });

  factory Answer.fromJson(Map<String, dynamic> json) {
    return Answer(
      title: json['title'] ?? '',
      score: json['score'] ?? 0,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'title': title,
      'score': score,
    };
  }

  @override
  bool operator ==(Object other) {
    return other is Answer &&
        other.title == title &&
        other.score == score;
  }

  @override
  int get hashCode => Object.hash(title, score);
}