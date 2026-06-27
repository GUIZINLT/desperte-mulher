import 'package:flutter/material.dart';

import '../../Models/question.dart';
import '../../common/app_routes.dart';
import '../../core/risk/risk_calculator.dart';
import '../../core/theme/app_colors.dart';

class ResultPage extends StatelessWidget {
  const ResultPage({super.key});

  @override
  Widget build(BuildContext context) {
    final result =
        ModalRoute.of(context)?.settings.arguments as RiskResult;

    final config = _getLevelConfig(result.level);
    final isSmallScreen = MediaQuery.sizeOf(context).width < 480;

    return Scaffold(
      backgroundColor: AppColors.background,
      body: SafeArea(
        child: Center(
          child: SingleChildScrollView(
            padding: EdgeInsets.all(isSmallScreen ? 16 : 24),
            child: ConstrainedBox(
              constraints: const BoxConstraints(maxWidth: 760),
              child: Card(
                elevation: 4,
                shadowColor: Colors.black12,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(28),
                ),
                child: Padding(
                  padding: EdgeInsets.all(isSmallScreen ? 20 : 28),
                  child: Column(
                    children: [
                      CircleAvatar(
                        radius: isSmallScreen ? 24 : 28,
                        backgroundColor: config.color.withOpacity(.12),
                        child: Icon(
                          Icons.favorite_rounded,
                          color: config.color,
                          size: isSmallScreen ? 28 : 34,
                        ),
                      ),
                      const SizedBox(height: 22),
                      const Text(
                        "Avaliação concluída",
                        textAlign: TextAlign.center,
                        style: TextStyle(
                          fontSize: 28,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      const SizedBox(height: 10),
                      const Text(
                        "Obrigada por responder. Abaixo está o resumo da sua avaliação.",
                        textAlign: TextAlign.center,
                        style: TextStyle(
                          fontSize: 16,
                          height: 1.5,
                          color: AppColors.textSecondary,
                        ),
                      ),
                      const SizedBox(height: 30),
                      Container(
                        width: double.infinity,
                        padding: const EdgeInsets.all(22),
                        decoration: BoxDecoration(
                          color: config.color.withOpacity(.08),
                          borderRadius: BorderRadius.circular(22),
                          border: Border.all(
                            color: config.color.withOpacity(.35),
                          ),
                        ),
                        child: Column(
                          children: [
                            const Text(
                              "Nível identificado",
                              style: TextStyle(
                                fontSize: 16,
                                color: AppColors.textSecondary,
                              ),
                            ),
                            const SizedBox(height: 8),
                            Text(
                              config.level.toUpperCase(),
                              style: TextStyle(
                                color: config.color,
                                fontSize: 34,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                            const SizedBox(height: 18),
                            LinearProgressIndicator(
                              value: result.score / 30,
                              minHeight: 12,
                              borderRadius: BorderRadius.circular(20),
                              color: config.color,
                              backgroundColor: Colors.white,
                            ),
                            const SizedBox(height: 12),
                            Text(
                              "${result.score} de 30 pontos",
                              style: const TextStyle(
                                fontSize: 17,
                                fontWeight: FontWeight.w600,
                              ),
                            ),
                          ],
                        ),
                      ),
                      const SizedBox(height: 28),
                      Text(
                        config.message,
                        textAlign: TextAlign.center,
                        style: const TextStyle(
                          fontSize: 16,
                          height: 1.6,
                        ),
                      ),
                      const SizedBox(height: 32),
                      _buildCategoryScores(result),
                      const SizedBox(height: 34),
                      SizedBox(
                        width: double.infinity,
                        child: OutlinedButton.icon(
                          icon: const Icon(Icons.exit_to_app),
                          label: const Text("Sair com segurança"),
                          onPressed: () {
                            Navigator.pushNamedAndRemoveUntil(
                              context,
                              AppRoutes.welcomePage,
                              (route) => false,
                            );
                          },
                        ),
                      ),
                      const SizedBox(height: 12),
                      SizedBox(
                        width: double.infinity,
                        child: ElevatedButton.icon(
                          icon: const Icon(Icons.restart_alt),
                          label: const Text("Refazer avaliação"),
                          onPressed: () {
                            Navigator.pushNamedAndRemoveUntil(
                              context,
                              AppRoutes.quizPage,
                              (route) => false,
                            );
                          },
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildCategoryScores(RiskResult result) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text(
          "Pontuação por categoria",
          style: TextStyle(
            fontSize: 20,
            fontWeight: FontWeight.bold,
          ),
        ),
        const SizedBox(height: 18),
        _categoryItem(
          Icons.shield_outlined,
          "Vulnerabilidade",
          result.categoryScores[QuestionCategory.vulnerability] ?? 0,
        ),
        _categoryItem(
          Icons.warning_amber_rounded,
          "Ameaças",
          result.categoryScores[QuestionCategory.threat] ?? 0,
        ),
        _categoryItem(
          Icons.account_balance_wallet_outlined,
          "Financeiro",
          result.categoryScores[QuestionCategory.financial] ?? 0,
        ),
        _categoryItem(
          Icons.psychology_outlined,
          "Psicológico",
          result.categoryScores[QuestionCategory.psychological] ?? 0,
        ),
        _categoryItem(
          Icons.health_and_safety_outlined,
          "Físico",
          result.categoryScores[QuestionCategory.physical] ?? 0,
        ),
        _categoryItem(
          Icons.groups_outlined,
          "Rede de apoio",
          result.categoryScores[QuestionCategory.social] ?? 0,
        ),
      ],
    );
  }

  Widget _categoryItem(IconData icon, String title, int score) {
    final Color barColor;

    if (score <= 1) {
      barColor = AppColors.success;
    } else if (score <= 3) {
      barColor = AppColors.warning;
    } else if (score == 4) {
      barColor = AppColors.riskHigh;
    } else {
      barColor = AppColors.danger;
    }

    return Container(
      margin: const EdgeInsets.only(bottom: 14),
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(
          color: AppColors.border,
        ),
      ),
      child: Column(
        children: [
          Row(
            children: [
              Icon(
                icon,
                size: 22,
                color: barColor,
              ),
              const SizedBox(width: 10),
              Expanded(
                child: Text(
                  title,
                  style: const TextStyle(
                    fontSize: 15,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ),
              Text(
                "$score/5",
                style: const TextStyle(
                  fontWeight: FontWeight.bold,
                ),
              ),
            ],
          ),
          const SizedBox(height: 10),
          LinearProgressIndicator(
            value: score / 5,
            minHeight: 8,
            borderRadius: BorderRadius.circular(20),
            color: barColor,
            backgroundColor: AppColors.border,
          ),
        ],
      ),
    );
  }

  _ResultConfig _getLevelConfig(RiskLevel level) {
    switch (level) {
      case RiskLevel.low:
        return _ResultConfig(
          level: "Baixo",
          color: AppColors.success,
          message:
              "As respostas indicam baixo nível de vulnerabilidade.",
        );

      case RiskLevel.moderate:
        return _ResultConfig(
          level: "Moderado",
          color: AppColors.warning,
          message:
              "As respostas indicam pontos de atenção. Caso se sinta confortável, converse com alguém de confiança ou busque orientação.",
        );

      case RiskLevel.high:
        return _ResultConfig(
          level: "Alto",
          color: AppColors.riskHigh,
          message:
              "As respostas indicam um nível alto de vulnerabilidade. Caso se sinta segura, procure apoio junto à rede de proteção.",
        );

      case RiskLevel.extreme:
        return _ResultConfig(
          level: "Extremo",
          color: AppColors.danger,
          message:
              "As respostas indicam nível extremo de vulnerabilidade. Caso esteja em segurança, procure apoio especializado imediatamente.",
        );
    }
  }
}

class _ResultConfig {
  final String level;
  final Color color;
  final String message;

  _ResultConfig({
    required this.level,
    required this.color,
    required this.message,
  });
}