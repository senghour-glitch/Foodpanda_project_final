part of '../../main.dart';

class CartScreen extends StatelessWidget {
  const CartScreen({super.key});
  @override
  Widget build(BuildContext context) {
    final c = Get.find<CartController>();
    return SafeArea(
      child: Obx(() {
        if (c.items.isEmpty) {
          return _empty(
            'Your bag is waiting',
            'Add a little deliciousness to get started.',
            Icons.shopping_bag_outlined,
            'Explore food',
            () => Get.toNamed('/products'),
          );
        }
        const fee = 2.49;
        return Column(
          children: [
            Padding(
              padding: const EdgeInsets.fromLTRB(20, 18, 20, 8),
              child: Row(
                children: [
                  const Expanded(
                    child: Text(
                      'Your bag',
                      style: TextStyle(
                        fontSize: 25,
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                  ),
                  TextButton(
                    onPressed: c.clear,
                    child: const Text('Clear', style: TextStyle(color: pink)),
                  ),
                ],
              ),
            ),
            Expanded(
              child: ListView(
                padding: const EdgeInsets.symmetric(horizontal: 18),
                children: c.items.entries
                    .map((e) => _cartRow(c, e.key, e.value))
                    .toList(),
              ),
            ),
            Container(
              padding: const EdgeInsets.fromLTRB(20, 15, 20, 18),
              decoration: BoxDecoration(
                color: Get.isDarkMode ? Colors.white10 : Colors.white,
                borderRadius: const BorderRadius.vertical(
                  top: Radius.circular(22),
                ),
              ),
              child: Column(
                children: [
                  Row(
                    children: [
                      const Text('Subtotal', style: TextStyle(color: muted)),
                      const Spacer(),
                      Text('\$${c.subtotal.toStringAsFixed(2)}'),
                    ],
                  ),
                  const SizedBox(height: 8),
                  Row(
                    children: [
                      const Text('Delivery', style: TextStyle(color: muted)),
                      const Spacer(),
                      Text('\$${fee.toStringAsFixed(2)}'),
                    ],
                  ),
                  const Divider(height: 22),
                  Row(
                    children: [
                      const Text(
                        'Total',
                        style: TextStyle(
                          fontWeight: FontWeight.w700,
                          fontSize: 16,
                        ),
                      ),
                      const Spacer(),
                      Text(
                        '\$${(c.subtotal + fee).toStringAsFixed(2)}',
                        style: const TextStyle(
                          fontWeight: FontWeight.w700,
                          color: pink,
                          fontSize: 17,
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 13),
                  _primary(
                    'Continue to checkout',
                    () => Get.snackbar(
                      'Checkout',
                      'Checkout is ready for a payment backend.',
                    ),
                  ),
                ],
              ),
            ),
          ],
        );
      }),
    );
  }
}

Widget _cartRow(CartController c, Food f, int n) => Padding(
  padding: const EdgeInsets.only(bottom: 12),
  child: Container(
    padding: const EdgeInsets.all(10),
    decoration: BoxDecoration(
      color: Get.isDarkMode ? Colors.white10 : Colors.white,
      borderRadius: BorderRadius.circular(16),
    ),
    child: Row(
      children: [
        ClipRRect(
          borderRadius: BorderRadius.circular(11),
          child: CachedNetworkImage(
            imageUrl: photo(f.image),
            width: 68,
            height: 68,
            fit: BoxFit.cover,
          ),
        ),
        const SizedBox(width: 11),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                f.name,
                style: const TextStyle(
                  fontWeight: FontWeight.w700,
                  fontSize: 12,
                ),
              ),
              Text(
                f.restaurant,
                style: const TextStyle(color: muted, fontSize: 10),
              ),
              Text(
                '\$${(f.price * n).toStringAsFixed(2)}',
                style: const TextStyle(
                  color: pink,
                  fontWeight: FontWeight.w700,
                ),
              ),
            ],
          ),
        ),
        IconButton(
          onPressed: () => c.change(f, -1),
          icon: const Icon(Icons.remove_circle_outline, color: pink),
        ),
        Text('$n'),
        IconButton(
          onPressed: () => c.change(f, 1),
          icon: const Icon(Icons.add_circle, color: pink),
        ),
      ],
    ),
  ),
);
Widget _empty(
  String title,
  String desc,
  IconData icon,
  String action,
  VoidCallback tap,
) => Center(
  child: Padding(
    padding: const EdgeInsets.all(30),
    child: Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        Container(
          width: 110,
          height: 110,
          decoration: BoxDecoration(
            color: pink.withValues(alpha: .09),
            borderRadius: BorderRadius.circular(35),
          ),
          child: Icon(icon, color: pink, size: 52),
        ),
        const SizedBox(height: 18),
        Text(
          title,
          style: const TextStyle(fontSize: 19, fontWeight: FontWeight.w700),
        ),
        const SizedBox(height: 6),
        Text(
          desc,
          textAlign: TextAlign.center,
          style: const TextStyle(color: muted),
        ),
        const SizedBox(height: 22),
        SizedBox(width: 190, child: _primary(action, tap)),
      ],
    ),
  ),
);
