import 'package:flutter/material.dart';
import 'restaurant.dart';

class CartItem {
  final String id;
  final Item item;
  int quantity;

  CartItem({
    required this.id,
    required this.item,
    this.quantity = 1,
  });

  double get totalPrice => item.price * quantity;
}

class CartManager extends ChangeNotifier {
  final List<Restaurant> _favoriteRestaurants = [];
  final List<CartItem> _cartItems = [];

  List<Restaurant> get favoriteRestaurants => List.unmodifiable(_favoriteRestaurants);
  List<CartItem> get cartItems => List.unmodifiable(_cartItems);
  int get totalItems => _cartItems.fold(0, (sum, item) => sum + item.quantity);
  double get totalCost => _cartItems.fold(0, (sum, item) => sum + item.totalPrice);
  bool get isEmpty => _cartItems.isEmpty;
  int get itemCount => _cartItems.length;

  bool isRestaurantFavorited(String id) {
    return _favoriteRestaurants.any((restaurant) => restaurant.id == id);
  }

  void toggleFavorite(Restaurant restaurant) {
    final index = _favoriteRestaurants.indexWhere((r) => r.id == restaurant.id);
    if (index >= 0) {
      _favoriteRestaurants.removeAt(index);
    } else {
      _favoriteRestaurants.add(restaurant);
    }
    notifyListeners();
  }

  void addItem(Item item, int quantity) {
    final existingIndex = _cartItems.indexWhere((cartItem) => cartItem.item.id == item.id);
    if (existingIndex != -1) {
      _cartItems[existingIndex].quantity += quantity;
    } else {
      _cartItems.add(CartItem(
        id: DateTime.now().millisecondsSinceEpoch.toString(),
        item: item,
        quantity: quantity,
      ));
    }
    notifyListeners();
  }

  void removeItem(String id) {
    _cartItems.removeWhere((item) => item.id == id);
    notifyListeners();
  }

  void resetCart() {
    _cartItems.clear();
    notifyListeners();
  }
}