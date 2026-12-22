part of '../../main.dart';

class ProfileScreen extends StatelessWidget {
  const ProfileScreen({super.key});
  @override
  Widget build(BuildContext context) {
    final p = Get.find<ProfileController>();
    final fav = Get.find<FavoriteController>();
    return SafeArea(
      child: Obx(
        () => ListView(
          padding: const EdgeInsets.all(20),
          children: [
            Row(
              children: [
                const Expanded(
                  child: Text(
                    'Profile',
                    style: TextStyle(fontWeight: FontWeight.w700, fontSize: 25),
                  ),
                ),
                IconButton(
                  onPressed: () => Get.toNamed('/settings'),
                  icon: const Icon(Icons.settings_outlined),
                ),
              ],
            ),
            const SizedBox(height: 22),
            Container(
              padding: const EdgeInsets.all(18),
              decoration: BoxDecoration(
                color: pink.withValues(alpha: .08),
                borderRadius: BorderRadius.circular(20),
              ),
              child: Row(
                children: [
                  const CircleAvatar(
                    radius: 32,
                    backgroundColor: pink,
                    child: Icon(Icons.person, color: Colors.white, size: 34),
                  ),
                  const SizedBox(width: 13),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          p.name.value,
                          style: const TextStyle(
                            fontWeight: FontWeight.w700,
                            fontSize: 17,
                          ),
                        ),
                        Text(
                          p.email.value,
                          style: const TextStyle(color: muted, fontSize: 12),
                        ),
                      ],
                    ),
                  ),
                  IconButton(
                    onPressed: () => _editProfile(context, p),
                    icon: const Icon(Icons.edit_outlined, color: pink),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 23),
            const Text(
              'YOUR ACCOUNT',
              style: TextStyle(
                fontSize: 11,
                letterSpacing: 1,
                color: muted,
                fontWeight: FontWeight.w700,
              ),
            ),
            const SizedBox(height: 8),
            _profileLink(
              Icons.receipt_long_outlined,
              'My orders',
              'Track your delicious deliveries',
              () => Get.toNamed('/orders'),
            ),
            _profileLink(
              Icons.favorite_border,
              'Favourites',
              '${fav.ids.length} saved dishes',
              () => Get.toNamed('/products'),
            ),
            _profileLink(
              Icons.location_on_outlined,
              'Saved addresses',
              'Home · 24 Orchard Street',
              () => Get.snackbar(
                'Addresses',
                'Address management will be available with an account backend.',
              ),
            ),
            _profileLink(
              Icons.settings_outlined,
              'Settings',
              'Theme and preferences',
              () => Get.toNamed('/settings'),
            ),
            const SizedBox(height: 20),
            OutlinedButton.icon(
              onPressed: () => Get.offAllNamed('/login'),
              icon: const Icon(Icons.logout, color: pink),
              label: const Text('Log out', style: TextStyle(color: pink)),
              style: OutlinedButton.styleFrom(
                minimumSize: const Size.fromHeight(50),
                side: BorderSide(color: pink.withValues(alpha: .3)),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(14),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

Widget _profileLink(
  IconData icon,
  String title,
  String subtitle,
  VoidCallback tap,
) => ListTile(
  onTap: tap,
  contentPadding: const EdgeInsets.symmetric(vertical: 3),
  leading: Container(
    width: 43,
    height: 43,
    decoration: BoxDecoration(
      color: pink.withValues(alpha: .08),
      borderRadius: BorderRadius.circular(14),
    ),
    child: Icon(icon, color: pink),
  ),
  title: Text(
    title,
    style: const TextStyle(fontWeight: FontWeight.w600, fontSize: 13),
  ),
  subtitle: Text(subtitle, style: const TextStyle(color: muted, fontSize: 10)),
  trailing: const Icon(Icons.chevron_right, color: muted),
);
void _editProfile(BuildContext context, ProfileController p) {
  final c = TextEditingController(text: p.name.value);
  Get.dialog(
    AlertDialog(
      title: const Text('Edit profile'),
      content: TextField(
        controller: c,
        decoration: _dec('Your name', Icons.person_outline),
      ),
      actions: [
        TextButton(onPressed: Get.back, child: const Text('Cancel')),
        ElevatedButton(
          onPressed: () {
            if (c.text.trim().isNotEmpty) p.name.value = c.text.trim();
            Get.back();
          },
          child: const Text('Save'),
        ),
      ],
    ),
  );
}
