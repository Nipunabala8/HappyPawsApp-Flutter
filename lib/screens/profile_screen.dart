import 'package:flutter/material.dart';
import '../core/app_colors.dart';

class ProfileScreen extends StatelessWidget {
  const ProfileScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final bool isDark = Theme.of(context).brightness == Brightness.dark;

    return Scaffold(
      body: SingleChildScrollView(
        child: Column(
          children: [
            const SizedBox(height: 60),

            // 1. PROFILE HEADER
            _buildProfileHeader(isDark),

            const SizedBox(height: 30),

            // 2. STATS ROW (Orders, Reviews, Points)
            _buildStatsRow(isDark),

            const SizedBox(height: 30),

            // 3. MENU SECTIONS
            _buildMenuSection(
              context,
              title: "My Account",
              items: [
                _ProfileItem(Icons.person_outline, "Edit Profile", Colors.blue),
                _ProfileItem(Icons.shopping_bag_outlined, "Order History", Colors.orange),
                _ProfileItem(Icons.favorite_border, "My Wishlist", Colors.red),
                _ProfileItem(Icons.location_on_outlined, "Shipping Address", Colors.green),
              ],
            ),

            _buildMenuSection(
              context,
              title: "Preferences",
              items: [
                _ProfileItem(Icons.notifications_none_rounded, "Notifications", Colors.purple),
                _ProfileItem(Icons.dark_mode_outlined, "Dark Mode", Colors.grey),
                _ProfileItem(Icons.language_rounded, "Language", Colors.teal),
              ],
            ),

            // 4. LOGOUT BUTTON
            Padding(
              padding: const EdgeInsets.all(30),
              child: TextButton(
                onPressed: () => Navigator.pushNamed(context, '/login'),
                child: const Text(
                  "Log Out",
                  style: TextStyle(
                    color: Colors.red,
                    fontSize: 16,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
            ),
            const SizedBox(height: 50),
          ],
        ),
      ),
    );
  }

  // --- UI COMPONENTS ---

  Widget _buildProfileHeader(bool isDark) {
    return Column(
      children: [
        Stack(
          children: [
            const CircleAvatar(
              radius: 60,
              backgroundColor: Colors.grey,
              backgroundImage: AssetImage('assets/images/user.png'),
            ),
            Positioned(
              bottom: 0,
              right: 0,
              child: Container(
                padding: const EdgeInsets.all(8),
                decoration: const BoxDecoration(
                  color: AppColors.primary,
                  shape: BoxShape.circle,
                ),
                child: const Icon(Icons.camera_alt, color: Colors.white, size: 20),
              ),
            ),
          ],
        ),
        const SizedBox(height: 15),
        const Text(
          "Max's Human",
          style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
        ),
        const Text(
          "max_human@paws.com",
          style: TextStyle(color: Colors.grey, fontSize: 14),
        ),
      ],
    );
  }

  Widget _buildStatsRow(bool isDark) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceEvenly,
      children: [
        _statTile("12", "Orders"),
        _statTile("4", "Pets"),
        _statTile("850", "Points"),
      ],
    );
  }

  Widget _statTile(String value, String label) {
    return Column(
      children: [
        Text(value, style: const TextStyle(fontSize: 20, fontWeight: FontWeight.bold)),
        Text(label, style: const TextStyle(color: Colors.grey)),
      ],
    );
  }

  Widget _buildMenuSection(BuildContext context, {required String title, required List<_ProfileItem> items}) {
    final bool isDark = Theme.of(context).brightness == Brightness.dark;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 25, vertical: 10),
          child: Text(
            title,
            style: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold, color: Colors.grey),
          ),
        ),
        Container(
          margin: const EdgeInsets.symmetric(horizontal: 20),
          decoration: BoxDecoration(
            color: isDark ? Colors.white.withOpacity(0.05) : Colors.grey[100],
            borderRadius: BorderRadius.circular(20),
          ),
          child: Column(
            children: items.map((item) {
              return ListTile(
                leading: Icon(item.icon, color: item.color),
                title: Text(item.title, style: const TextStyle(fontWeight: FontWeight.w500)),
                trailing: const Icon(Icons.arrow_forward_ios, size: 16, color: Colors.grey),
                onTap: () {},
              );
            }).toList(),
          ),
        ),
      ],
    );
  }
}

class _ProfileItem {
  final IconData icon;
  final String title;
  final Color color;
  _ProfileItem(this.icon, this.title, this.color);
}