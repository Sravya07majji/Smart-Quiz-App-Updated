import '../data/questions.dart';

class DailyChallengeService {
  static String getTodayCategory() {
    final today = DateTime.now();

    final dateKey = today.year * 10000 + today.month * 100 + today.day;

    final index = dateKey % quizCategories.length;

    return quizCategories[index];
  }

  static int getTodayQuestionCount() {
    return getQuestions(getTodayCategory()).length;
  }

  static String getTodayDate() {
    final today = DateTime.now();

    return '${today.day}/${today.month}/${today.year}';
  }
}
