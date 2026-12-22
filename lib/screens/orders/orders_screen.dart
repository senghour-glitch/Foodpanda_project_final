part of '../../main.dart';

class OrdersScreen extends StatelessWidget {
  const OrdersScreen({super.key});
  @override
  Widget build(BuildContext context) => Scaffold(
    appBar: AppBar(title: const Text('Your orders')),
    body: ListView(
      padding: const EdgeInsets.all(18),
      children: [
        Container(
          padding: const EdgeInsets.all(16),
          decoration: BoxDecoration(
            color: pink.withValues(alpha: .08),
            borderRadius: BorderRadius.circular(18),
          ),
          child: Row(
            children: [
              const CircleAvatar(
                backgroundColor: pink,
                child: Icon(Icons.delivery_dining, color: Colors.white),
              ),
              const SizedBox(width: 13),
              const Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'Order on its way',
                      style: TextStyle(fontWeight: FontWeight.w700),
                    ),
                    Text(
                      'Your meal is being prepared · ETA 18 min',
                      style: TextStyle(color: muted, fontSize: 11),
                    ),
                  ],
                ),
              ),
              TextButton(
                onPressed: () => Get.snackbar(
                  'Order tracking',
                  'Live tracking starts after backend integration.',
                ),
                child: const Text('Track'),
              ),
            ],
          ),
        ),
        const SizedBox(height: 22),
        const Text(
          'PAST ORDERS',
          style: TextStyle(
            color: muted,
            letterSpacing: 1,
            fontWeight: FontWeight.w700,
            fontSize: 11,
          ),
        ),
        const SizedBox(height: 10),
        ...[
          'Burger District · Smash burger',
          'Crust & Co. · Margherita pizza',
          'Sora Sushi · Rainbow maki set',
        ].map(
          (x) => Card(
            child: ListTile(
              leading: const Icon(Icons.receipt_long, color: pink),
              title: Text(
                x,
                style: const TextStyle(
                  fontSize: 13,
                  fontWeight: FontWeight.w600,
                ),
              ),
              subtitle: const Text(
                'Delivered · Order complete',
                style: TextStyle(fontSize: 11),
              ),
              trailing: TextButton(
                onPressed: () => Get.snackbar(
                  'Added',
                  'Your previous order is ready to reorder.',
                ),
                child: const Text('Reorder'),
              ),
            ),
          ),
        ),
      ],
    ),
  );
}
