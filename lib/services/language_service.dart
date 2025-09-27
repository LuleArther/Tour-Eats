import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

class Language {
  final String code;
  final String name;
  final String nativeName;
  final String flag;

  const Language({
    required this.code,
    required this.name,
    required this.nativeName,
    required this.flag,
  });
}

class LanguageService extends ChangeNotifier {
  static const String _languageKey = 'selected_language';
  
  String _currentLanguage = 'en';
  
  static const List<Language> supportedLanguages = [
    Language(code: 'en', name: 'English', nativeName: 'English', flag: '🇺🇸'),
    Language(code: 'es', name: 'Spanish', nativeName: 'Español', flag: '🇪🇸'),
    Language(code: 'fr', name: 'French', nativeName: 'Français', flag: '🇫🇷'),
    Language(code: 'de', name: 'German', nativeName: 'Deutsch', flag: '🇩🇪'),
    Language(code: 'sw', name: 'Swahili', nativeName: 'Kiswahili', flag: '🇰🇪'),
    Language(code: 'zh', name: 'Chinese', nativeName: '中文', flag: '🇨🇳'),
    Language(code: 'ja', name: 'Japanese', nativeName: '日本語', flag: '🇯🇵'),
  ];

  String get currentLanguage => _currentLanguage;
  
  Language get currentLanguageObject {
    return supportedLanguages.firstWhere(
      (lang) => lang.code == _currentLanguage,
      orElse: () => supportedLanguages.first,
    );
  }

  Future<void> initializeLanguage() async {
    final prefs = await SharedPreferences.getInstance();
    _currentLanguage = prefs.getString(_languageKey) ?? 'en';
    notifyListeners();
  }

  Future<void> changeLanguage(String languageCode) async {
    if (_currentLanguage != languageCode) {
      _currentLanguage = languageCode;
      final prefs = await SharedPreferences.getInstance();
      await prefs.setString(_languageKey, languageCode);
      notifyListeners();
    }
  }

  String getTranslatedText(String defaultText, Map<String, String>? translations) {
    if (translations == null || _currentLanguage == 'en') {
      return defaultText;
    }
    
    return translations[_currentLanguage] ?? defaultText;
  }

  String getTranslatedRestaurantName(String defaultName, Map<String, String> translations) {
    final key = 'name_${_currentLanguage}';
    return translations[key] ?? defaultName;
  }

  String getTranslatedRestaurantDescription(String defaultDescription, Map<String, String> translations) {
    final key = 'description_${_currentLanguage}';
    return translations[key] ?? defaultDescription;
  }

  // App UI translations
  Map<String, Map<String, String>> get appTranslations => {
    'home': {
      'en': 'Home',
      'es': 'Inicio',
      'fr': 'Accueil',
      'de': 'Startseite',
      'sw': 'Nyumbani',
      'zh': '首页',
      'ja': 'ホーム',
    },
    'reservations': {
      'en': 'Reservations',
      'es': 'Reservaciones',
      'fr': 'Réservations',
      'de': 'Reservierungen',
      'sw': 'Uhifadhi',
      'zh': '预订',
      'ja': '予約',
    },
    'tips': {
      'en': 'Tips',
      'es': 'Consejos',
      'fr': 'Conseils',
      'de': 'Tipps',
      'sw': 'Vidokezo',
      'zh': '提示',
      'ja': 'ヒント',
    },
    'profile': {
      'en': 'Profile',
      'es': 'Perfil',
      'fr': 'Profil',
      'de': 'Profil',
      'sw': 'Wasifu',
      'zh': '个人资料',
      'ja': 'プロフィール',
    },
    'restaurants': {
      'en': 'Restaurants',
      'es': 'Restaurantes',
      'fr': 'Restaurants',
      'de': 'Restaurants',
      'sw': 'Migahawa',
      'zh': '餐厅',
      'ja': 'レストラン',
    },
    'menu': {
      'en': 'Menu',
      'es': 'Menú',
      'fr': 'Menu',
      'de': 'Menü',
      'sw': 'Menyu',
      'zh': '菜单',
      'ja': 'メニュー',
    },
    'details': {
      'en': 'Details',
      'es': 'Detalles',
      'fr': 'Détails',
      'de': 'Details',
      'sw': 'Maelezo',
      'zh': '详情',
      'ja': '詳細',
    },
    'cart': {
      'en': 'Cart',
      'es': 'Carrito',
      'fr': 'Panier',
      'de': 'Warenkorb',
      'sw': 'Kikapu',
      'zh': '购物车',
      'ja': 'カート',
    },
    'add_to_cart': {
      'en': 'Add to Cart',
      'es': 'Añadir al Carrito',
      'fr': 'Ajouter au Panier',
      'de': 'In den Warenkorb',
      'sw': 'Ongeza kwenye Kikapu',
      'zh': '加入购物车',
      'ja': 'カートに追加',
    },
    'book_table': {
      'en': 'Book Table',
      'es': 'Reservar Mesa',
      'fr': 'Réserver Table',
      'de': 'Tisch Reservieren',
      'sw': 'Hifadhi Meza',
      'zh': '预订餐桌',
      'ja': 'テーブルを予約',
    },
    'search_restaurants': {
      'en': 'Search restaurants...',
      'es': 'Buscar restaurantes...',
      'fr': 'Rechercher restaurants...',
      'de': 'Restaurants suchen...',
      'sw': 'Tafuta migahawa...',
      'zh': '搜索餐厅...',
      'ja': 'レストランを検索...',
    },
    'vegetarian': {
      'en': 'Vegetarian',
      'es': 'Vegetariano',
      'fr': 'Végétarien',
      'de': 'Vegetarisch',
      'sw': 'Mlaji Mimea',
      'zh': '素食',
      'ja': 'ベジタリアン',
    },
    'spicy': {
      'en': 'Spicy',
      'es': 'Picante',
      'fr': 'Épicé',
      'de': 'Scharf',
      'sw': 'Kali',
      'zh': '辛辣',
      'ja': '辛い',
    },
    'reviews': {
      'en': 'reviews',
      'es': 'reseñas',
      'fr': 'avis',
      'de': 'Bewertungen',
      'sw': 'mapitio',
      'zh': '评论',
      'ja': 'レビュー',
    },
    'opening_hours': {
      'en': 'Opening Hours',
      'es': 'Horarios',
      'fr': 'Horaires',
      'de': 'Öffnungszeiten',
      'sw': 'Masaa ya Ufunguzi',
      'zh': '营业时间',
      'ja': '営業時間',
    },
    'address': {
      'en': 'Address',
      'es': 'Dirección',
      'fr': 'Adresse',
      'de': 'Adresse',
      'sw': 'Anwani',
      'zh': '地址',
      'ja': '住所',
    },
    'phone': {
      'en': 'Phone',
      'es': 'Teléfono',
      'fr': 'Téléphone',
      'de': 'Telefon',
      'sw': 'Simu',
      'zh': '电话',
      'ja': '電話',
    },
    'subtotal': {
      'en': 'Subtotal',
      'es': 'Subtotal',
      'fr': 'Sous-total',
      'de': 'Zwischensumme',
      'sw': 'Jumla Ndogo',
      'zh': '小计',
      'ja': '小計',
    },
    'tax': {
      'en': 'Tax',
      'es': 'Impuesto',
      'fr': 'Taxe',
      'de': 'Steuer',
      'sw': 'Ushuru',
      'zh': '税费',
      'ja': '税金',
    },
    'total': {
      'en': 'Total',
      'es': 'Total',
      'fr': 'Total',
      'de': 'Gesamt',
      'sw': 'Jumla',
      'zh': '总计',
      'ja': '合計',
    },
  };

  String translate(String key) {
    return appTranslations[key]?[_currentLanguage] ?? key;
  }
}