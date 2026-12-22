part of '../../main.dart';

class RestaurantScreen extends StatelessWidget {
  const RestaurantScreen({super.key});
  @override
  Widget build(BuildContext context) {
    final selected = Get.arguments is Restaurant
        ? Get.arguments as Restaurant
        : null;
    return Scaffold(
      appBar: AppBar(title: const Text('Restaurants')),
      body: ListView(
        padding: const EdgeInsets.all(18),
        children: [
          if (selected != null) RestaurantHero(r: selected),
          const Text(
            'Good food, close by',
            style: TextStyle(fontSize: 20, fontWeight: FontWeight.w700),
          ),
          const SizedBox(height: 13),
          ...restaurants.map(
            (r) => Padding(
              padding: const EdgeInsets.only(bottom: 12),
              child: _restaurantRow(r),
            ),
          ),
        ],
      ),
    );
  }
}

class RestaurantHero extends StatelessWidget {
  const RestaurantHero({super.key, required this.r});
  final Restaurant r;
  @override
  Widget build(BuildContext context) => Padding(
    padding: const EdgeInsets.only(bottom: 22),
    child: Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        ClipRRect(
          borderRadius: BorderRadius.circular(18),
          child: CachedNetworkImage(
            imageUrl: photo(r.image),
            width: double.infinity,
            height: 190,
            fit: BoxFit.cover,
          ),
        ),
        const SizedBox(height: 12),
        Text(
          r.name,
          style: const TextStyle(fontSize: 24, fontWeight: FontWeight.w700),
        ),
        Text(
          '${r.cuisine}  ·  ★ ${r.rating}  ·  ${r.time}  ·  Delivery \$${r.fee.toStringAsFixed(2)}',
          style: const TextStyle(color: muted, fontSize: 12),
        ),
      ],
    ),
  );
}

Widget _restaurantRow(Restaurant r) => InkWell(
  onTap: () => Get.toNamed('/products', arguments: r.name),
  child: Row(
    children: [
      ClipRRect(
        borderRadius: BorderRadius.circular(14),
        child: CachedNetworkImage(
          imageUrl: photo(r.image),
          width: 94,
          height: 82,
          fit: BoxFit.cover,
        ),
      ),
      const SizedBox(width: 12),
      Expanded(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(r.name, style: const TextStyle(fontWeight: FontWeight.w700)),
            Text(r.cuisine, style: const TextStyle(color: muted, fontSize: 11)),
            const SizedBox(height: 4),
            Text(
              '★ ${r.rating}  ·  ${r.time}  ·  \$${r.fee.toStringAsFixed(2)} delivery',
              style: const TextStyle(fontSize: 10, color: muted),
            ),
          ],
        ),
      ),
      const Icon(Icons.chevron_right, color: muted),
    ],
  ),
);
