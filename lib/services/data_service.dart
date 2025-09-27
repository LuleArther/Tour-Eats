import 'dart:convert';
import 'package:flutter/services.dart';
import '../models/restaurant.dart';

class DiningTip {
  final String id;
  final String title;
  final String description;
  final String content;
  final String icon;
  final Map<String, DiningTipTranslation> translations;

  DiningTip({
    required this.id,
    required this.title,
    required this.description,
    required this.content,
    required this.icon,
    required this.translations,
  });

  factory DiningTip.fromJson(Map<String, dynamic> json) {
    return DiningTip(
      id: json['id'],
      title: json['title'],
      description: json['description'],
      content: json['content'],
      icon: json['icon'],
      translations: Map<String, DiningTipTranslation>.from(
        json['translations'].map((key, value) => MapEntry(key, DiningTipTranslation.fromJson(value)))
      ),
    );
  }
}

class DiningTipTranslation {
  final String title;
  final String description;
  final String content;

  DiningTipTranslation({
    required this.title,
    required this.description,
    required this.content,
  });

  factory DiningTipTranslation.fromJson(Map<String, dynamic> json) {
    return DiningTipTranslation(
      title: json['title'],
      description: json['description'],
      content: json['content'],
    );
  }
}

class DataService {
  static const String _restaurantsPath = 'assets/data/restaurants.json';
  static const String _tipsPath = 'assets/data/dining_tips.json';

  static Future<List<Restaurant>> getRestaurants() async {
    try {
      final String jsonString = await rootBundle.loadString(_restaurantsPath);
      final Map<String, dynamic> jsonData = json.decode(jsonString);
      final List<dynamic> restaurantsData = jsonData['restaurants'];
      
      return restaurantsData
          .map((restaurantJson) => Restaurant.fromJson(restaurantJson))
          .toList();
    } catch (e) {
      print('Error loading restaurants: $e');
      return [];
    }
  }

  static Future<Restaurant?> getRestaurantById(String id) async {
    try {
      final restaurants = await getRestaurants();
      return restaurants.firstWhere((restaurant) => restaurant.id == id);
    } catch (e) {
      print('Error finding restaurant with id $id: $e');
      return null;
    }
  }

  static Future<List<DiningTip>> getDiningTips() async {
    try {
      final String jsonString = await rootBundle.loadString(_tipsPath);
      final Map<String, dynamic> jsonData = json.decode(jsonString);
      final List<dynamic> tipsData = jsonData['tips'];
      
      return tipsData
          .map((tipJson) => DiningTip.fromJson(tipJson))
          .toList();
    } catch (e) {
      print('Error loading dining tips: $e');
      return [];
    }
  }

  static Future<List<Restaurant>> searchRestaurants(String query) async {
    try {
      final restaurants = await getRestaurants();
      final lowercaseQuery = query.toLowerCase();
      
      return restaurants.where((restaurant) {
        return restaurant.name.toLowerCase().contains(lowercaseQuery) ||
               restaurant.cuisine.toLowerCase().contains(lowercaseQuery) ||
               restaurant.description.toLowerCase().contains(lowercaseQuery);
      }).toList();
    } catch (e) {
      print('Error searching restaurants: $e');
      return [];
    }
  }
}