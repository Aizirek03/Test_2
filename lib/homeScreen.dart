import 'package:flutter/material.dart';
import 'package:test_2/catalogScreen.dart';
import 'package:test_2/favoritesScreen.dart';


class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  int currentIndex = 0;

  final List<Item> items = const [
    Item('Item 1', 'Описание 1'),
    Item('Item 2', 'Описание 2'),
    Item('Item 3', 'Описание 3'),
    Item('Item 4', 'Описание 4'),
    Item('Item 5', 'Описание 5'),
    Item('Item 6', 'Описание 6'),
    Item('Item 7', 'Описание 7'),
    Item('Item 8', 'Описание 8'),
    Item('Item 9', 'Описание 9'),
    Item('Item 10', 'Описание 10'),
  ];

  final Set<String> favorites = {};

  @override
  Widget build(BuildContext context) {
    final screens = [
      CatalogScreen(
        items: items,
        favorites: favorites,
        onToggleFavorite: (title, isFav) {
          setState(() {
            if (isFav) {
              favorites.add(title);
            } else {
              favorites.remove(title);
            }
          });
        },
      ),
      FavoritesScreen(
        items: items.where((e) => favorites.contains(e.title)).toList(),
      ),
    ];

    return Scaffold(
      body: screens[currentIndex],
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: currentIndex,
        onTap: (index) {
          setState(() {
            currentIndex = index;
          });
        },
        items: const [
          BottomNavigationBarItem(
            icon: Icon(Icons.list),
            label: 'Каталог',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.favorite),
            label: 'Избранное',
          ),
        ],
      ),
    );
  }
}

class Item {
  final String title;
  final String description;

  const Item(this.title, this.description);
}
