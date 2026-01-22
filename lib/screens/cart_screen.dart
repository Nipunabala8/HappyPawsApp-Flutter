import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../providers/app_providers.dart';

class CartScreen extends ConsumerWidget {
  const CartScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final cartItems = ref.watch(cartProvider);
    final total = ref.watch(cartProvider.notifier).totalPrice;

    return Scaffold(
      appBar: AppBar(title: const Text("My Cart")),
      body: cartItems.isEmpty
          ? const Center(child: Text("Cart is empty!"))
          : Column(
        children: [
          Expanded(
            child: ListView.builder(
              itemCount: cartItems.length,
              itemBuilder: (context, i) {
                final item = cartItems[i];
                return ListTile(
                  leading: Image.asset(item.image),
                  title: Text(item.name),
                  subtitle: Row(
                    children: [
                      IconButton(onPressed: () => ref.read(cartProvider.notifier).decreaseQuantity(item.id), icon: const Icon(Icons.remove)),
                      Text("${item.quantity}"),
                      IconButton(onPressed: () => ref.read(cartProvider.notifier).addProduct(item), icon: const Icon(Icons.add)),
                    ],
                  ),
                  trailing: Text("\$${(item.price * item.quantity).toStringAsFixed(2)}"),
                );
              },
            ),
          ),
          Text("Total: \$${total.toStringAsFixed(2)}", style: const TextStyle(fontSize: 20, fontWeight: FontWeight.bold)),
          const SizedBox(height: 20),
        ],
      ),
    );
  }
}