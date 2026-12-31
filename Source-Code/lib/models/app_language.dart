/// Supported interface and learning companion languages in Askora.
enum AppLanguage {
  english('en', 'English', 'English'),
  tamil('ta', 'Tamil', 'தமிழ்');

  const AppLanguage(this.code, this.englishName, this.nativeName);

  final String code;
  final String englishName;
  final String nativeName;

  static AppLanguage fromCode(String? code) {
    return code == 'ta' ? AppLanguage.tamil : AppLanguage.english;
  }
}
