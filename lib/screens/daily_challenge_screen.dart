import 'package:flutter/material.dart';

import '../services/daily_challenge_service.dart';
import '../data/questions.dart';

class DailyChallengeScreen extends StatelessWidget {
  const DailyChallengeScreen({super.key});

  static const Color primaryColor = Color(0xFF5425A8);

  @override
  Widget build(BuildContext context) {
    final category = DailyChallengeService.getTodayCategory();
    final questionCount = getQuestions(category).length;
    final date = DailyChallengeService.getTodayDate();

    return Scaffold(
      appBar: AppBar(title: const Text('Daily Challenge')),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(22),
          child: Column(
            children: [
              const SizedBox(height: 20),

              const Icon(Icons.calendar_month, size: 90, color: primaryColor),

              const SizedBox(height: 20),

              const Text(
                'Your Daily Quiz!',
                style: TextStyle(fontSize: 27, fontWeight: FontWeight.bold),
              ),

              const SizedBox(height: 8),

              Text(
                date,
                style: TextStyle(
                  color: Theme.of(context).textTheme.bodySmall?.color,
                  fontSize: 15,
                ),
              ),

              const SizedBox(height: 30),

              Container(
                width: double.infinity,
                padding: const EdgeInsets.all(22),
                decoration: BoxDecoration(
                  gradient: const LinearGradient(
                    colors: [Color(0xFF5425A8), Color(0xFF8055CF)],
                  ),
                  borderRadius: BorderRadius.circular(20),
                ),
                child: const Column(
                  children: [
                    Icon(Icons.emoji_events, color: Colors.amber, size: 55),
                    SizedBox(height: 12),
                    Text(
                      'Challenge Yourself',
                      style: TextStyle(
                        color: Colors.white,
                        fontSize: 22,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    SizedBox(height: 8),
                    Text(
                      'Take today’s quiz and improve your knowledge '
                      'one day at a time!',
                      textAlign: TextAlign.center,
                      style: TextStyle(
                        color: Colors.white,
                        fontSize: 14,
                        height: 1.5,
                      ),
                    ),
                  ],
                ),
              ),

              const SizedBox(height: 25),

              Card(
                child: Column(
                  children: [
                    ListTile(
                      leading: const Icon(Icons.category, color: primaryColor),
                      title: const Text('Today’s Category'),
                      subtitle: Text(
                        category,
                        style: const TextStyle(fontWeight: FontWeight.bold),
                      ),
                    ),
                    const Divider(height: 1),
                    ListTile(
                      leading: const Icon(Icons.quiz, color: primaryColor),
                      title: const Text('Total Questions'),
                      subtitle: Text('$questionCount Questions'),
                    ),
                    const Divider(height: 1),
                    const ListTile(
                      leading: Icon(Icons.timer, color: primaryColor),
                      title: Text('Time Limit'),
                      subtitle: Text('30 seconds per question'),
                    ),
                  ],
                ),
              ),

              const SizedBox(height: 25),

              SizedBox(
                width: double.infinity,
                height: 52,
                child: ElevatedButton.icon(
                  onPressed: () {
                    Navigator.pushNamed(
                      context,
                      '/instructions',
                      arguments: category,
                    );
                  },
                  icon: const Icon(Icons.play_arrow),
                  label: const Text(
                    'Start Daily Challenge',
                    style: TextStyle(fontSize: 16),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
