import 'package:flutter/material.dart';
import 'package:test_2/homeScreen.dart';


class FavoritesScreen extends StatelessWidget {
  final List<Item> items;

  const FavoritesScreen({super.key, required this.items});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Избранное')),
      body: items.isEmpty
          ? const Center(child: Text('Нет избранных элементов'))
          : ListView.builder(
              itemCount: items.length,
              itemBuilder: (_, index) {
                final item = items[index];
                return ListTile(
                  title: Text(item.title),
                  subtitle: Text(item.description),
                );
              },
            ),
    );
  }
}