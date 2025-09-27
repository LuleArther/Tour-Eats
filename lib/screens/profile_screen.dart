import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../services/language_service.dart';
import '../services/currency_service.dart';

class ProfileScreen extends StatelessWidget {
  const ProfileScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Consumer2<LanguageService, CurrencyService>(
      builder: (context, languageService, currencyService, child) {
        return Scaffold(
          appBar: AppBar(
            title: Text(
              languageService.translate('profile'),
              style: const TextStyle(
                fontWeight: FontWeight.bold,
                color: Colors.white,
              ),
            ),
            backgroundColor: Colors.deepOrange,
          ),
          body: SingleChildScrollView(
            padding: const EdgeInsets.all(20),
            child: Column(
              children: [
                // Profile header
                Container(
                  padding: const EdgeInsets.all(20),
                  decoration: BoxDecoration(
                    gradient: LinearGradient(
                      colors: [
                        Colors.deepOrange.shade400,
                        Colors.deepOrange.shade600,
                      ],
                    ),
                    borderRadius: BorderRadius.circular(16),
                  ),
                  child: Column(
                    children: [
                      CircleAvatar(
                        radius: 40,
                        backgroundColor: Colors.white,
                        child: Icon(
                          Icons.person,
                          size: 50,
                          color: Colors.deepOrange.shade600,
                        ),
                      ),
                      const SizedBox(height: 16),
                      const Text(
                        'Tourist User',
                        style: TextStyle(
                          fontSize: 24,
                          fontWeight: FontWeight.bold,
                          color: Colors.white,
                        ),
                      ),
                      const Text(
                        'Exploring the world, one meal at a time',
                        style: TextStyle(
                          fontSize: 14,
                          color: Colors.white70,
                        ),
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 30),
                
                // Settings sections
                _buildSettingsSection(
                  title: 'Language & Currency',
                  children: [
                    _buildLanguageSelector(languageService),
                    _buildCurrencySelector(currencyService),
                  ],
                ),
                const SizedBox(height: 20),
                
                _buildSettingsSection(
                  title: 'Account',
                  children: [
                    _buildSettingsItem(
                      icon: Icons.person_outline,
                      title: 'Edit Profile',
                      subtitle: 'Update your personal information',
                      onTap: () => _showComingSoonDialog(context),
                    ),
                    _buildSettingsItem(
                      icon: Icons.notifications_outlined,
                      title: 'Notifications',
                      subtitle: 'Manage your notification preferences',
                      onTap: () => _showComingSoonDialog(context),
                    ),
                  ],
                ),
                const SizedBox(height: 20),
                
                _buildSettingsSection(
                  title: 'Dining Preferences',
                  children: [
                    _buildSettingsItem(
                      icon: Icons.restaurant_menu,
                      title: 'Dietary Restrictions',
                      subtitle: 'Set your dietary preferences',
                      onTap: () => _showComingSoonDialog(context),
                    ),
                    _buildSettingsItem(
                      icon: Icons.favorite_outline,
                      title: 'Favorite Cuisines',
                      subtitle: 'Italian, Japanese, Mexican',
                      onTap: () => _showComingSoonDialog(context),
                    ),
                  ],
                ),
                const SizedBox(height: 20),
                
                _buildSettingsSection(
                  title: 'Support',
                  children: [
                    _buildSettingsItem(
                      icon: Icons.help_outline,
                      title: 'Help & FAQ',
                      subtitle: 'Get answers to common questions',
                      onTap: () => _showComingSoonDialog(context),
                    ),
                    _buildSettingsItem(
                      icon: Icons.feedback_outlined,
                      title: 'Send Feedback',
                      subtitle: 'Share your thoughts with us',
                      onTap: () => _showComingSoonDialog(context),
                    ),
                    _buildSettingsItem(
                      icon: Icons.info_outline,
                      title: 'About TourEats',
                      subtitle: 'Version 1.0.0',
                      onTap: () => _showAboutDialog(context),
                    ),
                  ],
                ),
                const SizedBox(height: 40),
                
                // Demo notice
                Container(
                  padding: const EdgeInsets.all(16),
                  decoration: BoxDecoration(
                    color: Colors.blue.shade50,
                    borderRadius: BorderRadius.circular(12),
                    border: Border.all(color: Colors.blue.shade200),
                  ),
                  child: Row(
                    children: [
                      Icon(
                        Icons.info,
                        color: Colors.blue.shade700,
                      ),
                      const SizedBox(width: 12),
                      Expanded(
                        child: Text(
                          'This is a demo app showcasing multilingual restaurant features for tourists.',
                          style: TextStyle(
                            color: Colors.blue.shade700,
                            fontSize: 14,
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        );
      },
    );
  }

  Widget _buildSettingsSection({
    required String title,
    required List<Widget> children,
  }) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Padding(
          padding: const EdgeInsets.only(left: 4, bottom: 12),
          child: Text(
            title,
            style: TextStyle(
              fontSize: 16,
              fontWeight: FontWeight.bold,
              color: Colors.grey.shade700,
            ),
          ),
        ),
        Card(
          elevation: 2,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(12),
          ),
          child: Column(
            children: children,
          ),
        ),
      ],
    );
  }

  Widget _buildSettingsItem({
    required IconData icon,
    required String title,
    required String subtitle,
    required VoidCallback onTap,
  }) {
    return ListTile(
      leading: Icon(icon, color: Colors.deepOrange),
      title: Text(
        title,
        style: const TextStyle(
          fontWeight: FontWeight.w500,
        ),
      ),
      subtitle: Text(subtitle),
      trailing: const Icon(Icons.arrow_forward_ios, size: 16),
      onTap: onTap,
    );
  }

  Widget _buildLanguageSelector(LanguageService languageService) {
    return ListTile(
      leading: const Icon(Icons.language, color: Colors.deepOrange),
      title: const Text(
        'App Language',
        style: TextStyle(fontWeight: FontWeight.w500),
      ),
      subtitle: Text(languageService.currentLanguageObject.nativeName),
      trailing: PopupMenuButton<String>(
        icon: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Text(languageService.currentLanguageObject.flag),
            const SizedBox(width: 4),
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
                  const SizedBox(width: 12),
                  Text(language.nativeName),
                  if (language.code == languageService.currentLanguage)
                    const Padding(
                      padding: EdgeInsets.only(left: 12),
                      child: Icon(Icons.check, color: Colors.green),
                    ),
                ],
              ),
            );
          }).toList();
        },
      ),
    );
  }

  Widget _buildCurrencySelector(CurrencyService currencyService) {
    return ListTile(
      leading: const Icon(Icons.monetization_on, color: Colors.deepOrange),
      title: const Text(
        'Currency',
        style: TextStyle(fontWeight: FontWeight.w500),
      ),
      subtitle: Text('${currencyService.currentCurrencyObject.name} (${currencyService.currentCurrencyObject.symbol})'),
      trailing: PopupMenuButton<String>(
        icon: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Text(currencyService.currentCurrencyObject.symbol),
            const SizedBox(width: 4),
            const Icon(Icons.arrow_drop_down),
          ],
        ),
        onSelected: (String currencyCode) {
          currencyService.changeCurrency(currencyCode);
        },
        itemBuilder: (BuildContext context) {
          return CurrencyService.supportedCurrencies.map((currency) {
            return PopupMenuItem<String>(
              value: currency.code,
              child: Row(
                children: [
                  Text(currency.symbol),
                  const SizedBox(width: 12),
                  Text('${currency.code} - ${currency.name}'),
                  if (currency.code == currencyService.currentCurrency)
                    const Padding(
                      padding: EdgeInsets.only(left: 12),
                      child: Icon(Icons.check, color: Colors.green),
                    ),
                ],
              ),
            );
          }).toList();
        },
      ),
    );
  }

  void _showComingSoonDialog(BuildContext context) {
    showDialog(
      context: context,
      builder: (BuildContext context) {
        return AlertDialog(
          title: const Text('Coming Soon!'),
          content: const Text(
            'This feature will be available in a future version of the app.',
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.of(context).pop(),
              child: const Text('OK'),
            ),
          ],
        );
      },
    );
  }

  void _showAboutDialog(BuildContext context) {
    showAboutDialog(
      context: context,
      applicationName: 'TourEats',
      applicationVersion: '1.0.0',
      applicationIcon: Container(
        width: 60,
        height: 60,
        decoration: BoxDecoration(
          color: Colors.deepOrange,
          borderRadius: BorderRadius.circular(15),
        ),
        child: const Icon(
          Icons.restaurant,
          color: Colors.white,
          size: 30,
        ),
      ),
      children: [
        const Text(
          'Your multilingual culinary guide for exploring restaurants around the world.',
        ),
        const SizedBox(height: 16),
        const Text(
          'Features:',
          style: TextStyle(fontWeight: FontWeight.bold),
        ),
        const Text('• Multi-language menu translation'),
        const Text('• Restaurant discovery and reviews'),
        const Text('• Table reservations'),
        const Text('• Order management'),
        const Text('• Cultural dining tips'),
      ],
    );
  }
}