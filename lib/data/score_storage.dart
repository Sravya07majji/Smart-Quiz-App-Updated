import 'package:shared_preferences/shared_preferences.dart';

class ScoreStorage {
  static Future<void> saveHighScore(String category, int score) async {
    final prefs = await SharedPreferences.getInstance();

    final key = 'high_score_$category';
    final oldScore = prefs.getInt(key) ?? 0;

    if (score > oldScore) {
      await prefs.setInt(key, score);
    }
  }

  static Future<int> getHighScore(String category) async {
    final prefs = await SharedPreferences.getInstance();

    return prefs.getInt('high_score_$category') ?? 0;
  }

  static Future<Map<String, int>> getAllHighScores() async {
    final prefs = await SharedPreferences.getInstance();

    final Map<String, int> scores = {};

    for (final key in prefs.getKeys()) {
      if (key.startsWith('high_score_')) {
        final category = key.replaceFirst('high_score_', '');
        scores[category] = prefs.getInt(key) ?? 0;
      }
    }

    return scores;
  }
}
