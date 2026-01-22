import 'package:flutter/material.dart';

class SearchScreen extends StatelessWidget {
  const SearchScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const TextField(decoration: InputDecoration(hintText: "Search products...", border: InputBorder.none))),
      body: GridView.builder(
        padding: const EdgeInsets.all(15),
        gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(crossAxisCount: 2, childAspectRatio: 0.75, crossAxisSpacing: 10, mainAxisSpacing: 10),
        itemCount: 6,
        itemBuilder: (context, i) => InkWell(onTap: () => Navigator.pushNamed(context, '/detail'), child: Card(child: Column(children: [Expanded(child: Container(color: Colors.grey[100])), const Text("Product Name")]))),
      ),
    );
  }
}