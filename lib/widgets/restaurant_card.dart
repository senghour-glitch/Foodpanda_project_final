part of '../main.dart';

class RestaurantCard extends StatelessWidget {
  const RestaurantCard({super.key, required this.restaurant});
  final Restaurant restaurant;
  @override
  Widget build(BuildContext context) => GestureDetector(
    onTap: () => Get.toNamed('/restaurant', arguments: restaurant),
    child: SizedBox(
      width: 255,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Stack(
            children: [
              ClipRRect(
                borderRadius: BorderRadius.circular(16),
                child: CachedNetworkImage(
                  imageUrl: photo(restaurant.image),
                  width: 255,
                  height: 142,
                  fit: BoxFit.cover,
                  placeholder: (_, _) =>
                      Container(height: 142, color: Colors.black12),
                  errorWidget: (_, _, _) => Container(height: 142, color: pink),
                ),
              ),
              Positioned(
                left: 10,
                top: 10,
                child: Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 9,
                    vertical: 5,
                  ),
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(8),
                  ),
                  child: Text(
                    restaurant.offer,
                    style: const TextStyle(
                      color: pink,
                      fontWeight: FontWeight.w700,
                      fontSize: 10,
                    ),
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 8),
          Text(
            restaurant.name,
            style: const TextStyle(fontWeight: FontWeight.w700, fontSize: 14),
          ),
          Text(
            '${restaurant.cuisine}  ·  ★ ${restaurant.rating}  ·  ${restaurant.time}',
            style: const TextStyle(color: muted, fontSize: 10),
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
          ),
        ],
      ),
    ),
  );
}
