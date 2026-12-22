part of '../main.dart';

class SearchControllerX extends GetxController {
  final query = ''.obs;
  final history = <String>[].obs;
  void search(String q) {
    query.value = q;
    if (q.trim().isNotEmpty && !history.contains(q.trim())) {
      history.insert(0, q.trim());
    }
  }
}
