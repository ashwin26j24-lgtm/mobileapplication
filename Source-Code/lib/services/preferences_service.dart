import 'package:shared_preferences/shared_preferences.dart';

/// Offline key-value preferences wrapper for Askora.
class PreferencesService {
  const PreferencesService();

  static const String _onboardingCompleteKey = 'askora_onboarding_complete';

  Future<bool> hasCompletedOnboarding() async {
    try {
      final prefs = await SharedPreferences.getInstance();
      return prefs.getBool(_onboardingCompleteKey) ?? false;
    } catch (_) {
      return false;
    }
  }

  Future<void> setOnboardingCompleted(bool value) async {
    try {
      final prefs = await SharedPreferences.getInstance();
      await prefs.setBool(_onboardingCompleteKey, value);
    } catch (_) {
      // Ignore storage errors when no platform plugin channel is active.
    }
  }
}
