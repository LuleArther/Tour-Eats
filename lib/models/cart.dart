import 'restaurant.dart';

class Cart {
  final List<CartItem> items;
  final String restaurantId;

  Cart({
    required this.items,
    required this.restaurantId,
  });

  double get subtotal {
    return items.fold(0.0, (sum, item) => sum + (item.menuItem.price * item.quantity));
  }

  double get tax {
    return subtotal * 0.1; // 10% tax
  }

  double get total {
    return subtotal + tax;
  }

  int get totalItems {
    return items.fold(0, (sum, item) => sum + item.quantity);
  }

  void addItem(MenuItem menuItem) {
    final existingIndex = items.indexWhere((item) => item.menuItem.id == menuItem.id);
    
    if (existingIndex >= 0) {
      items[existingIndex] = items[existingIndex].copyWith(
        quantity: items[existingIndex].quantity + 1,
      );
    } else {
      items.add(CartItem(menuItem: menuItem, quantity: 1));
    }
  }

  void removeItem(String menuItemId) {
    items.removeWhere((item) => item.menuItem.id == menuItemId);
  }

  void updateQuantity(String menuItemId, int quantity) {
    final index = items.indexWhere((item) => item.menuItem.id == menuItemId);
    if (index >= 0) {
      if (quantity <= 0) {
        items.removeAt(index);
      } else {
        items[index] = items[index].copyWith(quantity: quantity);
      }
    }
  }

  void clear() {
    items.clear();
  }

  Map<String, dynamic> toJson() {
    return {
      'items': items.map((item) => item.toJson()).toList(),
      'restaurantId': restaurantId,
    };
  }

  factory Cart.fromJson(Map<String, dynamic> json) {
    return Cart(
      items: (json['items'] as List).map((item) => CartItem.fromJson(item)).toList(),
      restaurantId: json['restaurantId'],
    );
  }
}

class CartItem {
  final MenuItem menuItem;
  final int quantity;
  final String? specialInstructions;

  CartItem({
    required this.menuItem,
    required this.quantity,
    this.specialInstructions,
  });

  CartItem copyWith({
    MenuItem? menuItem,
    int? quantity,
    String? specialInstructions,
  }) {
    return CartItem(
      menuItem: menuItem ?? this.menuItem,
      quantity: quantity ?? this.quantity,
      specialInstructions: specialInstructions ?? this.specialInstructions,
    );
  }

  double get totalPrice => menuItem.price * quantity;

  Map<String, dynamic> toJson() {
    return {
      'menuItem': menuItem.toJson(),
      'quantity': quantity,
      'specialInstructions': specialInstructions,
    };
  }

  factory CartItem.fromJson(Map<String, dynamic> json) {
    return CartItem(
      menuItem: MenuItem.fromJson(json['menuItem']),
      quantity: json['quantity'],
      specialInstructions: json['specialInstructions'],
    );
  }
}