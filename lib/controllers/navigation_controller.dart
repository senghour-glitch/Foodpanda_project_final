part of '../main.dart';

class NavigationControllerX extends GetxController {
  final selectedIndex = 0.obs;
  void select(int index) => selectedIndex.value = index;
}
