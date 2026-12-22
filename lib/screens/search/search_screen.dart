part of '../../main.dart';

class SearchScreen extends StatefulWidget {
  const SearchScreen({super.key});
  @override
  State<SearchScreen> createState() => _SearchScreenState();
}

class _SearchScreenState extends State<SearchScreen> {
  final c = Get.find<SearchControllerX>();
  final input = TextEditingController();
  String filter = 'All';
  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Column(
        children: [
          Padding(
            padding: const EdgeInsets.fromLTRB(20, 18, 20, 10),
            child: Row(
              children: [
                const Expanded(
                  child: Text(
                    'Search',
                    style: TextStyle(fontWeight: FontWeight.w700, fontSize: 25),
                  ),
                ),
                IconButton(
                  onPressed: () => Get.toNamed('/products'),
                  icon: const Icon(Icons.tune_rounded, color: pink),
                ),
              ],
            ),
          ),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 20),
            child: TextField(
              controller: input,
              onChanged: c.search,
              decoration: _dec('Dishes, cuisines or restaurants', Icons.search)
                  .copyWith(
                    suffixIcon: IconButton(
                      onPressed: () {
                        input.clear();
                        c.search('');
                      },
                      icon: const Icon(Icons.close),
                    ),
                  ),
            ),
          ),
          const SizedBox(height: 12),
          SizedBox(
            height: 40,
            child: ListView(
              scrollDirection: Axis.horizontal,
              padding: const EdgeInsets.symmetric(horizontal: 20),
              children: categories
                  .map(
                    (x) => Padding(
                      padding: const EdgeInsets.only(right: 7),
                      child: ChoiceChip(
                        label: Text(x),
                        selected: filter == x,
                        selectedColor: pink.withValues(alpha: .15),
                        onSelected: (_) => setState(() => filter = x),
                      ),
                    ),
                  )
                  .toList(),
            ),
          ),
          Expanded(
            child: Obx(() {
              final q = c.query.value.toLowerCase();
              final result = foods
                  .where(
                    (f) =>
                        (filter == 'All' || f.category == filter) &&
                        (q.isEmpty ||
                            '${f.name} ${f.restaurant} ${f.category}'
                                .toLowerCase()
                                .contains(q)),
                  )
                  .toList();
              if (q.isEmpty && result.isNotEmpty) {
                return ListView(
                  padding: const EdgeInsets.all(20),
                  children: [
                    if (c.history.isNotEmpty) ...[
                      const Text(
                        'RECENT SEARCHES',
                        style: TextStyle(
                          fontSize: 11,
                          letterSpacing: 1,
                          color: muted,
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                      const SizedBox(height: 10),
                      ...c.history.map(
                        (h) => ListTile(
                          contentPadding: EdgeInsets.zero,
                          leading: const Icon(Icons.history, color: muted),
                          title: Text(h),
                          trailing: IconButton(
                            onPressed: () => c.history.remove(h),
                            icon: const Icon(Icons.close, size: 18),
                          ),
                          onTap: () {
                            input.text = h;
                            c.search(h);
                          },
                        ),
                      ),
                    ],
                    const SizedBox(height: 16),
                    const Text(
                      'Popular right now',
                      style: TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                    const SizedBox(height: 12),
                    ...result.take(6).map((f) => _searchRow(f)),
                  ],
                );
              }
              if (result.isEmpty) {
                return const Center(
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Icon(Icons.search_off, size: 55, color: pink),
                      SizedBox(height: 12),
                      Text(
                        'Nothing tasty found',
                        style: TextStyle(fontWeight: FontWeight.w700),
                      ),
                      Text(
                        'Try another dish or category.',
                        style: TextStyle(color: muted),
                      ),
                    ],
                  ),
                );
              }
              return ListView(
                padding: const EdgeInsets.all(20),
                children: result.map(_searchRow).toList(),
              );
            }),
          ),
        ],
      ),
    );
  }
}

Widget _searchRow(Food f) => ListTile(
  contentPadding: const EdgeInsets.symmetric(vertical: 3),
  onTap: () => Get.toNamed('/detail', arguments: f),
  leading: ClipRRect(
    borderRadius: BorderRadius.circular(12),
    child: CachedNetworkImage(
      imageUrl: photo(f.image),
      width: 58,
      height: 58,
      fit: BoxFit.cover,
    ),
  ),
  title: Text(
    f.name,
    style: const TextStyle(fontSize: 13, fontWeight: FontWeight.w600),
  ),
  subtitle: Text(
    '${f.restaurant} · ★ ${f.rating}',
    style: const TextStyle(fontSize: 11, color: muted),
  ),
  trailing: Text(
    '\$${f.price.toStringAsFixed(2)}',
    style: const TextStyle(color: pink, fontWeight: FontWeight.w700),
  ),
);
