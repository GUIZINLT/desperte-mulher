import 'package:flutter/material.dart';

import '../../Models/question.dart';
import '../../common/app_routes.dart';
import '../../core/risk/risk_calculator.dart';
import '../../core/widgets/navigation_footer.dart';
import '../../core/widgets/progress_header.dart';
import '../../core/widgets/question_card.dart';
import 'quiz_server.dart';

class QuizPage extends StatefulWidget {
  const QuizPage({super.key});

  @override
  State<QuizPage> createState() => _QuizPageState();
}

class _QuizPageState extends State<QuizPage> {
  final QuizServer _server = QuizServer();

  bool _isLoading = true;

  int _currentPage = 1;
  int _lastPage = 3;

  final Map<int, List<Question>> _pages = {};

  List<Question> get _currentQuestions =>
      _pages[_currentPage] ?? [];

  @override
  void initState() {
    super.initState();
    _loadPage(1);
  }

  Future<void> _loadPage(int page) async {
    if (_pages.containsKey(page)) {
      setState(() {
        _currentPage = page;
      });
      return;
    }

    setState(() {
      _isLoading = true;
    });

    try {
      final result = await _server.fetchQuestions(page);

      if (!mounted) return;

      setState(() {
        _currentPage = result.page;
        _lastPage = result.lastPage;
        _pages[result.page] = result.questions;
        _isLoading = false;
      });
    } catch (_) {
      if (!mounted) return;

      setState(() {
        _isLoading = false;
      });
    }
  }

  int _answeredQuestions() {
    return _pages.values
        .expand((questions) => questions)
        .where((question) => question.selectedAnswer != null)
        .length;
  }

  List<Question> _allQuestions() {
    return _pages.values
        .expand((questions) => questions)
        .toList();
  }

  bool _currentPageAnswered() {
    return _currentQuestions.every(
      (question) => question.selectedAnswer != null,
    );
  }

  void _showRequiredMessage() {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        behavior: SnackBarBehavior.floating,
        backgroundColor: const Color(0xFF8E7DBE),
        margin: const EdgeInsets.all(20),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(16),
        ),
        content: const Row(
          children: [
            Icon(
              Icons.info_outline,
              color: Colors.white,
            ),
            SizedBox(width: 12),
            Expanded(
              child: Text(
                "Responda todas as perguntas desta página antes de continuar.",
                style: TextStyle(
                  color: Colors.white,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Future<void> _nextPage() async {
    if (!_currentPageAnswered()) {
      _showRequiredMessage();
      return;
    }

    if (_currentPage < _lastPage) {
      await _loadPage(_currentPage + 1);
    } else {
      _showResult();
    }
  }

  Future<void> _previousPage() async {
    if (_currentPage > 1) {
      await _loadPage(_currentPage - 1);
    }
  }

  void _showResult() {
    final result = RiskCalculator.calculate(
      _allQuestions(),
    );

    Navigator.pushNamed(
      context,
      AppRoutes.resultPage,
      arguments: result,
    );
  }

  @override
  Widget build(BuildContext context) {
    if (_isLoading) {
      return const Scaffold(
        body: Center(
          child: CircularProgressIndicator(),
        ),
      );
    }

    final isLastPage = _currentPage == _lastPage;

    return Scaffold(
      body: SafeArea(
        child: Center(
          child: ConstrainedBox(
            constraints: const BoxConstraints(
              maxWidth: 900,
            ),
            child: Column(
              children: [
                Padding(
                  padding: const EdgeInsets.fromLTRB(
                    20,
                    20,
                    20,
                    0,
                  ),
                  child: ProgressHeader(
                    currentPage: _currentPage,
                    lastPage: _lastPage,
                    answeredQuestions: _answeredQuestions(),
                    totalQuestions: 12,
                  ),
                ),
                Expanded(
                  child: ListView.builder(
                    padding: const EdgeInsets.all(20),
                    itemCount: _currentQuestions.length,
                    itemBuilder: (context, index) {
                      final question =
                          _currentQuestions[index];

                      return Padding(
                        padding: const EdgeInsets.only(
                          bottom: 20,
                        ),
                        child: QuestionCard(
                          question: question,
                          onChanged: (_) {
                            setState(() {});
                          },
                        ),
                      );
                    },
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
      bottomNavigationBar: NavigationFooter(
        canGoBack: _currentPage > 1,
        isLastPage: isLastPage,
        onBack: _previousPage,
        onNext: _nextPage,
      ),
    );
  }
}