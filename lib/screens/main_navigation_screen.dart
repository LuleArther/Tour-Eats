import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../services/language_service.dart';
import 'home_screen.dart';
import 'reservations_screen.dart';
import 'dining_tips_screen.dart';
import 'profile_screen.dart';

class MainNavigationScreen extends StatefulWidget {
  const MainNavigationScreen({super.key});

  @override
  State<MainNavigationScreen> createState() => _MainNavigationScreenState();
}

class _MainNavigationScreenState extends State<MainNavigationScreen> {
  int _currentIndex = 0;

  final List<Widget> _screens = [
    const HomeScreen(),
    const ReservationsScreen(),
    const DiningTipsScreen(),
    const ProfileScreen(),
  ];

  @override
  Widget build(BuildContext context) {
    return Consumer<LanguageService>(
      builder: (context, languageService, child) {
        return Scaffold(
          body: IndexedStack(
            index: _currentIndex,
            children: _screens,
          ),
          bottomNavigationBar: BottomNavigationBar(
            currentIndex: _currentIndex,
            onTap: (index) {
              setState(() {
                _currentIndex = index;
              });
            },
            type: BottomNavigationBarType.fixed,
            selectedItemColor: Colors.deepOrange,
            unselectedItemColor: Colors.grey,
            items: [
              BottomNavigationBarItem(
                icon: const Icon(Icons.home),
                label: languageService.translate('home'),
              ),
              BottomNavigationBarItem(
                icon: const Icon(Icons.book_online),
                label: languageService.translate('reservations'),
              ),
              BottomNavigationBarItem(
                icon: const Icon(Icons.lightbulb),
                label: languageService.translate('tips'),
              ),
              BottomNavigationBarItem(
                icon: const Icon(Icons.person),
                label: languageService.translate('profile'),
              ),
            ],
          ),
        );
      },
    );
  }
}