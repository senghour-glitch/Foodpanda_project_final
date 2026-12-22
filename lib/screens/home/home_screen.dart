part of '../../main.dart';

class MainShell extends StatefulWidget {
  const MainShell({super.key});
  @override
  State<MainShell> createState() => _MainShellState();
}

class _MainShellState extends State<MainShell> {
  int tab = 0;
  final pages = const [
    HomeScreen(),
    SearchScreen(),
    CartScreen(),
    ProfileScreen(),
  ];
  @override
  Widget build(BuildContext context) => Scaffold(
    body: IndexedStack(index: tab, children: pages),
    bottomNavigationBar: Obx(() {
      final count = Get.find<CartController>().count;
      return NavigationBar(
        height: 68,
        selectedIndex: tab,
        onDestinationSelected: (v) => setState(() => tab = v),
        indicatorColor: pink.withValues(alpha: .12),
        destinations: [
          const NavigationDestination(
            icon: Icon(Icons.home_outlined),
            selectedIcon: Icon(Icons.home_rounded, color: pink),
            label: 'Home',
          ),
          const NavigationDestination(
            icon: Icon(Icons.search),
            selectedIcon: Icon(Icons.search, color: pink),
            label: 'Search',
          ),
          NavigationDestination(
            icon: Badge(
              isLabelVisible: count > 0,
              label: Text('$count'),
              child: const Icon(Icons.shopping_bag_outlined),
            ),
            selectedIcon: Badge(
              isLabelVisible: count > 0,
              label: Text('$count'),
              child: const Icon(Icons.shopping_bag, color: pink),
            ),
            label: 'Bag',
          ),
          const NavigationDestination(
            icon: Icon(Icons.person_outline),
            selectedIcon: Icon(Icons.person, color: pink),
            label: 'Profile',
          ),
        ],
      );
    }),
  );
}

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});
  @override
  Widget build(BuildContext context) => SafeArea(
    child: CustomScrollView(
      slivers: [
        SliverToBoxAdapter(
          child: Padding(
            padding: const EdgeInsets.fromLTRB(20, 16, 20, 0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    const Icon(Icons.location_on, color: pink),
                    const SizedBox(width: 6),
                    const Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          'DELIVERING TO',
                          style: TextStyle(
                            color: muted,
                            fontSize: 10,
                            letterSpacing: 1,
                          ),
                        ),
                        Text(
                          'Home · 24 Orchard Street',
                          style: TextStyle(fontWeight: FontWeight.w600),
                        ),
                      ],
                    ),
                    const Spacer(),
                    IconButton(
                      onPressed: () => Get.toNamed('/orders'),
                      icon: const Badge(
                        smallSize: 8,
                        child: Icon(Icons.notifications_none_rounded),
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 17),
                const Text(
                  'Hungry, Alex?',
                  style: TextStyle(fontSize: 26, fontWeight: FontWeight.w700),
                ),
                const Text(
                  'Your favourites are just around the corner.',
                  style: TextStyle(color: muted, fontSize: 13),
                ),
                const SizedBox(height: 19),
                GestureDetector(
                  onTap: () => Get.toNamed('/products'),
                  child: Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 15,
                      vertical: 14,
                    ),
                    decoration: BoxDecoration(
                      color: Get.isDarkMode ? Colors.white10 : Colors.white,
                      borderRadius: BorderRadius.circular(16),
                    ),
                    child: const Row(
                      children: [
                        Icon(Icons.search, color: muted),
                        SizedBox(width: 10),
                        Text(
                          'What are you craving today?',
                          style: TextStyle(color: muted),
                        ),
                        Spacer(),
                        Icon(Icons.tune_rounded, color: pink),
                      ],
                    ),
                  ),
                ),
                const SizedBox(height: 19),
                const PromoBanner(),
                const SizedBox(height: 23),
                _heading(
                  'What are you craving?',
                  'See all',
                  () => Get.toNamed('/products'),
                ),
                const SizedBox(height: 13),
                SizedBox(
                  height: 90,
                  child: ListView.separated(
                    scrollDirection: Axis.horizontal,
                    itemCount: categories.length,
                    separatorBuilder: (_, _) => const SizedBox(width: 11),
                    itemBuilder: (_, i) => CategoryChip(
                      label: categories[i],
                      icon: [
                        Icons.grid_view,
                        Icons.lunch_dining,
                        Icons.local_pizza,
                        Icons.ramen_dining,
                        Icons.set_meal,
                        Icons.eco,
                        Icons.cake,
                        Icons.local_cafe,
                      ][i],
                    ),
                  ),
                ),
                const SizedBox(height: 24),
                _heading(
                  'Popular near you',
                  'All restaurants',
                  () => Get.toNamed('/restaurant'),
                ),
                const SizedBox(height: 13),
              ],
            ),
          ),
        ),
        SliverToBoxAdapter(
          child: SizedBox(
            height: 236,
            child: ListView.separated(
              padding: const EdgeInsets.symmetric(horizontal: 20),
              scrollDirection: Axis.horizontal,
              itemCount: restaurants.length,
              separatorBuilder: (_, _) => const SizedBox(width: 13),
              itemBuilder: (_, i) => RestaurantCard(restaurant: restaurants[i]),
            ),
          ),
        ),
        SliverToBoxAdapter(
          child: Padding(
            padding: const EdgeInsets.fromLTRB(20, 25, 20, 12),
            child: _heading(
              'Picked for you',
              'View menu',
              () => Get.toNamed('/products'),
            ),
          ),
        ),
        SliverPadding(
          padding: const EdgeInsets.fromLTRB(20, 0, 20, 22),
          sliver: SliverGrid(
            delegate: SliverChildBuilderDelegate(
              (_, i) => FoodCard(food: foods[i]),
              childCount: 6,
            ),
            gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
              crossAxisCount: 2,
              mainAxisSpacing: 14,
              crossAxisSpacing: 12,
              childAspectRatio: .70,
            ),
          ),
        ),
      ],
    ),
  );
}
