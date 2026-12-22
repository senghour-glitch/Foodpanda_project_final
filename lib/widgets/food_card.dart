part of '../main.dart';

class FoodCard extends StatelessWidget {
  const FoodCard({super.key, required this.food});
  final Food food;
  @override
  Widget build(BuildContext context) {
    final fav = Get.find<FavoriteController>();
    final cart = Get.find<CartController>();
    return GestureDetector(
      onTap: () => Get.toNamed('/detail', arguments: food),
      child: Container(
        decoration: BoxDecoration(
          color: Get.isDarkMode ? Colors.white10 : Colors.white,
          borderRadius: BorderRadius.circular(17),
        ),
        clipBehavior: Clip.antiAlias,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Stack(
              children: [
                CachedNetworkImage(
                  imageUrl: photo(food.image),
                  height: 115,
                  width: double.infinity,
                  fit: BoxFit.cover,
                  placeholder: (_, _) =>
                      Container(height: 115, color: Colors.black12),
                  errorWidget: (_, _, _) => Container(height: 115, color: pink),
                ),
                Positioned(
                  top: 7,
                  right: 7,
                  child: Obx(
                    () => InkWell(
                      onTap: () => fav.toggle(food),
                      child: CircleAvatar(
                        radius: 16,
                        backgroundColor: Colors.white,
                        child: Icon(
                          fav.has(food)
                              ? Icons.favorite
                              : Icons.favorite_border,
                          size: 17,
                          color: pink,
                        ),
                      ),
                    ),
                  ),
                ),
                Positioned(
                  left: 8,
                  top: 8,
                  child: Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 6,
                      vertical: 3,
                    ),
                    decoration: BoxDecoration(
                      color: pink,
                      borderRadius: BorderRadius.circular(6),
                    ),
                    child: const Text(
                      'POPULAR',
                      style: TextStyle(
                        color: Colors.white,
                        fontSize: 8,
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                  ),
                ),
              ],
            ),
            Padding(
              padding: const EdgeInsets.fromLTRB(10, 8, 8, 8),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    food.name,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: const TextStyle(
                      fontWeight: FontWeight.w700,
                      fontSize: 12,
                    ),
                  ),
                  Text(
                    food.restaurant,
                    style: const TextStyle(color: muted, fontSize: 9),
                  ),
                  const SizedBox(height: 6),
                  Row(
                    children: [
                      Text(
                        '\$${food.price.toStringAsFixed(2)}',
                        style: const TextStyle(
                          fontSize: 12,
                          fontWeight: FontWeight.w700,
                          color: pink,
                        ),
                      ),
                      const Spacer(),
                      const Icon(
                        Icons.star,
                        size: 13,
                        color: Color(0xFFFFB020),
                      ),
                      Text(
                        ' ${food.rating}',
                        style: const TextStyle(fontSize: 10),
                      ),
                      InkWell(
                        onTap: () => cart.add(food),
                        child: const Padding(
                          padding: EdgeInsets.only(left: 7),
                          child: Icon(Icons.add_circle, color: pink, size: 24),
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
