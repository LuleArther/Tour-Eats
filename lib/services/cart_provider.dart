import 'package:flutter/material.dart';
import '../models/cart.dart';
import '../models/restaurant.dart';

class CartProvider extends ChangeNotifier {
  Cart? _cart;

  Cart? get cart => _cart;

  bool get hasItems => _cart != null && _cart!.items.isNotEmpty;

  int get totalItems => _cart?.totalItems ?? 0;

  double get total => _cart?.total ?? 0.0;

  void initializeCart(String restaurantId) {
    if (_cart == null || _cart!.restaurantId != restaurantId) {
      _cart = Cart(items: [], restaurantId: restaurantId);
      notifyListeners();
    }
  }

  void addItem(MenuItem menuItem) {
    if (_cart == null) return;
    
    _cart!.addItem(menuItem);
    notifyListeners();
  }

  void removeItem(String menuItemId) {
    if (_cart == null) return;
    
    _cart!.removeItem(menuItemId);
    notifyListeners();
  }

  void updateQuantity(String menuItemId, int quantity) {
    if (_cart == null) return;
    
    _cart!.updateQuantity(menuItemId, quantity);
    notifyListeners();
  }

  void clearCart() {
    _cart?.clear();
    notifyListeners();
  }

  bool isItemInCart(String menuItemId) {
    if (_cart == null) return false;
    return _cart!.items.any((item) => item.menuItem.id == menuItemId);
  }

  int getItemQuantity(String menuItemId) {
    if (_cart == null) return 0;
    try {
      final cartItem = _cart!.items.firstWhere((item) => item.menuItem.id == menuItemId);
      return cartItem.quantity;
    } catch (e) {
      return 0;
    }
  }

  double getItemTotalPrice(String menuItemId) {
    if (_cart == null) return 0.0;
    try {
      final cartItem = _cart!.items.firstWhere((item) => item.menuItem.id == menuItemId);
      return cartItem.totalPrice;
    } catch (e) {
      return 0.0;
    }
  }
}