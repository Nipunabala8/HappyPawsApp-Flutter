import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../providers/app_providers.dart';

class SuccessScreen extends ConsumerStatefulWidget {
  const SuccessScreen({super.key});

  @override
  ConsumerState<SuccessScreen> createState() => _SuccessScreenState();
}

class _SuccessScreenState extends ConsumerState<SuccessScreen> {
  @override
  void initState() {
    super.initState();
    // Use a delay to clear the cart after the build is complete
    Future.microtask(() {
      // Logic to clear cart (we will add this to the provider next)
      ref.read(cartProvider.notifier).clearCart();
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        padding: const EdgeInsets.all(30),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Icon(Icons.check_circle_rounded, color: Colors.green, size: 100),
            const SizedBox(height: 20),
            const Text("Order Successful!", style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold)),
            const SizedBox(height: 10),
            const Text("Your pet's treats are on the way!", textAlign: TextAlign.center, style: TextStyle(color: Colors.grey)),
            const SizedBox(height: 40),
            ElevatedButton(
              onPressed: () {
                // Return to home and reset navigation index
                ref.read(navIndexProvider.notifier).state = 0;
                Navigator.pushNamedAndRemoveUntil(context, '/home', (route) => false);
              },
              child: const Text("Back to Shopping"),
            ),
          ],
        ),
      ),
    );
  }
}