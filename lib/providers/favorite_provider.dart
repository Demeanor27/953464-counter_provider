
import 'package:flutter/material.dart';
import '../models/favorite_item.dart';

class FavoriteProvider extends ChangeNotifier {
  final List<FavoriteItem> _items = [
    FavoriteItem(
      id: 1,
      name: 'Apple',
      description: 'Fresh red apple',
    ),
    FavoriteItem(
      id: 2,
      name: 'Banana',
      description: 'Sweet yellow banana',
    ),
    FavoriteItem(
      id: 3,
      name: 'Orange',
      description: 'Fresh orange fruit',
    ),
    FavoriteItem(
      id: 4,
      name: 'Mango',
      description: 'Sweet tropical mango',
    ),
    FavoriteItem(
      id: 5,
      name: 'Strawberry',
      description: 'Fresh red strawberry',
    ),
  ];

  List<FavoriteItem> get items => _items;

  void toggleFavorite(int id) {
    final item = _items.firstWhere((item) => item.id == id);
    item.isFavorite = !item.isFavorite;
    notifyListeners();
  }

  void addItem(FavoriteItem item) {
    if (_items.length >= 5) return;

    _items.add(item);
    notifyListeners();
  }
}
