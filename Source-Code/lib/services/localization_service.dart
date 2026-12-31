import '../models/models.dart';

/// Offline English and Tamil string dictionary for interface labels and
/// bilingual learning content companions.
abstract final class LocalizationService {
  static const Map<String, Map<AppLanguage, String>> _strings = {
    'tab_home': {AppLanguage.english: 'Home', AppLanguage.tamil: 'முகப்பு'},
    'tab_learn': {AppLanguage.english: 'Learn', AppLanguage.tamil: 'கற்றல்'},
    'tab_practice': {
      AppLanguage.english: 'Practice',
      AppLanguage.tamil: 'பயிற்சி',
    },
    'tab_progress': {
      AppLanguage.english: 'Progress',
      AppLanguage.tamil: 'முன்னேற்றம்',
    },
    'tab_profile': {
      AppLanguage.english: 'Profile',
      AppLanguage.tamil: 'சுயவிவரம்',
    },
    'language_settings': {
      AppLanguage.english: 'Language Settings',
      AppLanguage.tamil: 'மொழி அமைப்புகள்',
    },
    'language_hint': {
      AppLanguage.english:
          'Choose English or Tamil for interface labels and learning notes.',
      AppLanguage.tamil:
          'இடைமுகப் பெயர்கள் மற்றும் கற்றல் குறிப்புகளுக்கு ஆங்கிலம் அல்லது தமிழைத் தேர்ந்தெடுக்கவும்.',
    },
    'theme_settings': {
      AppLanguage.english: 'Theme Settings',
      AppLanguage.tamil: 'தீம் அமைப்புகள்',
    },
    'app_info': {
      AppLanguage.english: 'App Information',
      AppLanguage.tamil: 'பயன்பாட்டு தகவல்',
    },
    'account_data': {
      AppLanguage.english: 'Account & Data',
      AppLanguage.tamil: 'கணக்கு மற்றும் தரவு',
    },
    'reset_progress': {
      AppLanguage.english: 'Reset Learning Progress',
      AppLanguage.tamil: 'கற்றல் முன்னேற்றத்தை மீட்டமை',
    },
    'sign_out': {
      AppLanguage.english: 'Sign Out',
      AppLanguage.tamil: 'வெளியேறு',
    },
    'exit_guest': {
      AppLanguage.english: 'Exit Guest Session',
      AppLanguage.tamil: 'விருந்தினர் அமர்விலிருந்து வெளியேறு',
    },
    'learn_banner_title': {
      AppLanguage.english: 'English Learning Categories',
      AppLanguage.tamil: 'ஆங்கிலக் கற்றல் பிரிவுகள்',
    },
    'offline_ready': {
      AppLanguage.english: 'Offline ready',
      AppLanguage.tamil: 'ஆஃப்லைனில் தயார்',
    },
  };

  static const Map<String, ({String titleTa, String noteTa})> _categoryTamil = {
    'grammar': (
      titleTa: 'இலக்கண அடிப்படைகள்',
      noteTa: 'வாக்கிய அமைப்பு, காலங்கள் மற்றும் அடிப்படை விதிகளைக் கற்றுக்கொள்ளுங்கள்.',
    ),
    'vocabulary': (
      titleTa: 'சொற்களஞ்சிய மேம்பாடு',
      noteTa: 'அன்றாடப் பயன்பாட்டு சொற்கள் மற்றும் இணைச் சொற்களை அறிந்துகொள்ளுங்கள்.',
    ),
    'speaking': (
      titleTa: 'பேச்சு & உச்சரிப்பு',
      noteTa: 'தெளிவான உச்சரிப்பு மற்றும் இயல்பான வேகத்தில் பேச பயிற்சி செய்யுங்கள்.',
    ),
    'listening': (
      titleTa: 'கேட்டல் திறன்',
      noteTa: 'முக்கிய கருத்துக்களையும் தொனியையும் கவனமாகப் புரிந்துகொள்ளுங்கள்.',
    ),
    'reading': (
      titleTa: 'வாசிப்புத் திறன்',
      noteTa: 'கட்டுரைகளின் மையக்கருத்தை வேகமாகவும் சுருக்கமாகவும் அறியுங்கள்.',
    ),
    'writing': (
      titleTa: 'எழுத்து & மின்னஞ்சல்',
      noteTa: 'தெளிவான பத்திகள் மற்றும் மரியாதையான மின்னஞ்சல்களை எழுதுங்கள்.',
    ),
    'idioms': (
      titleTa: 'மரபுத்தொடர்கள்',
      noteTa: 'இயல்பான ஆங்கில உரையாடலில் பயன்படும் சொற்றொடர்களைக் கற்கலாம்.',
    ),
    'workplace': (
      titleTa: 'பணியிடம் & நேர்காணல்',
      noteTa: 'சுய அறிமுகம், கூட்டங்கள் மற்றும் நேர்காணல்களுக்கு தயாராகுங்கள்.',
    ),
  };

  static String tr(AppLanguage language, String key) {
    return _strings[key]?[language] ?? _strings[key]?[AppLanguage.english] ?? key;
  }

  static ({String titleTa, String noteTa})? categoryTamilFor(String categoryId) {
    return _categoryTamil[categoryId];
  }
}
