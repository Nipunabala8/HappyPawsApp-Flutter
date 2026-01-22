import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../providers/app_providers.dart';
import '../models/product_model.dart';
import '../core/app_colors.dart';

class HomeScreen extends ConsumerStatefulWidget {
  const HomeScreen({super.key});
  @override
  ConsumerState<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends ConsumerState<HomeScreen> {
  String selectedCategoryId = "0";
  String searchQuery = "";

  @override
  Widget build(BuildContext context) {
    bool isDark = Theme.of(context).brightness == Brightness.dark;

    return Scaffold(
      backgroundColor: isDark ? const Color(0xFF1A1613) : const Color(0xFFFBFBFB),
      body: SafeArea(
        bottom: false,
        child: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              _buildHeader(isDark),
              _buildSearchBar(isDark),
              _buildBanner(),
              _buildSectionTitle("Categories", true),
              _buildCategories(),
              _buildSectionTitle("Featured Products", false),
              _buildProductGrid(isDark),
              const SizedBox(height: 100), // Space for FAB
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildHeader(bool isDark) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
      child: Row(
        children: [
          const CircleAvatar(
            radius: 22,
            backgroundImage: AssetImage('assets/images/user.png'),
          ),
          const SizedBox(width: 12),
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text("Good Morning!", style: TextStyle(color: Colors.grey[500], fontSize: 13)),
              Text("Max's Human", style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 18)),
            ],
          ),
          const Spacer(),
          Container(
            padding: const EdgeInsets.all(10),
            decoration: BoxDecoration(
              color: isDark ? Colors.white10 : Colors.grey[100],
              shape: BoxShape.circle,
            ),
            child: const Icon(Icons.notifications_none_rounded, size: 24),
          ),
        ],
      ),
    );
  }

  Widget _buildSearchBar(bool isDark) {
    return Padding(
      padding: const EdgeInsets.all(20),
      child: Row(
        children: [
          Expanded(
            child: Container(
              height: 50,
              decoration: BoxDecoration(
                color: isDark ? Colors.white.withOpacity(0.05) : Colors.white,
                borderRadius: BorderRadius.circular(25),
                boxShadow: [
                  if (!isDark) BoxShadow(color: Colors.black.withOpacity(0.03), blurRadius: 10)
                ],
              ),
              child: const TextField(
                decoration: InputDecoration(
                  hintText: "Search food, toys, treats...",
                  hintStyle: TextStyle(color: Colors.grey, fontSize: 14),
                  prefixIcon: Icon(Icons.search, color: Colors.grey),
                  border: InputBorder.none,
                  contentPadding: EdgeInsets.symmetric(vertical: 12),
                ),
              ),
            ),
          ),
          const SizedBox(width: 12),
          Container(
            height: 50, width: 50,
            decoration: BoxDecoration(
              color: const Color(0xFFF48C25),
              borderRadius: BorderRadius.circular(15),
            ),
            child: const Icon(Icons.tune, color: Colors.white),
          )
        ],
      ),
    );
  }

  Widget _buildBanner() {
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 20),
      height: 180,
      child: Stack(
        children: [
          Align(
            alignment: Alignment.bottomCenter,
            child: Container(
              height: 150,
              decoration: BoxDecoration(
                gradient: const LinearGradient(colors: [Color(0xFFFDB777), Color(0xFFF48C25)]),
                borderRadius: BorderRadius.circular(30),
              ),
              padding: const EdgeInsets.all(20),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Container(
                    padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                    decoration: BoxDecoration(color: Colors.white24, borderRadius: BorderRadius.circular(8)),
                    child: const Text("Summer Sale", style: TextStyle(color: Colors.white, fontSize: 11, fontWeight: FontWeight.bold)),
                  ),
                  const SizedBox(height: 8),
                  const Text("20% OFF\nCooling Mats", style: TextStyle(color: Colors.white, fontSize: 22, fontWeight: FontWeight.w900, height: 1.1)),
                  const SizedBox(height: 10),
                  Container(
                    padding: const EdgeInsets.symmetric(horizontal: 15, vertical: 6),
                    decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(20)),
                    child: const Text("Shop Now", style: TextStyle(color: Color(0xFFF48C25), fontWeight: FontWeight.bold, fontSize: 12)),
                  ),
                ],
              ),
            ),
          ),
          Positioned(
            right: 0, top: 0,
            child: Image.asset('assets/images/banner_dog.png', height: 170), // Overlapping dog
          )
        ],
      ),
    );
  }

  Widget _buildSectionTitle(String title, bool showAll) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(20, 25, 20, 15),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(title, style: const TextStyle(fontSize: 18, fontWeight: FontWeight.w900)),
          if (showAll) const Text("See all", style: TextStyle(color: Color(0xFFF48C25), fontWeight: FontWeight.bold)),
        ],
      ),
    );
  }

  Widget _buildCategories() {
    final cats = ["Dog", "Cat", "Bird", "Fish"];
    return SizedBox(
      height: 100,
      child: ListView.builder(
        scrollDirection: Axis.horizontal,
        padding: const EdgeInsets.only(left: 20),
        itemCount: cats.length,
        itemBuilder: (context, i) => Padding(
          padding: const EdgeInsets.only(right: 20),
          child: Column(
            children: [
              CircleAvatar(radius: 32, backgroundColor: Colors.white, child: Padding(padding: const EdgeInsets.all(2), child: CircleAvatar(radius: 30, backgroundImage: AssetImage('assets/images/cat_$i.png')))),
              const SizedBox(height: 8),
              Text(cats[i], style: const TextStyle(fontSize: 13, fontWeight: FontWeight.w500, color: Colors.grey)),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildProductGrid(bool isDark) {
    return GridView.builder(
      padding: const EdgeInsets.symmetric(horizontal: 20),
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 2, crossAxisSpacing: 15, mainAxisSpacing: 15, childAspectRatio: 0.72,
      ),
      itemCount: 4,
      itemBuilder: (context, i) => _buildProductCard(isDark),
    );
  }

  Widget _buildProductCard(bool isDark) {
    return Container(
      decoration: BoxDecoration(
        color: isDark ? Colors.white.withOpacity(0.05) : Colors.white,
        borderRadius: BorderRadius.circular(30),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Expanded(
            child: Stack(
              children: [
                Container(
                  decoration: BoxDecoration(borderRadius: BorderRadius.circular(30), image: const DecorationImage(image: AssetImage('assets/images/prod.png'), fit: BoxFit.cover)),
                ),
                Positioned(top: 10, right: 10, child: CircleAvatar(backgroundColor: Colors.white.withOpacity(0.8), radius: 15, child: const Icon(Icons.favorite_border, size: 18, color: Colors.grey))),
              ],
            ),
          ),
          Padding(
            padding: const EdgeInsets.all(12),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Row(children: [Icon(Icons.star, color: Colors.amber, size: 14), Text(" 4.8", style: TextStyle(color: Colors.grey, fontSize: 12))]),
                const Text("Organic Beef Jerky", style: TextStyle(fontWeight: FontWeight.bold, fontSize: 14)),
                const SizedBox(height: 8),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    const Text("\$12.99", style: TextStyle(color: Color(0xFFF48C25), fontWeight: FontWeight.w900, fontSize: 18)),
                    Container(padding: const EdgeInsets.all(4), decoration: BoxDecoration(color: isDark ? Colors.white12 : Colors.grey[100], borderRadius: BorderRadius.circular(8)), child: const Icon(Icons.add, size: 20)),
                  ],
                )
              ],
            ),
          )
        ],
      ),
    );
  }
}