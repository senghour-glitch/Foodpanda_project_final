part of '../../main.dart';

class InitialBinding {
  static void install(SharedPreferences prefs) {
    Get.put(ThemeController(prefs), permanent: true);
    Get.put(CartController(), permanent: true);
    Get.put(FavoriteController(), permanent: true);
    Get.put(SearchControllerX(), permanent: true);
    Get.put(ProfileController(), permanent: true);
    Get.put(AuthController(), permanent: true);
    Get.put(HomeController(), permanent: true);
    Get.put(NavigationControllerX(), permanent: true);
  }
}
