part of '../main.dart';

InputDecoration _dec(String label, IconData icon) => InputDecoration(
  labelText: label,
  prefixIcon: Icon(icon, color: muted),
  filled: true,
  fillColor: Get.isDarkMode ? Colors.white10 : Colors.white,
  border: OutlineInputBorder(
    borderRadius: BorderRadius.circular(16),
    borderSide: BorderSide.none,
  ),
);
Widget _primary(String label, VoidCallback onTap) => SizedBox(
  width: double.infinity,
  height: 54,
  child: ElevatedButton(
    onPressed: onTap,
    style: ElevatedButton.styleFrom(
      backgroundColor: pink,
      foregroundColor: Colors.white,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
    ),
    child: Text(
      label,
      style: const TextStyle(fontSize: 15, fontWeight: FontWeight.w700),
    ),
  ),
);
