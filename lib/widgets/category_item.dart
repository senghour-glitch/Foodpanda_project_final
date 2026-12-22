part of '../main.dart';

Widget _heading(String title, String action, VoidCallback tap) => Row(
  children: [
    Expanded(
      child: Text(
        title,
        style: const TextStyle(fontSize: 18, fontWeight: FontWeight.w700),
      ),
    ),
    TextButton(
      onPressed: tap,
      child: Text(action, style: const TextStyle(color: pink, fontSize: 12)),
    ),
  ],
);

class PromoBanner extends StatefulWidget {
  const PromoBanner({super.key});
  @override
  State<PromoBanner> createState() => _PromoBannerState();
}

class _PromoBannerState extends State<PromoBanner> {
  final page = PageController();
  int index = 0;
  @override
  Widget build(BuildContext context) => SizedBox(
    height: 155,
    child: Stack(
      children: [
        PageView(
          controller: page,
          onPageChanged: (v) => setState(() => index = v),
          children: [
            _promo(
              'A little treat\nfor your table',
              'Enjoy 20% off your first order',
              'photo-1565299624946-b28f40a0ae38',
            ),
            _promo(
              'Good food,\nbright days',
              'Free delivery on selected favourites',
              'photo-1547592180-85f173990554',
            ),
            _promo(
              'Make tonight\ndelicious',
              'Discover something new today',
              'photo-1569718212165-3a8278d5f624',
            ),
          ],
        ),
        Positioned(
          bottom: 12,
          left: 16,
          child: Row(
            children: List.generate(
              3,
              (i) => AnimatedContainer(
                duration: const Duration(milliseconds: 250),
                margin: const EdgeInsets.only(right: 4),
                width: i == index ? 18 : 6,
                height: 6,
                decoration: BoxDecoration(
                  color: i == index ? Colors.white : Colors.white60,
                  borderRadius: BorderRadius.circular(4),
                ),
              ),
            ),
          ),
        ),
      ],
    ),
  );
}

Widget _promo(String title, String sub, String id) => ClipRRect(
  borderRadius: BorderRadius.circular(20),
  child: Stack(
    fit: StackFit.expand,
    children: [
      CachedNetworkImage(
        imageUrl: photo(id),
        fit: BoxFit.cover,
        placeholder: (_, _) => Container(color: const Color(0xFFF7D8E5)),
        errorWidget: (_, _, _) => Container(color: pink),
      ),
      Container(
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            colors: [Color(0xCC21121D), Color(0x00151116)],
            begin: Alignment.centerLeft,
            end: Alignment.centerRight,
          ),
        ),
      ),
      Padding(
        padding: const EdgeInsets.all(18),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text(
              title,
              style: const TextStyle(
                color: Colors.white,
                fontSize: 21,
                height: 1.18,
                fontWeight: FontWeight.w700,
              ),
            ),
            const SizedBox(height: 7),
            Text(
              sub,
              style: const TextStyle(color: Colors.white, fontSize: 11),
            ),
            const SizedBox(height: 9),
            const Text(
              'ORDER NOW  →',
              style: TextStyle(
                color: Colors.white,
                fontWeight: FontWeight.w700,
                fontSize: 10,
              ),
            ),
          ],
        ),
      ),
    ],
  ),
);

class CategoryChip extends StatelessWidget {
  const CategoryChip({super.key, required this.label, required this.icon});
  final String label;
  final IconData icon;
  @override
  Widget build(BuildContext context) => GestureDetector(
    onTap: () => Get.toNamed('/products', arguments: label),
    child: SizedBox(
      width: 68,
      child: Column(
        children: [
          Container(
            width: 58,
            height: 58,
            decoration: BoxDecoration(
              color: Get.isDarkMode ? Colors.white10 : Colors.white,
              borderRadius: BorderRadius.circular(19),
            ),
            child: Icon(icon, color: pink, size: 26),
          ),
          const SizedBox(height: 6),
          Text(
            label,
            style: const TextStyle(fontSize: 10, color: muted),
            overflow: TextOverflow.ellipsis,
          ),
        ],
      ),
    ),
  );
}
