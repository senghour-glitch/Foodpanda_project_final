part of '../main.dart';

class AuthController extends GetxController {
  final isSignedIn = false.obs;
  void signIn() {
    isSignedIn.value = true;
    Get.offAllNamed(AppRoutes.home);
  }

  void signOut() {
    isSignedIn.value = false;
    Get.offAllNamed(AppRoutes.login);
  }
}
