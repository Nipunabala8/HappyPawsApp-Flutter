import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../providers/app_providers.dart';
import '../screens/home_screen.dart';
import '../screens/cart_screen.dart';
import '../screens/favorites_screen.dart';
import '../screens/profile_screen.dart';
import '../core/app_colors.dart';

class MainWrapper extends ConsumerWidget {
  const MainWrapper({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final selectedIndex = ref.watch(navIndexProvider);
    final cartItems = ref.watch(cartProvider);

    // List of screens (Cart is removed from here to be handled by the FAB)
    final List<Widget> screens = [
      const HomeScreen(),
      const Center(child: Text("Search Screen")), // Placeholder for Search
      const FavoritesScreen(),
      const ProfileScreen(),
      const CartScreen(), // Kept in list for the FAB to trigger index 4
    ];

    return Scaffold(
      // Extend body behind the nav bar for a clean look
      extendBody: true,
      body: IndexedStack(
        index: selectedIndex,
        children: screens,
      ),

      // THE FLOATING CART BUTTON
      floatingActionButton: FloatingActionButton(
        onPressed: () => ref.read(navIndexProvider.notifier).state = 4,
        backgroundColor: AppColors.primary,
        shape: const CircleBorder(),
        elevation: 4,
        child: Badge(
          label: Text("${cartItems.length}"),
          isLabelVisible: cartItems.isNotEmpty,
          backgroundColor: Colors.white,
          textColor: AppColors.primary,
          child: const Icon(Icons.shopping_cart, color: Colors.white, size: 30),
        ),
      ),
      floatingActionButtonLocation: FloatingActionButtonLocation.centerDocked,

      bottomNavigationBar: BottomAppBar(
        shape: const CircularNotchedRectangle(),
        notchMargin: 8.0,
        clipBehavior: Clip.antiAlias,
        padding: EdgeInsets.zero,
        child: SizedBox(
          height: 70,
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceAround,
            children: [
              // Home
              _buildNavItem(ref, Icons.home_rounded, "Home", 0, selectedIndex),
              // Search
              _buildNavItem(ref, Icons.search_rounded, "Search", 1, selectedIndex),

              const SizedBox(width: 40), // Space for the FAB

              // Favorites
              _buildNavItem(ref, Icons.favorite_rounded, "Favorites", 2, selectedIndex),
              // Profile
              _buildNavItem(ref, Icons.person_rounded, "Profile", 3, selectedIndex),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildNavItem(WidgetRef ref, IconData icon, String label, int index, int current) {
    bool isActive = index == current;
    return GestureDetector(
      onTap: () => ref.read(navIndexProvider.notifier).state = index,
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(
            icon,
            color: isActive ? AppColors.primary : Colors.grey,
            size: 28,
          ),
          Text(
            label,
            style: TextStyle(
              fontSize: 12,
              color: isActive ? AppColors.primary : Colors.grey,
              fontWeight: isActive ? FontWeight.bold : FontWeight.normal,
            ),
          ),
        ],
      ),
    );
  }
}