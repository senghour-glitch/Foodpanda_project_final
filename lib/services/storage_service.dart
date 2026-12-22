part of '../main.dart';

class StorageService {
  StorageService(this.preferences);
  final SharedPreferences preferences;
  bool get isDarkTheme => preferences.getBool('darkTheme') ?? false;
  Future<void> saveDarkTheme(bool value) =>
      preferences.setBool('darkTheme', value);
}
