import 'package:flutter/material.dart';

import '../data/questions.dart';

class InstructionsScreen extends StatelessWidget {
  final String category;

  const InstructionsScreen({super.key, required this.category});

  @override
  Widget build(BuildContext context) {
    final totalQuestions = getQuestions(category).length;

    return Scaffold(
      appBar: AppBar(title: const Text('Quiz Instructions')),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(22),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Center(
                child: Icon(Icons.quiz, size: 75, color: Color(0xFF5425A8)),
              ),
              const SizedBox(height: 20),
              Center(
                child: Text(
                  category,
                  style: const TextStyle(
                    fontSize: 25,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
              const SizedBox(height: 25),
              const Text(
                'Before You Start',
                style: TextStyle(fontSize: 21, fontWeight: FontWeight.bold),
              ),
              const SizedBox(height: 15),
              _InstructionItem(
                icon: Icons.help_outline,
                text: 'You will get $totalQuestions questions.',
              ),
              _InstructionItem(
                icon: Icons.timer_outlined,
                text: 'You have 30 seconds to answer each question.',
              ),
              const _InstructionItem(
                icon: Icons.touch_app,
                text: 'Select one option for each question.',
              ),
              const _InstructionItem(
                icon: Icons.navigate_next,
                text: 'Use Previous and Next to navigate between questions.',
              ),
              const _InstructionItem(
                icon: Icons.lightbulb_outline,
                text: 'Read the explanation after answering a question.',
              ),
              const _InstructionItem(
                icon: Icons.assessment_outlined,
                text: 'Your final score will appear on the result screen.',
              ),
              const SizedBox(height: 25),
              Container(
                width: double.infinity,
                padding: const EdgeInsets.all(16),
                decoration: BoxDecoration(
                  color: const Color(0xFF5425A8).withValues(alpha: 0.08),
                  borderRadius: BorderRadius.circular(14),
                ),
                child: const Text(
                  'Good luck! Stay focused and do your best.',
                  textAlign: TextAlign.center,
                  style: TextStyle(fontWeight: FontWeight.w600, fontSize: 15),
                ),
              ),
              const SizedBox(height: 25),
              SizedBox(
                width: double.infinity,
                height: 52,
                child: ElevatedButton(
                  onPressed: () {
                    Navigator.pushNamed(context, '/quiz', arguments: category);
                  },
                  child: const Text(
                    'Start Quiz',
                    style: TextStyle(fontSize: 17),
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

class _InstructionItem extends StatelessWidget {
  final IconData icon;
  final String text;

  const _InstructionItem({required this.icon, required this.text});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 10),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const SizedBox(width: 3),
          Icon(icon, color: const Color(0xFF5425A8), size: 23),
          const SizedBox(width: 14),
          Expanded(
            child: Text(
              text,
              style: const TextStyle(fontSize: 15, height: 1.4),
            ),
          ),
        ],
      ),
    );
  }
}
