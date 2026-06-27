import 'package:flutter/material.dart';

import '../../Models/answer.dart';
import '../../Models/question.dart';
import '../theme/app_colors.dart';

class QuestionCard extends StatefulWidget {
  final Question question;
  final ValueChanged<Answer>? onChanged;

  const QuestionCard({
    super.key,
    required this.question,
    this.onChanged,
  });

  @override
  State<QuestionCard> createState() => _QuestionCardState();
}

class _QuestionCardState extends State<QuestionCard> {
  late Answer? _selectedAnswer;

  @override
  void initState() {
    super.initState();
    _selectedAnswer = widget.question.selectedAnswer;
  }

  @override
  Widget build(BuildContext context) {
    return Card(
      elevation: 3,
      shadowColor: Colors.black12,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(22),
      ),
      child: Padding(
        padding: const EdgeInsets.all(22),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            _buildBadge(),
            const SizedBox(height: 18),
            _buildTitle(),
            const SizedBox(height: 24),
            ...widget.question.answers.map(_buildAnswer),
          ],
        ),
      ),
    );
  }

  Widget _buildBadge() {
    return Container(
      padding: const EdgeInsets.symmetric(
        horizontal: 14,
        vertical: 6,
      ),
      decoration: BoxDecoration(
        color: AppColors.background,
        borderRadius: BorderRadius.circular(20),
      ),
      child: const Text(
        "Pergunta",
        style: TextStyle(
          color: AppColors.primary,
          fontWeight: FontWeight.bold,
        ),
      ),
    );
  }

  Widget _buildTitle() {
    return Text(
      widget.question.title,
      style: const TextStyle(
        fontSize: 19,
        fontWeight: FontWeight.w600,
        height: 1.4,
        color: AppColors.textPrimary,
      ),
    );
  }

  Widget _buildAnswer(Answer answer) {
    final selected = _selectedAnswer == answer;

    return Padding(
      padding: const EdgeInsets.only(bottom: 12),
      child: InkWell(
        borderRadius: BorderRadius.circular(16),
        onTap: () => _selectAnswer(answer),
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 250),
          padding: const EdgeInsets.all(14),
          decoration: BoxDecoration(
            color: selected ? AppColors.background : AppColors.surface,
            borderRadius: BorderRadius.circular(16),
            border: Border.all(
              width: 2,
              color: selected ? AppColors.primary : AppColors.border,
            ),
          ),
          child: Row(
            children: [
              Radio<Answer>(
                value: answer,
                groupValue: _selectedAnswer,
                activeColor: AppColors.primary,
                onChanged: (value) {
                  if (value != null) {
                    _selectAnswer(value);
                  }
                },
              ),
              Expanded(
                child: Text(
                  answer.title,
                  style: TextStyle(
                    fontSize: 16,
                    color: AppColors.textPrimary,
                    fontWeight:
                        selected ? FontWeight.w600 : FontWeight.normal,
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  void _selectAnswer(Answer answer) {
    setState(() {
      _selectedAnswer = answer;
      widget.question.selectedAnswer = answer;
    });

    widget.onChanged?.call(answer);
  }
}