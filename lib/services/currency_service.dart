import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

class Currency {
  final String code;
  final String name;
  final String symbol;
  final double exchangeRateToUSD;

  const Currency({
    required this.code,
    required this.name,
    required this.symbol,
    required this.exchangeRateToUSD,
  });
}

class CurrencyService extends ChangeNotifier {
  static const String _currencyKey = 'selected_currency';
  
  String _currentCurrency = 'UGX';
  
  static const List<Currency> supportedCurrencies = [
    Currency(code: 'UGX', name: 'Ugandan Shilling', symbol: 'UGX', exchangeRateToUSD: 3700.0),
    Currency(code: 'KSH', name: 'Kenyan Shilling', symbol: 'KSH', exchangeRateToUSD: 129.0),
    Currency(code: 'USD', name: 'US Dollar', symbol: '\$', exchangeRateToUSD: 1.0),
    Currency(code: 'EUR', name: 'Euro', symbol: '€', exchangeRateToUSD: 0.85),
    Currency(code: 'GBP', name: 'British Pound', symbol: '£', exchangeRateToUSD: 0.73),
    Currency(code: 'CNY', name: 'Chinese Yuan', symbol: '¥', exchangeRateToUSD: 7.2),
    Currency(code: 'JPY', name: 'Japanese Yen', symbol: '¥', exchangeRateToUSD: 110.0),
  ];

  String get currentCurrency => _currentCurrency;
  
  Currency get currentCurrencyObject {
    return supportedCurrencies.firstWhere(
      (currency) => currency.code == _currentCurrency,
      orElse: () => supportedCurrencies.first,
    );
  }

  Future<void> initializeCurrency() async {
    final prefs = await SharedPreferences.getInstance();
    _currentCurrency = prefs.getString(_currencyKey) ?? 'UGX';
    notifyListeners();
  }

  Future<void> changeCurrency(String currencyCode) async {
    if (_currentCurrency != currencyCode) {
      _currentCurrency = currencyCode;
      final prefs = await SharedPreferences.getInstance();
      await prefs.setString(_currencyKey, currencyCode);
      notifyListeners();
    }
  }

  double convertFromUSD(double usdPrice) {
    final currency = currentCurrencyObject;
    return usdPrice * currency.exchangeRateToUSD;
  }

  String formatPrice(double usdPrice) {
    final currency = currentCurrencyObject;
    final convertedPrice = convertFromUSD(usdPrice);
    
    if (currency.code == 'UGX' || currency.code == 'KSH') {
      // For African currencies, show as whole numbers
      return '${currency.symbol} ${convertedPrice.toStringAsFixed(0)}';
    } else if (currency.code == 'JPY') {
      // Japanese Yen doesn't use decimals
      return '${currency.symbol}${convertedPrice.toStringAsFixed(0)}';
    } else {
      // Other currencies show 2 decimal places
      return '${currency.symbol}${convertedPrice.toStringAsFixed(2)}';
    }
  }

  String formatPriceWithoutSymbol(double usdPrice) {
    final currency = currentCurrencyObject;
    final convertedPrice = convertFromUSD(usdPrice);
    
    if (currency.code == 'UGX' || currency.code == 'KSH' || currency.code == 'JPY') {
      return convertedPrice.toStringAsFixed(0);
    } else {
      return convertedPrice.toStringAsFixed(2);
    }
  }
}