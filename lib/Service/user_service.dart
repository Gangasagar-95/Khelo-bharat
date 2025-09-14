import 'package:shared_preferences/shared_preferences.dart';
import 'package:techtitans/Model/athlete_login_model.dart';
import 'dart:convert';


class UserService {
  static const String _userKey = 'logged_in_user';
  static UserModel? _currentUser;

  // Get current logged-in user
  static UserModel? get currentUser => _currentUser;

  // Check if user is logged in
  static bool get isLoggedIn => _currentUser != null;

  // Save user data after login
  static Future<void> saveUser(UserModel user) async {
    try {
      final prefs = await SharedPreferences.getInstance();
      final userJson = json.encode(user.toMap());
      await prefs.setString(_userKey, userJson);
      _currentUser = user;
    } catch (e) {
      print('Error saving user: $e');
    }
  }

  // Load user data on app start
  static Future<UserModel?> loadUser() async {
    try {
      final prefs = await SharedPreferences.getInstance();
      final userJson = prefs.getString(_userKey);

      if (userJson != null) {
        final userMap = json.decode(userJson) as Map<String, dynamic>;
        _currentUser = UserModel.fromMap(userMap);
        return _currentUser;
      }
    } catch (e) {
      print('Error loading user: $e');
    }
    return null;
  }

  // Update user data
  static Future<void> updateUser(UserModel updatedUser) async {
    await saveUser(updatedUser);
  }

  // Logout user
  static Future<void> logout() async {
    try {
      final prefs = await SharedPreferences.getInstance();
      await prefs.remove(_userKey);
      _currentUser = null;
    } catch (e) {
      print('Error logging out: $e');
    }
  }

  // Update user score
  static Future<void> updateScore(int newScore) async {
    if (_currentUser != null) {
      final updatedUser = _currentUser!.copyWith(
        totalScore: newScore,
        gamesPlayed: _currentUser!.gamesPlayed + 1,
      );
      await updateUser(updatedUser);
    }
  }

  // Add achievement
  static Future<void> addAchievement(String achievement) async {
    if (_currentUser != null) {
      final currentAchievements = List<String>.from(_currentUser!.achievements);
      if (!currentAchievements.contains(achievement)) {
        currentAchievements.add(achievement);
        final updatedUser = _currentUser!.copyWith(
          achievements: currentAchievements,
        );
        await updateUser(updatedUser);
      }
    }
  }
}