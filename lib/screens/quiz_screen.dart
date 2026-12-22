import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../data/dummy_quizzes.dart';
import '../models/knowledge_content.dart';
import '../models/quiz.dart';
import '../models/quiz_option.dart';
import '../services/app_state.dart';
import '../theme/app_colors.dart';
import '../widgets/feedback_card.dart';
import '../widgets/primary_button.dart';
import '../widgets/quiz_header.dart';
import '../widgets/quiz_option_tile.dart';
import 'quiz_result_screen.dart';

class QuizScreen extends StatefulWidget {
  const QuizScreen({
    super.key,
    required this.content,
    required this.quizzes,
  });

  final KnowledgeContent content;
  final List<Quiz> quizzes;

  @override
  State<QuizScreen> createState() => _QuizScreenState();
}

class _QuizScreenState extends State<QuizScreen> {
  int _questionIndex = 0;
  int? _selectedOptionIndex;
  int _correctAnswers = 0;
  bool _isRecordingAttempt = false;

  Quiz get _quiz => widget.quizzes[_questionIndex];

  List<QuizOption> get _options => dummyQuizOptions
      .where((option) => option.quizId == _quiz.id)
      .toList();

  int get _score => _questionIndex == 0 && _selectedOptionIndex == null
      ? 0
      : ((_correctAnswers / _answeredCount) * 100).round();

  int get _answeredCount =>
      _questionIndex + (_selectedOptionIndex == null ? 0 : 1);

  @override
  Widget build(BuildContext context) {
    final options = _options;
    if (options.length != 4) {
      return const Center(child: Text('Soal belum memiliki empat opsi.'));
    }
    final selectedOption = _selectedOptionIndex == null
        ? null
        : options[_selectedOptionIndex!];

    return ListView(
      padding: const EdgeInsets.fromLTRB(20, 20, 20, 28),
      children: [
        QuizHeader(
          questionNumber: _questionIndex + 1,
          questionCount: widget.quizzes.length,
          score: _score,
        ),
        const SizedBox(height: 16),
        ClipRRect(
          borderRadius: BorderRadius.circular(20),
          child: LinearProgressIndicator(
            value: (_questionIndex + 1) / widget.quizzes.length,
            minHeight: 6,
            backgroundColor: AppColors.border,
            valueColor: const AlwaysStoppedAnimation(AppColors.primary),
          ),
        ),
        const SizedBox(height: 24),
        Text(
          _quiz.question,
          style: const TextStyle(
            color: AppColors.textPrimary,
            fontSize: 21,
            height: 1.35,
            fontWeight: FontWeight.w700,
          ),
        ),
        const SizedBox(height: 20),
        for (var index = 0; index < options.length; index++) ...[
          if (index > 0) const SizedBox(height: 12),
          QuizOptionTile(
            letter: String.fromCharCode(65 + index),
            label: options[index].optionText,
            isCorrect: options[index].isCorrect,
            isSelected: _selectedOptionIndex == index,
            hasAnswered: _selectedOptionIndex != null,
            onTap: _selectedOptionIndex == null && !_isRecordingAttempt
                ? () => _selectOption(index, options[index])
                : null,
          ),
        ],
        if (selectedOption != null) ...[
          const SizedBox(height: 18),
          FeedbackCard(
            isCorrect: selectedOption.isCorrect,
            explanation: selectedOption.explanation,
          ),
          const SizedBox(height: 18),
          PrimaryButton(
            label: _questionIndex == widget.quizzes.length - 1
                ? 'Lihat Skor'
                : 'Soal Berikutnya →',
            onPressed: _isRecordingAttempt ? null : _goToNextQuestion,
          ),
        ],
      ],
    );
  }

  Future<void> _selectOption(int optionIndex, QuizOption option) async {
    if (_selectedOptionIndex != null || _isRecordingAttempt) return;
    setState(() {
      _selectedOptionIndex = optionIndex;
      _isRecordingAttempt = true;
      if (option.isCorrect) _correctAnswers++;
    });

    try {
      await context.read<AppState>().recordQuizAttempt(
        quizId: _quiz.id,
        score: option.isCorrect ? 100 : 0,
      );
    } on Exception catch (error) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text('Gagal menyimpan hasil jawaban: $error')),
        );
      }
    } finally {
      if (mounted) setState(() => _isRecordingAttempt = false);
    }
  }

  void _goToNextQuestion() {
    if (_questionIndex == widget.quizzes.length - 1) {
      Navigator.of(context).pushReplacement(
        MaterialPageRoute<void>(
          builder: (_) => QuizResultScreen(
            correctAnswers: _correctAnswers,
            questionCount: widget.quizzes.length,
          ),
        ),
      );
      return;
    }
    setState(() {
      _questionIndex++;
      _selectedOptionIndex = null;
    });
  }
}
