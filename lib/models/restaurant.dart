class Restaurant {
  final String id;
  final String name;
  final String description;
  final String imageUrl;
  final String address;
  final String phone;
  final double rating;
  final int reviewCount;
  final String cuisine;
  final String priceRange;
  final List<String> openingHours;
  final List<MenuItem> menu;
  final Map<String, String> translations;

  Restaurant({
    required this.id,
    required this.name,
    required this.description,
    required this.imageUrl,
    required this.address,
    required this.phone,
    required this.rating,
    required this.reviewCount,
    required this.cuisine,
    required this.priceRange,
    required this.openingHours,
    required this.menu,
    required this.translations,
  });

  factory Restaurant.fromJson(Map<String, dynamic> json) {
    return Restaurant(
      id: json['id'],
      name: json['name'],
      description: json['description'],
      imageUrl: json['imageUrl'],
      address: json['address'],
      phone: json['phone'],
      rating: json['rating'].toDouble(),
      reviewCount: json['reviewCount'],
      cuisine: json['cuisine'],
      priceRange: json['priceRange'],
      openingHours: List<String>.from(json['openingHours']),
      menu: (json['menu'] as List).map((item) => MenuItem.fromJson(item)).toList(),
      translations: Map<String, String>.from(json['translations']),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'name': name,
      'description': description,
      'imageUrl': imageUrl,
      'address': address,
      'phone': phone,
      'rating': rating,
      'reviewCount': reviewCount,
      'cuisine': cuisine,
      'priceRange': priceRange,
      'openingHours': openingHours,
      'menu': menu.map((item) => item.toJson()).toList(),
      'translations': translations,
    };
  }
}

class MenuItem {
  final String id;
  final String name;
  final String description;
  final double price;
  final String imageUrl;
  final String category;
  final bool isVegetarian;
  final bool isSpicy;
  final Map<String, MenuItemTranslation> translations;

  MenuItem({
    required this.id,
    required this.name,
    required this.description,
    required this.price,
    required this.imageUrl,
    required this.category,
    required this.isVegetarian,
    required this.isSpicy,
    required this.translations,
  });

  factory MenuItem.fromJson(Map<String, dynamic> json) {
    return MenuItem(
      id: json['id'],
      name: json['name'],
      description: json['description'],
      price: json['price'].toDouble(),
      imageUrl: json['imageUrl'],
      category: json['category'],
      isVegetarian: json['isVegetarian'],
      isSpicy: json['isSpicy'],
      translations: Map<String, MenuItemTranslation>.from(
        json['translations'].map((key, value) => MapEntry(key, MenuItemTranslation.fromJson(value)))
      ),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'name': name,
      'description': description,
      'price': price,
      'imageUrl': imageUrl,
      'category': category,
      'isVegetarian': isVegetarian,
      'isSpicy': isSpicy,
      'translations': translations.map((key, value) => MapEntry(key, value.toJson())),
    };
  }
}

class MenuItemTranslation {
  final String name;
  final String description;

  MenuItemTranslation({
    required this.name,
    required this.description,
  });

  factory MenuItemTranslation.fromJson(Map<String, dynamic> json) {
    return MenuItemTranslation(
      name: json['name'],
      description: json['description'],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'name': name,
      'description': description,
    };
  }
}