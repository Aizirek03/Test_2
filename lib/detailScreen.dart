import 'package:flutter/material.dart';
import 'package:test_2/homeScreen.dart';

class DetailScreen extends StatefulWidget {
  final Item item;
  final bool isFavorite;

  const DetailScreen({
    super.key,
    required this.item,
    required this.isFavorite,
  });

  @override
  State<DetailScreen> createState() => _DetailScreenState();
}

class _DetailScreenState extends State<DetailScreen> {
  late bool isFavorite;

  @override
  void initState() {
    super.initState();
    isFavorite = widget.isFavorite;
  }

  void toggleFavorite() {
    setState(() {
      isFavorite = !isFavorite;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
  title: Text(widget.item.title),
  leading: IconButton(
    icon: const Icon(Icons.arrow_back),
    onPressed: () {
      Navigator.pop(context, isFavorite);
    },
  ),
),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(widget.item.title,
                style: const TextStyle(fontSize: 24)),
            const SizedBox(height: 10),
            Text(widget.item.description),

            const SizedBox(height: 30),

            ElevatedButton(
              onPressed: toggleFavorite,
              style: ElevatedButton.styleFrom(
                backgroundColor:
                    isFavorite ? Colors.green : Colors.blue,
              ),
              child: Text(
                isFavorite
                    ? 'Добавлено в избранное'
                    : 'Добавить в избранное',
              ),
            )
          ],
        ),
      ),
    );
  }

  
}