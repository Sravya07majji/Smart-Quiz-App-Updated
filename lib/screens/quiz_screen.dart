import 'dart:async';

import 'package:flutter/material.dart';

import '../data/questions.dart';
import '../models/question_model.dart';

class QuizScreen extends StatefulWidget {
  final String category;

  const QuizScreen({super.key, required this.category});

  @override
  State<QuizScreen> createState() => _QuizScreenState();
}

class _QuizScreenState extends State<QuizScreen> {
  late List<Question> questions;

  List<int?> selectedAnswers = [];

  int currentQuestionIndex = 0;
  int timeRemaining = 30;

  Timer? timer;
  bool quizFinished = false;

  static const Color primaryColor = Color(0xFF5425A8);

  @override
  void initState() {
    super.initState();

    questions = List<Question>.from(getQuestions(widget.category))..shuffle();

    selectedAnswers = List<int?>.filled(questions.length, null);

    _startTimer();
  }

  void _startTimer() {
    timer?.cancel();

    setState(() {
      timeRemaining = 30;
    });

    timer = Timer.periodic(const Duration(seconds: 1), (timer) {
      if (!mounted || quizFinished) {
        timer.cancel();
        return;
      }

      if (timeRemaining > 1) {
        setState(() {
          timeRemaining--;
        });
      } else {
        timer.cancel();

        setState(() {
          timeRemaining = 0;
        });

        Future.delayed(const Duration(milliseconds: 700), () {
          if (mounted && !quizFinished) {
            _goNext();
          }
        });
      }
    });
  }

  void _selectAnswer(int index) {
    if (selectedAnswers[currentQuestionIndex] != null || quizFinished) {
      return;
    }

    setState(() {
      selectedAnswers[currentQuestionIndex] = index;
    });
  }

  void _goNext() {
    if (quizFinished) return;

    if (currentQuestionIndex < questions.length - 1) {
      setState(() {
        currentQuestionIndex++;
      });

      _startTimer();
    } else {
      _finishQuiz();
    }
  }

  void _goPrevious() {
    if (currentQuestionIndex > 0 && !quizFinished) {
      setState(() {
        currentQuestionIndex--;
      });

      _startTimer();
    }
  }

  void _finishQuiz() {
    if (quizFinished) return;

    quizFinished = true;
    timer?.cancel();

    int correctCount = 0;

    for (int i = 0; i < questions.length; i++) {
      if (selectedAnswers[i] != null &&
          selectedAnswers[i]! + 1 == questions[i].correctAnswer) {
        correctCount++;
      }
    }

    final incorrectCount = questions.length - correctCount;
    final percentage = questions.isEmpty
        ? 0.0
        : (correctCount / questions.length) * 100;

    Navigator.pushReplacementNamed(
      context,
      '/result',
      arguments: {
        'category': widget.category,
        'questions': questions,
        'selectedAnswers': selectedAnswers,
        'score': correctCount,
        'correctCount': correctCount,
        'incorrectCount': incorrectCount,
        'totalQuestions': questions.length,
        'percentage': percentage,
      },
    );
  }

  Color _getOptionColor(int index, Question question) {
    final selected = selectedAnswers[currentQuestionIndex];

    if (selected == null) {
      return Theme.of(context).cardColor;
    }

    if (index + 1 == question.correctAnswer) {
      return Colors.green.withValues(alpha: 0.15);
    }

    if (index == selected) {
      return Colors.red.withValues(alpha: 0.15);
    }

    return Theme.of(context).cardColor;
  }

  Color _getOptionBorderColor(int index, Question question) {
    final selected = selectedAnswers[currentQuestionIndex];

    if (selected == null) {
      return Colors.grey.withValues(alpha: 0.35);
    }

    if (index + 1 == question.correctAnswer) {
      return Colors.green;
    }

    if (index == selected) {
      return Colors.red;
    }

    return Colors.grey.withValues(alpha: 0.35);
  }

  @override
  void dispose() {
    timer?.cancel();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    if (questions.isEmpty) {
      return Scaffold(
        appBar: AppBar(title: const Text('Quiz')),
        body: const Center(child: Text('No questions available.')),
      );
    }

    final question = questions[currentQuestionIndex];
    final selected = selectedAnswers[currentQuestionIndex];
    final hasAnswered = selected != null;

    return Scaffold(
      appBar: AppBar(title: Text(widget.category), centerTitle: true),
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(18),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    'Question ${currentQuestionIndex + 1}/${questions.length}',
                    style: const TextStyle(
                      fontWeight: FontWeight.bold,
                      fontSize: 16,
                    ),
                  ),
                  Row(
                    children: [
                      const Icon(Icons.timer, color: primaryColor),
                      const SizedBox(width: 6),
                      Text(
                        '$timeRemaining sec',
                        style: TextStyle(
                          fontWeight: FontWeight.bold,
                          fontSize: 16,
                          color: timeRemaining <= 10
                              ? Colors.red
                              : primaryColor,
                        ),
                      ),
                    ],
                  ),
                ],
              ),

              const SizedBox(height: 14),

              LinearProgressIndicator(
                value: (currentQuestionIndex + 1) / questions.length,
                minHeight: 7,
                backgroundColor: Colors.grey.withValues(alpha: 0.2),
                color: primaryColor,
                borderRadius: BorderRadius.circular(10),
              ),

              const SizedBox(height: 28),

              Text(
                question.question,
                style: const TextStyle(
                  fontSize: 21,
                  fontWeight: FontWeight.bold,
                  height: 1.4,
                ),
              ),

              const SizedBox(height: 22),

              Expanded(
                child: ListView.builder(
                  itemCount: question.options.length,
                  itemBuilder: (context, index) {
                    final isCorrect = index + 1 == question.correctAnswer;
                    final isSelected = selected == index;

                    return GestureDetector(
                      onTap: () => _selectAnswer(index),
                      child: Container(
                        margin: const EdgeInsets.only(bottom: 13),
                        padding: const EdgeInsets.all(16),
                        decoration: BoxDecoration(
                          color: _getOptionColor(index, question),
                          borderRadius: BorderRadius.circular(14),
                          border: Border.all(
                            color: _getOptionBorderColor(index, question),
                            width: 1.5,
                          ),
                        ),
                        child: Row(
                          children: [
                            CircleAvatar(
                              radius: 15,
                              backgroundColor:
                                  isSelected || (hasAnswered && isCorrect)
                                  ? (isCorrect ? Colors.green : Colors.red)
                                  : primaryColor.withValues(alpha: 0.12),
                              child: Text(
                                String.fromCharCode(65 + index),
                                style: TextStyle(
                                  color:
                                      isSelected || (hasAnswered && isCorrect)
                                      ? Colors.white
                                      : primaryColor,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                            ),
                            const SizedBox(width: 13),
                            Expanded(
                              child: Text(
                                question.options[index],
                                style: const TextStyle(
                                  fontSize: 15,
                                  fontWeight: FontWeight.w500,
                                ),
                              ),
                            ),
                            if (hasAnswered && isCorrect)
                              const Icon(
                                Icons.check_circle,
                                color: Colors.green,
                              )
                            else if (isSelected)
                              const Icon(Icons.cancel, color: Colors.red),
                          ],
                        ),
                      ),
                    );
                  },
                ),
              ),

              if (hasAnswered) ...[
                Container(
                  width: double.infinity,
                  padding: const EdgeInsets.all(14),
                  margin: const EdgeInsets.only(bottom: 14),
                  decoration: BoxDecoration(
                    color: Colors.green.withValues(alpha: 0.10),
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        selected + 1 == question.correctAnswer
                            ? 'Correct Answer!'
                            : 'Correct answer: ${question.options[question.correctAnswer - 1]}',
                        style: const TextStyle(
                          fontWeight: FontWeight.bold,
                          color: Colors.green,
                        ),
                      ),
                      const SizedBox(height: 7),
                      Text(
                        question.explanation,
                        style: const TextStyle(height: 1.4),
                      ),
                    ],
                  ),
                ),
              ],

              Row(
                children: [
                  Expanded(
                    child: OutlinedButton(
                      onPressed: currentQuestionIndex == 0 ? null : _goPrevious,
                      child: const Text('Previous'),
                    ),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: ElevatedButton(
                      onPressed: _goNext,
                      child: Text(
                        currentQuestionIndex == questions.length - 1
                            ? 'Finish'
                            : 'Next',
                      ),
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}
