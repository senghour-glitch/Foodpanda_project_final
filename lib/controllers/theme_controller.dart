part of '../main.dart';

class ThemeController extends GetxController {
  ThemeController(this.prefs);
  final SharedPreferences prefs;
  final dark = false.obs;
  @override
  void onInit() {
    dark.value = prefs.getBool('darkTheme') ?? false;
    super.onInit();
  }

  void toggle(bool value) {
    dark.value = value;
    prefs.setBool('darkTheme', value);
    Get.changeThemeMode(value ? ThemeMode.dark : ThemeMode.light);
  }
}
