part of '../../main.dart';

class SettingsScreen extends StatelessWidget {
  const SettingsScreen({super.key});
  @override
  Widget build(BuildContext context) {
    final t = Get.find<ThemeController>();
    return Scaffold(
      appBar: AppBar(title: const Text('Settings')),
      body: Obx(
        () => ListView(
          padding: const EdgeInsets.all(18),
          children: [
            const Text(
              'PREFERENCES',
              style: TextStyle(
                color: muted,
                letterSpacing: 1,
                fontWeight: FontWeight.w700,
                fontSize: 11,
              ),
            ),
            const SizedBox(height: 10),
            SwitchListTile(
              contentPadding: const EdgeInsets.symmetric(horizontal: 3),
              secondary: const Icon(Icons.dark_mode_outlined, color: pink),
              title: const Text('Dark theme'),
              subtitle: const Text(
                'Easy on the eyes, day or night',
                style: TextStyle(fontSize: 11),
              ),
              value: t.dark.value,
              activeThumbColor: pink,
              onChanged: t.toggle,
            ),
            ListTile(
              contentPadding: const EdgeInsets.symmetric(horizontal: 3),
              leading: const Icon(Icons.notifications_outlined, color: pink),
              title: const Text('Notifications'),
              subtitle: const Text(
                'Order updates and offers',
                style: TextStyle(fontSize: 11),
              ),
              trailing: Switch(
                value: true,
                activeThumbColor: pink,
                onChanged: (_) => Get.snackbar(
                  'Notifications',
                  'Notification preferences are saved on your device.',
                ),
              ),
            ),
            ListTile(
              contentPadding: const EdgeInsets.symmetric(horizontal: 3),
              leading: const Icon(Icons.language, color: pink),
              title: const Text('Language'),
              subtitle: const Text('English', style: TextStyle(fontSize: 11)),
              trailing: const Icon(Icons.chevron_right, color: muted),
              onTap: () =>
                  Get.snackbar('Language', 'English is currently selected.'),
            ),
            const Divider(height: 30),
            const Text(
              'ABOUT',
              style: TextStyle(
                color: muted,
                letterSpacing: 1,
                fontWeight: FontWeight.w700,
                fontSize: 11,
              ),
            ),
            ListTile(
              leading: const Icon(Icons.info_outline, color: pink),
              title: const Text('About foodpanda'),
              trailing: const Icon(Icons.chevron_right, color: muted),
              onTap: () => Get.dialog(
                const AlertDialog(
                  title: Text('foodpanda'),
                  content: Text(
                    'Good food. Good mood.\nA food delivery experience made with care.',
                  ),
                ),
              ),
            ),
            ListTile(
              leading: const Icon(Icons.privacy_tip_outlined, color: pink),
              title: const Text('Privacy policy'),
              trailing: const Icon(Icons.chevron_right, color: muted),
              onTap: () => Get.snackbar(
                'Privacy',
                'Add your team privacy policy URL here.',
              ),
            ),
            const SizedBox(height: 20),
            Text(
              'foodpanda · made for good food days',
              textAlign: TextAlign.center,
              style: TextStyle(
                color: muted.withValues(alpha: .8),
                fontSize: 11,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
