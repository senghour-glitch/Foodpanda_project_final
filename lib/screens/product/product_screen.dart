part of '../../main.dart';

class ProductScreen extends StatefulWidget {
  const ProductScreen({super.key});
  @override
  State<ProductScreen> createState() => _ProductScreenState();
}

class _ProductScreenState extends State<ProductScreen> {
  String category = 'All';
  @override
  Widget build(BuildContext context) {
    final rest = Get.arguments is String ? Get.arguments as String : null;
    final items = foods
        .where(
          (f) =>
              (category == 'All' || f.category == category) &&
              (rest == null || f.restaurant == rest),
        )
        .toList();
    return Scaffold(
      appBar: AppBar(
        title: Text(rest ?? 'Explore food'),
        actions: [
          IconButton(
            onPressed: () => Get.toNamed('/home'),
            icon: const Icon(Icons.search),
          ),
        ],
      ),
      body: Column(
        children: [
          SizedBox(
            height: 43,
            child: ListView(
              scrollDirection: Axis.horizontal,
              padding: const EdgeInsets.symmetric(horizontal: 16),
              children: categories
                  .map(
                    (x) => Padding(
                      padding: const EdgeInsets.only(right: 7),
                      child: ChoiceChip(
                        label: Text(x),
                        selected: category == x,
                        selectedColor: pink.withValues(alpha: .15),
                        onSelected: (_) => setState(() => category = x),
                      ),
                    ),
                  )
                  .toList(),
            ),
          ),
          Expanded(
            child: items.isEmpty
                ? const Center(child: Text('No dishes found'))
                : GridView.builder(
                    padding: const EdgeInsets.all(16),
                    itemCount: items.length,
                    gridDelegate:
                        const SliverGridDelegateWithFixedCrossAxisCount(
                          crossAxisCount: 2,
                          crossAxisSpacing: 12,
                          mainAxisSpacing: 13,
                          childAspectRatio: .70,
                        ),
                    itemBuilder: (_, i) => FoodCard(food: items[i]),
                  ),
          ),
        ],
      ),
    );
  }
}
