import 'package:flutter/material.dart';

import '../data/questions.dart';
import '../widgets/category_card.dart';

class HomeScreen extends StatelessWidget {
  final bool isDarkMode;
  final VoidCallback onToggleTheme;

  const HomeScreen({
    super.key,
    required this.isDarkMode,
    required this.onToggleTheme,
  });

  IconData getCategoryIcon(String category) {
    switch (category) {
      case 'Technology':
        return Icons.computer;
      case 'Science':
        return Icons.science;
      case 'Mathematics':
        return Icons.calculate;
      case 'General Knowledge':
        return Icons.public;
      case 'History':
        return Icons.history_edu;
      case 'Sports':
        return Icons.sports_cricket;
      default:
        return Icons.quiz;
    }
  }

  Color getCategoryColor(String category) {
    switch (category) {
      case 'Technology':
        return Colors.blue;
      case 'Science':
        return Colors.green;
      case 'Mathematics':
        return Colors.orange;
      case 'General Knowledge':
        return Colors.purple;
      case 'History':
        return Colors.brown;
      case 'Sports':
        return Colors.red;
      default:
        return Colors.deepPurple;
    }
  }

  void openCategory(BuildContext context, String category) {
    Navigator.pushNamed(context, '/instructions', arguments: category);
  }

  void openPage(BuildContext context, String route) {
    Navigator.pushNamed(context, route);
  }

  @override
  Widget build(BuildContext context) {
    final categories = quizCategories;

    return Scaffold(
      appBar: AppBar(
        title: const Text(
          'Smart Quiz',
          style: TextStyle(fontWeight: FontWeight.bold),
        ),
        actions: [
          IconButton(
            tooltip: isDarkMode ? 'Light Mode' : 'Dark Mode',
            onPressed: onToggleTheme,
            icon: Icon(isDarkMode ? Icons.light_mode : Icons.dark_mode),
          ),
          IconButton(
            tooltip: 'Profile',
            onPressed: () => openPage(context, '/profile'),
            icon: const Icon(Icons.account_circle_outlined),
          ),
          const SizedBox(width: 8),
        ],
      ),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(18),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Container(
                width: double.infinity,
                padding: const EdgeInsets.all(22),
                decoration: BoxDecoration(
                  gradient: const LinearGradient(
                    colors: [Color(0xFF5425A8), Color(0xFF8055CF)],
                  ),
                  borderRadius: BorderRadius.circular(22),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Text(
                      'Welcome to Smart Quiz!',
                      style: TextStyle(
                        color: Colors.white,
                        fontSize: 23,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    const SizedBox(height: 10),
                    const Text(
                      'Learn something new every day. '
                      'Challenge yourself and improve your knowledge!',
                      style: TextStyle(
                        color: Colors.white,
                        fontSize: 14,
                        height: 1.5,
                      ),
                    ),
                    const SizedBox(height: 18),
                    ElevatedButton.icon(
                      onPressed: () {
                        openPage(context, '/daily');
                      },
                      icon: const Icon(Icons.calendar_today),
                      label: const Text('Daily Challenge'),
                      style: ElevatedButton.styleFrom(
                        backgroundColor: Colors.white,
                        foregroundColor: const Color(0xFF5425A8),
                      ),
                    ),
                  ],
                ),
              ),

              const SizedBox(height: 25),

              const Text(
                'Explore Categories',
                style: TextStyle(fontSize: 21, fontWeight: FontWeight.bold),
              ),

              const SizedBox(height: 6),

              Text(
                'Choose a category and start your quiz.',
                style: TextStyle(
                  color: Theme.of(context).textTheme.bodySmall?.color,
                  fontSize: 14,
                ),
              ),

              const SizedBox(height: 16),

              GridView.builder(
                shrinkWrap: true,
                physics: const NeverScrollableScrollPhysics(),
                itemCount: categories.length,
                gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: 3,
                  crossAxisSpacing: 8,
                  mainAxisSpacing: 8,
                  childAspectRatio: 1.5,
                ),
                itemBuilder: (context, index) {
                  final category = categories[index];

                  return CategoryCard(
                    title: category,
                    subtitle: '${getQuestions(category).length} Questions',
                    icon: getCategoryIcon(category),
                    color: getCategoryColor(category),
                    onTap: () => openCategory(context, category),
                  );
                },
              ),

              const SizedBox(height: 25),

              const Text(
                'More Features',
                style: TextStyle(fontSize: 21, fontWeight: FontWeight.bold),
              ),

              const SizedBox(height: 12),

              _FeatureTile(
                icon: Icons.person_outline,
                title: 'My Profile',
                subtitle: 'View your quiz statistics',
                onTap: () => openPage(context, '/profile'),
              ),

              _FeatureTile(
                icon: Icons.leaderboard_outlined,
                title: 'Leaderboard',
                subtitle: 'Compare your scores with others',
                onTap: () => openPage(context, '/leaderboard'),
              ),

              _FeatureTile(
                icon: Icons.calendar_month_outlined,
                title: 'Daily Challenge',
                subtitle: 'Complete your daily quiz',
                onTap: () => openPage(context, '/daily'),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _FeatureTile extends StatelessWidget {
  final IconData icon;
  final String title;
  final String subtitle;
  final VoidCallback onTap;

  const _FeatureTile({
    required this.icon,
    required this.title,
    required this.subtitle,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: const EdgeInsets.only(bottom: 10),
      child: ListTile(
        leading: Icon(icon, color: const Color(0xFF5425A8), size: 28),
        title: Text(title, style: const TextStyle(fontWeight: FontWeight.bold)),
        subtitle: Text(subtitle),
        trailing: const Icon(Icons.arrow_forward_ios, size: 16),
        onTap: onTap,
      ),
    );
  }
}
