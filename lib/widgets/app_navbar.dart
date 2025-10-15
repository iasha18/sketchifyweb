import 'package:flutter/material.dart';
import '../app_theme.dart';

class AppNavbar extends StatelessWidget implements PreferredSizeWidget {
  final String title;
  const AppNavbar({this.title = 'Sketchifyweb', super.key});

  @override
  Widget build(BuildContext context) {
    return AppBar(
      title: Text(title, style: const TextStyle(color: Colors.black87, fontWeight: FontWeight.bold)),
      backgroundColor: AppTheme.bg,
      elevation: 0,
      actions: [
        TextButton.icon(
          onPressed: () => Navigator.pushNamed(context, '/marketplace'),
          icon: const Icon(Icons.storefront_outlined, color: Colors.black54),
          label: const Text('Marketplace', style: TextStyle(color: Colors.black54)),
        ),
        IconButton(onPressed: () {}, icon: const Icon(Icons.person_outline, color: Colors.black54)),
        const SizedBox(width: 8),
      ],
    );
  }

  @override
  Size get preferredSize => const Size.fromHeight(64);
}
