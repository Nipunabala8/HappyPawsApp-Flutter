import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../providers/app_providers.dart';

class FavoritesScreen extends ConsumerWidget {
  const FavoritesScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final favs = ref.watch(wishlistProvider);

    return Scaffold(
      appBar: AppBar(title: const Text("Favorites")),
      body: favs.isEmpty
          ? const Center(child: Text("No favorites yet!"))
          : ListView.builder(
        itemCount: favs.length,
        itemBuilder: (context, i) => ListTile(
          leading: Image.asset(favs[i].image),
          title: Text(favs[i].name),
          trailing: IconButton(icon: const Icon(Icons.favorite, color: Colors.red), onPressed: () => ref.read(wishlistProvider.notifier).toggleFavorite(favs[i])),
        ),
      ),
    );
  }
}