import 'package:flutter/material.dart';

import '../theme/app_colors.dart';

class ProgressHeader extends StatelessWidget {
  final int currentPage;
  final int lastPage;
  final int answeredQuestions;
  final int totalQuestions;

  const ProgressHeader({
    super.key,
    required this.currentPage,
    required this.lastPage,
    required this.answeredQuestions,
    required this.totalQuestions,
  });

  @override
  Widget build(BuildContext context) {
    final progress = answeredQuestions / totalQuestions;
    final isSmallScreen = MediaQuery.sizeOf(context).width < 480;

    return Container(
      width: double.infinity,
      padding: EdgeInsets.all(isSmallScreen ? 18 : 22),
      decoration: BoxDecoration(
        color: AppColors.surface,
        borderRadius: BorderRadius.circular(22),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(.06),
            blurRadius: 12,
            offset: const Offset(0, 5),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              CircleAvatar(
                radius: isSmallScreen ? 20 : 22,
                backgroundColor: AppColors.background,
                child: Icon(
                  Icons.favorite_rounded,
                  size: isSmallScreen ? 20 : 24,
                  color: AppColors.primary,
                ),
              ),
              const SizedBox(width: 15),
              Expanded(
                child: Text(
                  "Desperte Mulher",
                  style: TextStyle(
                    fontSize: isSmallScreen ? 21 : 24,
                    fontWeight: FontWeight.bold,
                    color: AppColors.textPrimary,
                  ),
                ),
              ),
            ],
          ),

          const SizedBox(height: 18),

          Text(
            "Responda às perguntas com tranquilidade. Suas respostas ajudam a compreender melhor sua situação.",
            style: TextStyle(
              fontSize: isSmallScreen ? 14 : 15,
              height: 1.5,
              color: AppColors.textSecondary,
            ),
          ),

          const SizedBox(height: 25),

          ClipRRect(
            borderRadius: BorderRadius.circular(30),
            child: TweenAnimationBuilder<double>(
              tween: Tween(begin: 0, end: progress),
              duration: const Duration(milliseconds: 600),
              builder: (_, value, __) {
                return LinearProgressIndicator(
                  value: value,
                  minHeight: 10,
                  color: AppColors.primary,
                  backgroundColor: AppColors.border,
                );
              },
            ),
          ),

          const SizedBox(height: 15),

          isSmallScreen
              ? Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    _infoChip(
                      icon: Icons.article_outlined,
                      text: "Página $currentPage de $lastPage",
                    ),
                    const SizedBox(height: 8),
                    _infoChip(
                      icon: Icons.check_circle_outline,
                      text: "$answeredQuestions/$totalQuestions perguntas",
                    ),
                  ],
                )
              : Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    _infoChip(
                      icon: Icons.article_outlined,
                      text: "Página $currentPage de $lastPage",
                    ),
                    _infoChip(
                      icon: Icons.check_circle_outline,
                      text: "$answeredQuestions/$totalQuestions",
                    ),
                  ],
                ),
        ],
      ),
    );
  }

  Widget _infoChip({
    required IconData icon,
    required String text,
  }) {
    return Chip(
      backgroundColor: AppColors.background,
      avatar: Icon(
        icon,
        size: 18,
        color: AppColors.primary,
      ),
      label: Text(text),
    );
  }
}