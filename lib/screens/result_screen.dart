import 'package:flutter/material.dart';

import '../data/score_storage.dart';
import '../models/question_model.dart';

class ResultScreen extends StatefulWidget {
  final Map<String, dynamic> result;

  const ResultScreen({super.key, required this.result});

  @override
  State<ResultScreen> createState() => _ResultScreenState();
}

class _ResultScreenState extends State<ResultScreen> {
  static const Color primaryColor = Color(0xFF5425A8);

  int highestScore = 0;
  bool isSaving = true;

  String get category => widget.result['category'] as String;
  int get score => widget.result['score'] as int;
  int get correctCount => widget.result['correctCount'] as int;
  int get incorrectCount => widget.result['incorrectCount'] as int;
  int get totalQuestions => widget.result['totalQuestions'] as int;
  double get percentage => widget.result['percentage'] as double;

  List<Question> get questions =>
      List<Question>.from(widget.result['questions'] as List);

  List<int?> get selectedAnswers =>
      List<int?>.from(widget.result['selectedAnswers'] as List);

  @override
  void initState() {
    super.initState();
    _saveAndLoadScore();
  }

  Future<void> _saveAndLoadScore() async {
    await ScoreStorage.saveHighScore(category, score);

    final bestScore = await ScoreStorage.getHighScore(category);

    if (!mounted) return;

    setState(() {
      highestScore = bestScore;
      isSaving = false;
    });
  }

  String get performanceMessage {
    if (percentage >= 90) {
      return 'Excellent work! You are a quiz champion!';
    } else if (percentage >= 70) {
      return 'Great job! Keep learning!';
    } else if (percentage >= 50) {
      return 'Good effort! You can improve further.';
    } else {
      return 'Keep practising. Every attempt makes you better!';
    }
  }

  // Navigate to the home screen and clear previous screens.
  void _goHome() {
    Navigator.of(context).pushNamedAndRemoveUntil('/', (route) => false);
  }

  // Restart the quiz for the same category.
  void _restartQuiz() {
    Navigator.of(context).pushNamedAndRemoveUntil(
      '/instructions',
      (route) => false,
      arguments: category,
    );
  }

  void _showAnswerReview() {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      showDragHandle: true,
      builder: (context) {
        return SafeArea(
          child: SizedBox(
            height: MediaQuery.of(context).size.height * 0.78,
            child: Column(
              children: [
                const Padding(
                  padding: EdgeInsets.all(16),
                  child: Text(
                    'Answer Review',
                    style: TextStyle(fontSize: 21, fontWeight: FontWeight.bold),
                  ),
                ),
                Expanded(
                  child: ListView.builder(
                    padding: const EdgeInsets.all(16),
                    itemCount: questions.length,
                    itemBuilder: (context, index) {
                      final question = questions[index];
                      final selected = selectedAnswers[index];

                      final isCorrect =
                          selected != null &&
                          selected + 1 == question.correctAnswer;

                      return Card(
                        margin: const EdgeInsets.only(bottom: 14),
                        child: Padding(
                          padding: const EdgeInsets.all(14),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                'Question ${index + 1}',
                                style: const TextStyle(
                                  fontWeight: FontWeight.bold,
                                  color: primaryColor,
                                ),
                              ),
                              const SizedBox(height: 8),
                              Text(
                                question.question,
                                style: const TextStyle(
                                  fontWeight: FontWeight.w600,
                                ),
                              ),
                              const SizedBox(height: 10),
                              Text(
                                'Your answer: ${selected == null ? 'Not answered' : question.options[selected]}',
                              ),
                              const SizedBox(height: 5),
                              Text(
                                'Correct answer: ${question.options[question.correctAnswer - 1]}',
                                style: const TextStyle(
                                  color: Colors.green,
                                  fontWeight: FontWeight.w600,
                                ),
                              ),
                              const SizedBox(height: 8),
                              Text(
                                isCorrect ? 'Correct' : 'Incorrect',
                                style: TextStyle(
                                  color: isCorrect ? Colors.green : Colors.red,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                              const Divider(height: 20),
                              Text(
                                'Explanation: ${question.explanation}',
                                style: const TextStyle(height: 1.4),
                              ),
                            ],
                          ),
                        ),
                      );
                    },
                  ),
                ),
              ],
            ),
          ),
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Quiz Results'),
        automaticallyImplyLeading: false,
      ),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(20),
          child: Column(
            children: [
              const SizedBox(height: 10),

              const Icon(Icons.emoji_events, size: 85, color: Colors.amber),

              const SizedBox(height: 12),

              const Text(
                'Quiz Completed!',
                style: TextStyle(fontSize: 27, fontWeight: FontWeight.bold),
              ),

              const SizedBox(height: 8),

              Text(
                category,
                style: const TextStyle(
                  color: primaryColor,
                  fontSize: 17,
                  fontWeight: FontWeight.w600,
                ),
              ),

              const SizedBox(height: 24),

              Container(
                width: double.infinity,
                padding: const EdgeInsets.all(22),
                decoration: BoxDecoration(
                  color: primaryColor.withValues(alpha: 0.08),
                  borderRadius: BorderRadius.circular(20),
                ),
                child: Column(
                  children: [
                    const Text('Your Score', style: TextStyle(fontSize: 17)),
                    const SizedBox(height: 8),
                    Text(
                      '$score / $totalQuestions',
                      style: const TextStyle(
                        fontSize: 38,
                        fontWeight: FontWeight.bold,
                        color: primaryColor,
                      ),
                    ),
                    const SizedBox(height: 8),
                    Text(
                      '${percentage.toStringAsFixed(1)}%',
                      style: const TextStyle(
                        fontSize: 23,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ],
                ),
              ),

              const SizedBox(height: 22),

              Row(
                children: [
                  Expanded(
                    child: _ResultCard(
                      title: 'Correct',
                      value: correctCount.toString(),
                      color: Colors.green,
                      icon: Icons.check_circle,
                    ),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: _ResultCard(
                      title: 'Incorrect',
                      value: incorrectCount.toString(),
                      color: Colors.red,
                      icon: Icons.cancel,
                    ),
                  ),
                ],
              ),

              const SizedBox(height: 15),

              Card(
                child: ListTile(
                  leading: const Icon(
                    Icons.workspace_premium,
                    color: Colors.amber,
                    size: 32,
                  ),
                  title: const Text('Highest Score'),
                  trailing: isSaving
                      ? const SizedBox(
                          width: 20,
                          height: 20,
                          child: CircularProgressIndicator(strokeWidth: 2),
                        )
                      : Text(
                          '$highestScore / $totalQuestions',
                          style: const TextStyle(
                            fontWeight: FontWeight.bold,
                            fontSize: 17,
                          ),
                        ),
                ),
              ),

              const SizedBox(height: 18),

              Text(
                performanceMessage,
                textAlign: TextAlign.center,
                style: const TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.w600,
                ),
              ),

              const SizedBox(height: 22),

              SizedBox(
                width: double.infinity,
                child: OutlinedButton.icon(
                  onPressed: _showAnswerReview,
                  icon: const Icon(Icons.lightbulb_outline),
                  label: const Text('Review Answers & Explanations'),
                ),
              ),

              const SizedBox(height: 12),

              SizedBox(
                width: double.infinity,
                height: 50,
                child: ElevatedButton.icon(
                  onPressed: _restartQuiz,
                  icon: const Icon(Icons.refresh),
                  label: const Text('Try Again'),
                ),
              ),

              const SizedBox(height: 10),

              SizedBox(
                width: double.infinity,
                height: 50,
                child: TextButton.icon(
                  onPressed: _goHome,
                  icon: const Icon(Icons.home),
                  label: const Text('Back to Home'),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _ResultCard extends StatelessWidget {
  final String title;
  final String value;
  final Color color;
  final IconData icon;

  const _ResultCard({
    required this.title,
    required this.value,
    required this.color,
    required this.icon,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            Icon(icon, color: color, size: 30),
            const SizedBox(height: 8),
            Text(
              value,
              style: TextStyle(
                color: color,
                fontSize: 25,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 4),
            Text(title),
          ],
        ),
      ),
    );
  }
}
