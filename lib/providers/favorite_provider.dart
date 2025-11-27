import 'package:flutter/material.dart';
import '../models/restaurant_model.dart';
import '../services/favorite_database_helper.dart';

class FavoriteProvider extends ChangeNotifier {
  final FavoriteDatabaseHelper _dbHelper = FavoriteDatabaseHelper.instance;
  
  List<RestaurantModel> _favorites = [];
  
  List<RestaurantModel> get favorites => _favorites;

  Future<void> loadFavorites() async {
    _favorites = await _dbHelper.getFavorites();
    notifyListeners();
  }

  Future<bool> isFavorite(String id) async {
    return await _dbHelper.isFavorite(id);
  }

  Future<void> addFavorite(RestaurantModel restaurant) async {
    await _dbHelper.insertFavorite(restaurant);
    await loadFavorites();
  }

  Future<void> removeFavorite(String id) async {
    await _dbHelper.deleteFavorite(id);
    await loadFavorites();
  }

  Future<void> toggleFavorite(RestaurantModel restaurant) async {
    final isFav = await isFavorite(restaurant.id);
    if (isFav) {
      await removeFavorite(restaurant.id);
    } else {
      await addFavorite(restaurant);
    }
  }
}