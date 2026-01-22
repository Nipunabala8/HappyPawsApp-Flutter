import 'package:flutter/material.dart';
import '../core/app_colors.dart';

class CategoryScreen extends StatelessWidget {
  const CategoryScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final List<Map<String, dynamic>> categories = [
      {'name': 'Dogs', 'icon': Icons.pets, 'color': Colors.orange},
      {'name': 'Cats', 'icon': Icons.savings, 'color': Colors.blue},
      {'name': 'Birds', 'icon': Icons.flutter_dash, 'color': Colors.green},
      {'name': 'Fish', 'icon': Icons.set_meal, 'color': Colors.cyan},
    ];

    return Scaffold(
      appBar: AppBar(title: const Text("Pet Categories", style: TextStyle(fontWeight: FontWeight.bold))),
      body: GridView.builder(
        padding: const EdgeInsets.all(20),
        gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
          crossAxisCount: 2, crossAxisSpacing: 20, mainAxisSpacing: 20,
        ),
        itemCount: categories.length,
        itemBuilder: (context, i) => InkWell(
          onTap: () => Navigator.pushNamed(context, '/home'),
          child: Container(
            decoration: BoxDecoration(
              color: Theme.of(context).colorScheme.surface,
              borderRadius: BorderRadius.circular(25),
              boxShadow: [BoxShadow(color: Colors.black.withOpacity(0.05), blurRadius: 10)],
            ),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Icon(categories[i]['icon'], size: 50, color: AppColors.primary),
                const SizedBox(height: 10),
                Text(categories[i]['name'], style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 18)),
              ],
            ),
          ),
        ),
      ),
    );
  }
}