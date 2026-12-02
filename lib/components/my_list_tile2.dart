
import 'package:flutter/material.dart';

class MenuTile extends StatelessWidget {
  final IconData icon;
  final String title;
  final VoidCallback onTap;
  final bool showDivider;

  const MenuTile({
    super.key,
    required this.icon,
    required this.title,
    required this.onTap,
    this.showDivider = true,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        ListTile(
          leading: Icon(
            icon,
            color: const Color(0xFF0F766E),
          ),
          title: Text(
            title,
            style: const TextStyle(
              fontWeight: FontWeight.w500,
              color: Color(0xFF171717),
              fontSize: 14,
            ),
          ),
          trailing: const Icon(
            Icons.chevron_right,
            color: Color(0xFF999999),
          ),
          onTap: onTap,
        ),

        if (showDivider)
          const Divider(
            height: 1,
            thickness: 0.7,
            color: Color(0xFFE0E0E0),
            indent: 16,
            endIndent: 16,
          ),
      ],
    );
  }
}
