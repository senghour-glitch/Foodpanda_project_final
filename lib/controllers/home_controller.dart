part of '../main.dart';

class HomeController extends GetxController {
  final repository = FoodRepository(FoodProvider());
  List<Food> get recommended => repository.getFoods();
  List<Restaurant> get nearby => repository.getRestaurants();
  List<String> get categories => repository.getCategories();
}
