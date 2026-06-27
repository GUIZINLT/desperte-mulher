import 'package:flutter/material.dart';

import '../theme/app_colors.dart';

class NavigationFooter extends StatelessWidget {
  final bool canGoBack;
  final bool isLastPage;
  final VoidCallback onBack;
  final VoidCallback onNext;

  const NavigationFooter({
    super.key,
    required this.canGoBack,
    required this.isLastPage,
    required this.onBack,
    required this.onNext,
  });

  @override
  Widget build(BuildContext context) {
    final isSmallScreen = MediaQuery.sizeOf(context).width < 420;

    return SafeArea(
      child: Container(
        padding: const EdgeInsets.all(20),
        decoration: BoxDecoration(
          color: AppColors.surface,
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(.06),
              blurRadius: 12,
              offset: const Offset(0, -4),
            ),
          ],
        ),
        child: isSmallScreen
            ? Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  ElevatedButton.icon(
                    onPressed: onNext,
                    icon: Icon(
                      isLastPage
                          ? Icons.check_circle_outline
                          : Icons.arrow_forward,
                    ),
                    label: Text(
                      isLastPage ? "Finalizar avaliação" : "Próxima",
                    ),
                  ),
                  const SizedBox(height: 12),
                  OutlinedButton.icon(
                    onPressed: canGoBack ? onBack : null,
                    icon: const Icon(Icons.arrow_back),
                    label: const Text("Voltar"),
                  ),
                ],
              )
            : Row(
                children: [
                  Expanded(
                    child: OutlinedButton.icon(
                      onPressed: canGoBack ? onBack : null,
                      icon: const Icon(Icons.arrow_back),
                      label: const Text("Voltar"),
                    ),
                  ),
                  const SizedBox(width: 16),
                  Expanded(
                    child: ElevatedButton.icon(
                      onPressed: onNext,
                      icon: Icon(
                        isLastPage
                            ? Icons.check_circle_outline
                            : Icons.arrow_forward,
                      ),
                      label: Text(
                        isLastPage ? "Finalizar avaliação" : "Próxima",
                      ),
                    ),
                  ),
                ],
              ),
      ),
    );
  }
}