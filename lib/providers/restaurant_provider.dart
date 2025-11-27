import 'package:flutter/material.dart';
import '../models/restaurant_model.dart';
import '../models/restaurant_detail_model.dart';
import '../services/restaurant_service.dart';

class RestaurantProvider extends ChangeNotifier {
  final RestaurantService _service = RestaurantService();
  
  List<RestaurantModel> _restaurants = [];
  List<RestaurantModel> _filteredRestaurants = [];
  RestaurantDetailModel? _restaurantDetail;
  bool _isLoading = false;
  String _errorMessage = '';

  List<RestaurantModel> get restaurants => _filteredRestaurants.isEmpty 
      ? _restaurants 
      : _filteredRestaurants;
  RestaurantDetailModel? get restaurantDetail => _restaurantDetail;
  bool get isLoading => _isLoading;
  String get errorMessage => _errorMessage;

  Future<void> fetchRestaurants() async {
    _isLoading = true;
    _errorMessage = '';
    notifyListeners();

    try {
      _restaurants = await _service.getRestaurantList();
      _filteredRestaurants = [];
      _isLoading = false;
      notifyListeners();
    } catch (e) {
      _errorMessage = e.toString();
      _isLoading = false;
      notifyListeners();
    }
  }

  Future<void> fetchRestaurantDetail(String id) async {
    _isLoading = true;
    _errorMessage = '';
    notifyListeners();

    try {
      _restaurantDetail = await _service.getRestaurantDetail(id);
      _isLoading = false;
      notifyListeners();
    } catch (e) {
      _errorMessage = e.toString();
      _isLoading = false;
      notifyListeners();
    }
  }

  Future<void> searchRestaurants(String query) async {
    if (query.isEmpty) {
      _filteredRestaurants = [];
      notifyListeners();
      return;
    }

    _isLoading = true;
    _errorMessage = '';
    notifyListeners();

    try {
      _filteredRestaurants = await _service.searchRestaurants(query);
      _isLoading = false;
      notifyListeners();
    } catch (e) {
      _errorMessage = e.toString();
      _isLoading = false;
      notifyListeners();
    }
  }
}