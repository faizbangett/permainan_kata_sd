import 'package:shared_preferences/shared_preferences.dart';

class LevelManager {
  static const String _keyLevel1 = 'level1_completed';
  static const String _keyLevel2 = 'level2_completed';
  static const String _keyLevel3 = 'level3_completed';

  static Future<void> setLevelCompleted(int level, bool completed) async {
    final prefs = await SharedPreferences.getInstance();
    switch (level) {
      case 1:
        await prefs.setBool(_keyLevel1, completed);
        break;
      case 2:
        await prefs.setBool(_keyLevel2, completed);
        break;
      case 3:
        await prefs.setBool(_keyLevel3, completed);
        break;
    }
  }

  static Future<bool> isLevelCompleted(int level) async {
    final prefs = await SharedPreferences.getInstance();
    switch (level) {
      case 1:
        return prefs.getBool(_keyLevel1) ?? false;
      case 2:
        return prefs.getBool(_keyLevel2) ?? false;
      case 3:
        return prefs.getBool(_keyLevel3) ?? false;
      default:
        return false;
    }
  }
} 