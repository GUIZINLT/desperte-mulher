/*
Nome: QuestionWidget
Descrição: classe responsavel por modelar um widget para aprsentar uma questão com pergunta e respostas
Autor: Guilherme Leao
 */

import 'package:flutter/material.dart';

import '../../Models/answer.dart';
import '../../Models/question.dart';

class QuestionWidget extends StatefulWidget {
  final Question question;
  final ValueChanged<Answer>? onChanged;

  const QuestionWidget({
    super.key,
    required this.question,
    this.onChanged,
  });

  @override
  State<QuestionWidget> createState() => _QuestionWidgetState();
}

class _QuestionWidgetState extends State<QuestionWidget> {
  Answer? _selectedAnswer;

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
        borderRadius: BorderRadius.circular(18),
      ),
      child: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            _buildQuestionTitle(),
            const SizedBox(height: 24),
            _buildAnswersList(),
          ],
        ),
      ),
    );
  }

  //==================================================
  // TÍTULO DA PERGUNTA
  //==================================================

  Widget _buildQuestionTitle() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          "Pergunta",
          style: Theme.of(context).textTheme.labelLarge?.copyWith(
                color: Colors.pink.shade400,
                fontWeight: FontWeight.bold,
              ),
        ),
        const SizedBox(height: 8),
        Text(
          widget.question.title,
          style: Theme.of(context).textTheme.titleLarge?.copyWith(
                height: 1.5,
                fontWeight: FontWeight.w600,
              ),
        ),
      ],
    );
  }

  //==================================================
  // LISTA DE RESPOSTAS
  //==================================================

  Widget _buildAnswersList() {
    return Column(
      children: widget.question.answers
          .map((answer) => _buildAnswerCard(answer))
          .toList(),
    );
  }

  //==================================================
  // CARD DA RESPOSTA
  //==================================================

  Widget _buildAnswerCard(Answer answer) {
    final bool selected = answer == _selectedAnswer;

    return Padding(
      padding: const EdgeInsets.only(bottom: 14),
      child: InkWell(
        borderRadius: BorderRadius.circular(14),
        onTap: () => _selectAnswer(answer),
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 220),
          curve: Curves.easeInOut,
          padding: const EdgeInsets.symmetric(
            horizontal: 16,
            vertical: 14,
          ),
          decoration: BoxDecoration(
            color: selected
                ? const Color(0xFFFCE4EC)
                : Colors.white,
            borderRadius: BorderRadius.circular(14),
            border: Border.all(
              width: 2,
              color: selected
                  ? const Color(0xFFD81B60)
                  : Colors.grey.shade300,
            ),
          ),
          child: Row(
            children: [
              AnimatedContainer(
                duration: const Duration(milliseconds: 200),
                width: 24,
                height: 24,
                decoration: BoxDecoration(
                  color: selected
                      ? const Color(0xFFD81B60)
                      : Colors.transparent,
                  border: Border.all(
                    color: selected
                        ? const Color(0xFFD81B60)
                        : Colors.grey,
                  ),
                  shape: BoxShape.circle,
                ),
                child: selected
                    ? const Icon(
                        Icons.check,
                        size: 15,
                        color: Colors.white,
                      )
                    : null,
              ),
              const SizedBox(width: 16),
              Expanded(
                child: Text(
                  answer.title,
                  style: Theme.of(context).textTheme.bodyLarge,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  //==================================================
  // SELECIONAR RESPOSTA
  //==================================================

  void _selectAnswer(Answer answer) {
  setState(() {
    _selectedAnswer = answer;
    widget.question.selectedAnswer = answer;
  });

  widget.onChanged?.call(answer);
}
}