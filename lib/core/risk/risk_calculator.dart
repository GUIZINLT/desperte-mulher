import '../../Models/question.dart';

enum RiskLevel {
  low,
  moderate,
  high,
  extreme,
}

class RiskResult {
  final int score;
  final RiskLevel level;
  final Map<QuestionCategory, int> categoryScores;

  const RiskResult({
    required this.score,
    required this.level,
    required this.categoryScores,
  });
}

class RiskCalculator {
  static const int maxCategoryScore = 5;

  static RiskResult calculate(List<Question> questions) {
    final Map<QuestionCategory, int> categoryScores = {
      QuestionCategory.vulnerability: 0,
      QuestionCategory.threat: 0,
      QuestionCategory.financial: 0,
      QuestionCategory.psychological: 0,
      QuestionCategory.physical: 0,
      QuestionCategory.social: 0,
    };

    for (final question in questions) {
      final score = question.selectedAnswer?.score ?? 0;
      final category = question.category;

      final currentScore = categoryScores[category] ?? 0;
      final newScore = currentScore + score;

      categoryScores[category] = newScore > maxCategoryScore
          ? maxCategoryScore
          : newScore;
    }

    final totalScore = categoryScores.values.fold<int>(
      0,
      (total, score) => total + score,
    );

    RiskLevel level;

    if (totalScore <= 6) {
      level = RiskLevel.low;
    } else if (totalScore <= 12) {
      level = RiskLevel.moderate;
    } else if (totalScore <= 20) {
      level = RiskLevel.high;
    } else {
      level = RiskLevel.extreme;
    }

    return RiskResult(
      score: totalScore,
      level: level,
      categoryScores: categoryScores,
    );
  }
}