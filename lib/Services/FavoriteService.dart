import 'package:e_commerce_app/Models/product.dart';

class FavoriteService {
  static final List<Product> _favorites = [];

  static Future<List<Product>> getFavorites() async {
    return _favorites.toSet().toList();
  }

  static Future<void> addFavorite(Product product) async {
    final alreadyExists = _favorites.any((p) => p.id == product.id);

    if (!alreadyExists) {
      _favorites.add(product);
    }
  }

  static Future<void> removeFavorite(int id) async {
    _favorites.removeWhere((p) => p.id == id);
  }
}
