import 'package:flutter/material.dart';
import 'package:pas_flutter/components/my_list_tile2.dart';

class Profile extends StatelessWidget {
  const Profile({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF2F2F2),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          const SizedBox(height: 6),

          Padding(
            padding: const EdgeInsets.only(left: 8.0),
            child: const Text(
              'Profile',
              style: TextStyle(
                fontSize: 19,
                fontWeight: FontWeight.bold,
                color: Color(0xFF171717),
              ),
            ),
          ),
          const SizedBox(height: 10),
          Card(
            color: Colors.white,
            elevation: 0,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(20),
            ),
            child: Padding(
              padding: const EdgeInsets.all(20),
              child: Column(
                children: [
                  CircleAvatar(
                    radius: 45,
                    backgroundColor: const Color(0xFFE5E7EB),
                    child: Text(
                      'SH',
                      style: TextStyle(
                        fontSize: 30,
                        fontWeight: FontWeight.bold,
                        color: Color(0xFF0F766E),
                      ),
                    ),
                  ),

                  const SizedBox(height: 15),

                  const Text(
                    'Syadza Hasna R.',
                    style: TextStyle(
                      fontSize: 24,
                      fontWeight: FontWeight.bold,
                      color: Color(0xFF171717),
                    ),
                  ),

                  const SizedBox(height: 5),

                  const Text(
                    'XI PPLG 3 / 32',
                    style: TextStyle(fontSize: 17, color: Color(0xFF666666), fontWeight: FontWeight.w600),
                  ),

                  const SizedBox(height: 15),

                  const Divider(color: Color(0xFFE0E0E0)),

                  const SizedBox(height: 10),

                  const Text(
                    'A student who is passionate about technology, '
                    'creativity, and learning new things. '
                    'Interested in UI/UX design and application development.',
                    textAlign: TextAlign.center,
                    style: TextStyle(
                      fontSize: 15,
                      
                      color: Color(0xFF666666),
                    ),
                  ),
                ],
              ),
            ),
          ),

          const SizedBox(height: 24),

          // Support
          Padding(
            padding: const EdgeInsets.only(left: 8.0),
            child: const Text(
              'Support',
              style: TextStyle(
                fontSize: 19,
                fontWeight: FontWeight.bold,
                color: Color(0xFF171717),
              ),
            ),
          ),

          const SizedBox(height: 10),

          Card(
            color: Colors.white,
            elevation: 0,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(20),
            ),
            child: Column(
              children: [
                MenuTile(
                  icon: Icons.help_outline,
                  title: 'Help Centre',
                  onTap: () {},
                ),
                MenuTile(
                  icon: Icons.info_outline,
                  title: 'About Application',
                  onTap: () {},
                  showDivider: false,
                ),
              ],
            ),
          ),

          const SizedBox(height: 24),

          // Logout
          OutlinedButton.icon(
            onPressed: () {},
            icon: const Icon(Icons.logout),
            label: const Text('Log Out'),
            style: OutlinedButton.styleFrom(
              foregroundColor: const Color(0xFF666666),
              side: const BorderSide(color: Color(0xFFE0E0E0)),
              padding: const EdgeInsets.symmetric(vertical: 15),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(15),
              ),
            ),
          ),

          const SizedBox(height: 30),
        ],
      ),
    );
  }
}
