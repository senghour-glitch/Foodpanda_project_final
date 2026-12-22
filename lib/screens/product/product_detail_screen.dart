part of '../../main.dart';

class ProductDetailScreen extends StatelessWidget {
  const ProductDetailScreen({super.key, required this.food});
  final Food food;
  @override
  Widget build(BuildContext context) {
    final cart = Get.find<CartController>();
    final fav = Get.find<FavoriteController>();
    return Scaffold(
      body: CustomScrollView(
        slivers: [
          SliverAppBar(
            leading: IconButton(
              onPressed: Get.back,
              icon: const CircleAvatar(
                backgroundColor: Colors.white,
                child: Icon(Icons.arrow_back, color: ink),
              ),
            ),
            actions: [
              Obx(
                () => IconButton(
                  onPressed: () => fav.toggle(food),
                  icon: CircleAvatar(
                    backgroundColor: Colors.white,
                    child: Icon(
                      fav.has(food) ? Icons.favorite : Icons.favorite_border,
                      color: pink,
                    ),
                  ),
                ),
              ),
            ],
            expandedHeight: 300,
            pinned: true,
            flexibleSpace: FlexibleSpaceBar(
              background: CachedNetworkImage(
                imageUrl: photo(food.image),
                fit: BoxFit.cover,
                errorWidget: (_, _, _) => Container(color: pink),
              ),
            ),
          ),
          SliverToBoxAdapter(
            child: Padding(
              padding: const EdgeInsets.all(22),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    food.restaurant.toUpperCase(),
                    style: const TextStyle(
                      color: pink,
                      letterSpacing: 1.2,
                      fontSize: 11,
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                  const SizedBox(height: 5),
                  Text(
                    food.name,
                    style: const TextStyle(
                      fontSize: 25,
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                  const SizedBox(height: 8),
                  Row(
                    children: [
                      const Icon(
                        Icons.star,
                        color: Color(0xFFFFB020),
                        size: 18,
                      ),
                      Text(
                        ' ${food.rating}  ·  25–35 min  ·  Popular choice',
                        style: const TextStyle(color: muted, fontSize: 12),
                      ),
                    ],
                  ),
                  const SizedBox(height: 17),
                  Text(
                    food.description,
                    style: const TextStyle(color: muted, height: 1.6),
                  ),
                  const SizedBox(height: 24),
                  Row(
                    children: [
                      Text(
                        '\$${food.price.toStringAsFixed(2)}',
                        style: const TextStyle(
                          fontSize: 23,
                          fontWeight: FontWeight.w700,
                          color: pink,
                        ),
                      ),
                      const Spacer(),
                      SizedBox(
                        width: 180,
                        child: _primary(
                          'Add to bag  ·  \$${food.price.toStringAsFixed(2)}',
                          () => cart.add(food),
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
