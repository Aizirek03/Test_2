import 'package:flutter/material.dart';
import 'package:test_2/detailScreen.dart';
import 'package:test_2/homeScreen.dart';


class CatalogScreen extends StatelessWidget {
  final List<Item> items;
  final Set<String> favorites;
  final Function(String, bool) onToggleFavorite;

  const CatalogScreen({
    super.key,
    required this.items,
    required this.favorites,
    required this.onToggleFavorite,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Каталог')),
      body: ListView.builder(
        itemCount: items.length,
        itemBuilder: (context, index) {
          final item = items[index];
          final isFav = favorites.contains(item.title);

          return ListTile(
            leading: Icon(
              isFav ? Icons.favorite : Icons.favorite_border,
              color: isFav ? Colors.red : null,
            ),
            title: Text(item.title),
            subtitle: Text(item.description),
            onTap: () async {
              final result = await Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (_) => DetailScreen(
                    item: item,
                    isFavorite: isFav,
                  ),
                ),
              );

              if (result != null) {
                onToggleFavorite(item.title, result);
              }
            },
          );
        },
      ),
    );
  }
}