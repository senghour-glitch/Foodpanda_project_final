part of '../../main.dart';

abstract final class AppPages {
  static final pages = <GetPage<dynamic>>[
    GetPage(name: AppRoutes.splash, page: () => const SplashScreen()),
    GetPage(
      name: AppRoutes.login,
      page: () => const AuthScreen(register: false),
    ),
    GetPage(
      name: AppRoutes.register,
      page: () => const AuthScreen(register: true),
    ),
    GetPage(name: AppRoutes.home, page: () => const MainShell()),
    GetPage(name: AppRoutes.restaurant, page: () => const RestaurantScreen()),
    GetPage(name: AppRoutes.products, page: () => const ProductScreen()),
    GetPage(
      name: AppRoutes.detail,
      page: () => ProductDetailScreen(food: Get.arguments as Food),
    ),
    GetPage(name: AppRoutes.orders, page: () => const OrdersScreen()),
    GetPage(name: AppRoutes.settings, page: () => const SettingsScreen()),
  ];
}

class FoodpandaApp extends StatelessWidget {
  const FoodpandaApp({super.key});
  @override
  Widget build(BuildContext context) => Obx(() {
    final dark = Get.find<ThemeController>().dark.value;
    return GetMaterialApp(
      title: 'foodpanda',
      debugShowCheckedModeBanner: false,
      themeMode: dark ? ThemeMode.dark : ThemeMode.light,
      theme: lightTheme,
      darkTheme: darkTheme,
      initialRoute: AppRoutes.splash,
      getPages: AppPages.pages,
      defaultTransition: Transition.cupertino,
    );
  });
}
