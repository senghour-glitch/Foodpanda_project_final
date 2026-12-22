part of '../main.dart';

class CartController extends GetxController {
  final items = <Food, int>{}.obs;
  int get count => items.values.fold(0, (a, b) => a + b);
  double get subtotal =>
      items.entries.fold(0, (a, e) => a + e.key.price * e.value);
  void add(Food f) {
    items[f] = (items[f] ?? 0) + 1;
    Get.snackbar(
      'Added to your bag',
      f.name,
      snackPosition: SnackPosition.BOTTOM,
      margin: const EdgeInsets.all(14),
      duration: const Duration(seconds: 1),
    );
  }

  void change(Food f, int delta) {
    final n = (items[f] ?? 0) + delta;
    if (n <= 0) {
      items.remove(f);
    } else {
      items[f] = n;
    }
  }

  void clear() => items.clear();
}

class FavoriteController extends GetxController {
  final ids = <String>{}.obs;
  bool has(Food f) => ids.contains(f.name);
  void toggle(Food f) => has(f) ? ids.remove(f.name) : ids.add(f.name);
}
