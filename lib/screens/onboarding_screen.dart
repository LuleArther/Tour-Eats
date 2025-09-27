import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../services/language_service.dart';
import 'main_navigation_screen.dart';

class OnboardingScreen extends StatefulWidget {
  const OnboardingScreen({super.key});

  @override
  State<OnboardingScreen> createState() => _OnboardingScreenState();
}

class _OnboardingScreenState extends State<OnboardingScreen> {
  final PageController _pageController = PageController();
  int _currentPage = 0;

  final List<OnboardingPage> _pages = [
    OnboardingPage(
      icon: Icons.restaurant_menu,
      title: 'Discover Local Cuisine',
      description: 'Find authentic restaurants and explore diverse culinary experiences in your area.',
      titleTranslations: {
        'es': 'Descubre Cocina Local',
        'fr': 'Découvrez la Cuisine Locale',
        'de': 'Entdecke Lokale Küche',
      },
      descriptionTranslations: {
        'es': 'Encuentra restaurantes auténticos y explora diversas experiencias culinarias en tu área.',
        'fr': 'Trouvez des restaurants authentiques et explorez diverses expériences culinaires dans votre région.',
        'de': 'Finde authentische Restaurants und entdecke vielfältige kulinarische Erfahrungen in deiner Nähe.',
      },
    ),
    OnboardingPage(
      icon: Icons.language,
      title: 'Multilingual Menus',
      description: 'Browse menus in your preferred language with easy translation features.',
      titleTranslations: {
        'es': 'Menús Multilingües',
        'fr': 'Menus Multilingues',
        'de': 'Mehrsprachige Menüs',
      },
      descriptionTranslations: {
        'es': 'Navega por menús en tu idioma preferido con funciones de traducción fáciles.',
        'fr': 'Parcourez les menus dans votre langue préférée avec des fonctions de traduction faciles.',
        'de': 'Durchsuche Menüs in deiner bevorzugten Sprache mit einfachen Übersetzungsfunktionen.',
      },
    ),
    OnboardingPage(
      icon: Icons.book_online,
      title: 'Easy Reservations',
      description: 'Book tables effortlessly and manage your dining reservations in one place.',
      titleTranslations: {
        'es': 'Reservas Fáciles',
        'fr': 'Réservations Faciles',
        'de': 'Einfache Reservierungen',
      },
      descriptionTranslations: {
        'es': 'Reserva mesas sin esfuerzo y gestiona tus reservas de cena en un solo lugar.',
        'fr': 'Réservez des tables sans effort et gérez vos réservations de restaurant en un seul endroit.',
        'de': 'Buche Tische mühelos und verwalte deine Restaurantreservierungen an einem Ort.',
      },
    ),
    OnboardingPage(
      icon: Icons.tips_and_updates,
      title: 'Cultural Dining Tips',
      description: 'Learn local dining etiquette and customs to enhance your culinary journey.',
      titleTranslations: {
        'es': 'Consejos Culturales de Cena',
        'fr': 'Conseils Culturels de Restaurant',
        'de': 'Kulturelle Ess-Tipps',
      },
      descriptionTranslations: {
        'es': 'Aprende etiqueta local y costumbres para mejorar tu viaje culinario.',
        'fr': 'Apprenez l\'étiquette locale et les coutumes pour améliorer votre voyage culinaire.',
        'de': 'Lerne lokale Tischmanieren und Bräuche, um deine kulinarische Reise zu verbessern.',
      },
    ),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Column(
          children: [
            // Top language selector
            Padding(
              padding: const EdgeInsets.all(16.0),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.end,
                children: [
                  Consumer<LanguageService>(
                    builder: (context, languageService, child) {
                      return PopupMenuButton<String>(
                        icon: Row(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            Text(languageService.currentLanguageObject.flag),
                            const SizedBox(width: 5),
                            Text(
                              languageService.currentLanguageObject.code.toUpperCase(),
                              style: const TextStyle(fontWeight: FontWeight.bold),
                            ),
                            const Icon(Icons.arrow_drop_down),
                          ],
                        ),
                        onSelected: (String languageCode) {
                          languageService.changeLanguage(languageCode);
                        },
                        itemBuilder: (BuildContext context) {
                          return LanguageService.supportedLanguages.map((language) {
                            return PopupMenuItem<String>(
                              value: language.code,
                              child: Row(
                                children: [
                                  Text(language.flag),
                                  const SizedBox(width: 10),
                                  Text(language.nativeName),
                                ],
                              ),
                            );
                          }).toList();
                        },
                      );
                    },
                  ),
                ],
              ),
            ),
            // Page view
            Expanded(
              child: PageView.builder(
                controller: _pageController,
                itemCount: _pages.length,
                onPageChanged: (index) {
                  setState(() {
                    _currentPage = index;
                  });
                },
                itemBuilder: (context, index) {
                  return OnboardingPageWidget(page: _pages[index]);
                },
              ),
            ),
            // Page indicators
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: List.generate(
                _pages.length,
                (index) => Container(
                  margin: const EdgeInsets.symmetric(horizontal: 5),
                  width: _currentPage == index ? 20 : 10,
                  height: 10,
                  decoration: BoxDecoration(
                    color: _currentPage == index ? Colors.deepOrange : Colors.grey.shade300,
                    borderRadius: BorderRadius.circular(5),
                  ),
                ),
              ),
            ),
            // Bottom buttons
            Padding(
              padding: const EdgeInsets.all(20),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  if (_currentPage > 0)
                    TextButton(
                      onPressed: () {
                        _pageController.previousPage(
                          duration: const Duration(milliseconds: 300),
                          curve: Curves.easeInOut,
                        );
                      },
                      child: Text(
                        'Back',
                        style: TextStyle(color: Colors.grey.shade600),
                      ),
                    )
                  else
                    const SizedBox(),
                  ElevatedButton(
                    onPressed: () {
                      if (_currentPage == _pages.length - 1) {
                        // Navigate to main app
                        Navigator.of(context).pushReplacement(
                          MaterialPageRoute(
                            builder: (context) => const MainNavigationScreen(),
                          ),
                        );
                      } else {
                        _pageController.nextPage(
                          duration: const Duration(milliseconds: 300),
                          curve: Curves.easeInOut,
                        );
                      }
                    },
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.deepOrange,
                      foregroundColor: Colors.white,
                      padding: const EdgeInsets.symmetric(horizontal: 30, vertical: 15),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(25),
                      ),
                    ),
                    child: Text(
                      _currentPage == _pages.length - 1 
                          ? 'Get Started'
                          : 'Next',
                      style: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  @override
  void dispose() {
    _pageController.dispose();
    super.dispose();
  }
}

class OnboardingPage {
  final IconData icon;
  final String title;
  final String description;
  final Map<String, String> titleTranslations;
  final Map<String, String> descriptionTranslations;

  OnboardingPage({
    required this.icon,
    required this.title,
    required this.description,
    required this.titleTranslations,
    required this.descriptionTranslations,
  });
}

class OnboardingPageWidget extends StatelessWidget {
  final OnboardingPage page;

  const OnboardingPageWidget({super.key, required this.page});

  @override
  Widget build(BuildContext context) {
    return Consumer<LanguageService>(
      builder: (context, languageService, child) {
        return Padding(
          padding: const EdgeInsets.all(40),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              // Icon
              Container(
                width: 100,
                height: 100,
                decoration: BoxDecoration(
                  color: Colors.deepOrange.shade50,
                  borderRadius: BorderRadius.circular(25),
                ),
                child: Icon(
                  page.icon,
                  size: 50,
                  color: Colors.deepOrange,
                ),
              ),
              const SizedBox(height: 40),
              // Title
              Text(
                languageService.getTranslatedText(page.title, page.titleTranslations),
                style: const TextStyle(
                  fontSize: 28,
                  fontWeight: FontWeight.bold,
                  color: Colors.black87,
                ),
                textAlign: TextAlign.center,
              ),
              const SizedBox(height: 20),
              // Description
              Text(
                languageService.getTranslatedText(page.description, page.descriptionTranslations),
                style: TextStyle(
                  fontSize: 16,
                  color: Colors.grey.shade600,
                  height: 1.5,
                ),
                textAlign: TextAlign.center,
              ),
            ],
          ),
        );
      },
    );
  }
}