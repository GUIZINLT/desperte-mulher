import 'package:flutter/material.dart';

import '../../common/app_routes.dart';
import '../../core/theme/app_colors.dart';

class WelcomePage extends StatelessWidget {
  const WelcomePage({super.key});

  @override
  Widget build(BuildContext context) {
    final isSmallScreen = MediaQuery.sizeOf(context).width < 480;

    return Scaffold(
      backgroundColor: AppColors.background,
      body: SafeArea(
        child: Center(
          child: SingleChildScrollView(
            padding: EdgeInsets.all(isSmallScreen ? 18 : 24),
            child: ConstrainedBox(
              constraints: const BoxConstraints(maxWidth: 700),
              child: Card(
                elevation: 4,
                shadowColor: Colors.black12,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(28),
                ),
                child: Padding(
                  padding: EdgeInsets.all(isSmallScreen ? 22 : 30),
                  child: Column(
                    children: [
                      CircleAvatar(
                        radius: isSmallScreen ? 46 : 54,
                        backgroundColor: AppColors.secondary.withOpacity(.35),
                        child: Icon(
                          Icons.favorite_rounded,
                          size: isSmallScreen ? 46 : 54,
                          color: AppColors.primary,
                        ),
                      ),

                      const SizedBox(height: 28),

                      Text(
                        "Desperte Mulher",
                        textAlign: TextAlign.center,
                        style: TextStyle(
                          fontSize: isSmallScreen ? 28 : 34,
                          fontWeight: FontWeight.bold,
                          color: AppColors.textPrimary,
                        ),
                      ),

                      const SizedBox(height: 14),

                      Text(
                        "Um espaço acolhedor para ajudar você a compreender melhor sua situação.",
                        textAlign: TextAlign.center,
                        style: TextStyle(
                          fontSize: isSmallScreen ? 15 : 17,
                          height: 1.6,
                          color: AppColors.textSecondary,
                        ),
                      ),

                      const SizedBox(height: 28),

                      Container(
                        padding: const EdgeInsets.all(20),
                        decoration: BoxDecoration(
                          color: AppColors.background,
                          borderRadius: BorderRadius.circular(20),
                          border: Border.all(
                            color: AppColors.border,
                          ),
                        ),
                        child: const Text(
                          "Responda com tranquilidade. A avaliação é simples, anônima e pode ser interrompida a qualquer momento.",
                          textAlign: TextAlign.center,
                          style: TextStyle(
                            fontSize: 15,
                            height: 1.6,
                            color: AppColors.textPrimary,
                          ),
                        ),
                      ),

                      const SizedBox(height: 36),

                      SizedBox(
                        width: double.infinity,
                        child: ElevatedButton.icon(
                          icon: const Icon(Icons.arrow_forward),
                          label: const Text("Responder questionário"),
                          onPressed: () {
                            Navigator.pushReplacementNamed(
                              context,
                              AppRoutes.quizPage,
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
}