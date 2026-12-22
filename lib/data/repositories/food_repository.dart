part of '../../main.dart';

class FoodRepository {
  FoodRepository(this.provider);
  final FoodProvider provider;
  List<Food> getFoods() => provider.getFoods();
  List<Restaurant> getRestaurants() => provider.getRestaurants();
  List<String> getCategories() => provider.getCategories();
}
