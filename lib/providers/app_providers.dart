import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../models/product_model.dart';

// --- 1. NAVIGATION PROVIDER ---
// Manages which tab is currently active in the MainWrapper
final navIndexProvider = StateProvider<int>((ref) => 0);


// --- 2. CART PROVIDER ---
// Manages adding, removing, and adjusting quantities of products
class CartNotifier extends StateNotifier<List<Product>> {
  CartNotifier() : super([]);

  // Add Product (or increase quantity if already exists)
  void addProduct(Product product) {
    final isExist = state.any((item) => item.id == product.id);

    if (isExist) {
      state = [
        for (final item in state)
          if (item.id == product.id)
            item.copyWith(quantity: item.quantity + 1)
          else
            item
      ];
    } else {
      // Add as new item with default quantity 1
      state = [...state, product];
    }
  }

  // Decrease Quantity (removes if it hits 0, or stays at 1 depending on preference)
  void decreaseQuantity(String productId) {
    state = [
      for (final item in state)
        if (item.id == productId && item.quantity > 1)
          item.copyWith(quantity: item.quantity - 1)
        else
          item
    ];
  }

  // Remove item entirely
  void removeProduct(String productId) {
    state = state.where((p) => p.id != productId).toList();
  }

  // Clear Cart (Used after successful checkout)
  void clearCart() {
    state = [];
  }

  // Calculate Total Price
  double get totalPrice => state.fold(0, (sum, item) => sum + (item.price * item.quantity));
}

final cartProvider = StateNotifierProvider<CartNotifier, List<Product>>((ref) {
  return CartNotifier();
});


// --- 3. WISHLIST PROVIDER ---
// Manages favorited items (Hearts)
class WishlistNotifier extends StateNotifier<List<Product>> {
  WishlistNotifier() : super([]);

  void toggleFavorite(Product product) {
    final isExist = state.any((item) => item.id == product.id);

    if (isExist) {
      // Remove from favorites
      state = state.where((item) => item.id != product.id).toList();
    } else {
      // Add to favorites
      state = [...state, product];
    }
  }

  // Helper to check if a specific ID is favorited
  bool isFavorite(String productId) {
    return state.any((item) => item.id == productId);
  }
}

final wishlistProvider = StateNotifierProvider<WishlistNotifier, List<Product>>((ref) {
  return WishlistNotifier();
});