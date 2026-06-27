import 'package:flutter/material.dart';

class ProgressHeader extends StatelessWidget {
  final int currentPage;
  final int totalPages;

  const ProgressHeader({
    super.key,
    required this.currentPage,
    required this.totalPages,
  });

  @override
  Widget build(BuildContext context) {
    final progress = currentPage / totalPages;

    return Padding(
      padding: const EdgeInsets.fromLTRB(24, 24, 24, 16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            "🌸 Desperte Mulher",
            style: Theme.of(context).textTheme.headlineSmall,
          ),
          const SizedBox(height: 4),
          Text(
            "Questionário de Avaliação",
            style: Theme.of(context).textTheme.titleMedium,
          ),
          const SizedBox(height: 20),

          LinearProgressIndicator(
            value: progress,
            minHeight: 8,
            borderRadius: BorderRadius.circular(12),
          ),

          const SizedBox(height: 12),

          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                "Página $currentPage de $totalPages",
                style: Theme.of(context).textTheme.bodyMedium,
              ),
              Text(
                "${(progress * 100).round()}%",
                style: Theme.of(context).textTheme.bodyMedium,
              ),
            ],
          ),
        ],
      ),
    );
  }
}