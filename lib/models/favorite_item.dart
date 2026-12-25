
class FavoriteItem {
  final int id;
  final String name;
  final String description;
  bool isFavorite;

  FavoriteItem({
    required this.id,
    required this.name,
    required this.description,
    this.isFavorite = false,
  });
}
