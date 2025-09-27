# TourEats - Multilingual Restaurant Mobile Application 🍽️🌍

**A frontend-only MVP of a multilingual restaurant app for tourists built with Flutter & Dart**

## 📱 App Overview

TourEats is a comprehensive mobile application designed specifically for tourists to discover, explore, and interact with restaurants in foreign destinations. The app features multilingual support, making it easy for travelers to navigate local dining scenes regardless of language barriers.

## ✨ Key Features

### 🏠 Core Features
- **Splash Screen & Onboarding**: Welcome experience with walkthrough for new users
- **Restaurant Discovery**: Browse local restaurants with rich details and imagery
- **Multilingual Menus**: View restaurant menus translated into 4 languages (English, Spanish, French, German)
- **Restaurant Details**: Comprehensive information including hours, location, contact details
- **Table Reservations**: Easy-to-use booking system with date/time picker
- **Order Management**: Shopping cart functionality with item management
- **Cultural Dining Tips**: Educational content about local dining etiquette and customs

### 🌐 Multilingual Support
- **4 Language Support**: English, Spanish, French, German
- **Real-time Translation**: Switch languages instantly across the entire app
- **Localized Menu Items**: Restaurant menus translated with cultural context
- **Cultural Dining Tips**: Etiquette guides in user's preferred language

### 🎨 User Experience
- **Modern Material Design**: Clean, intuitive interface following Material 3 guidelines
- **Responsive Layout**: Optimized for both Android and iOS devices
- **Smooth Animations**: Engaging transitions and loading states
- **Cached Images**: Fast loading restaurant and food imagery from Unsplash

## 🏗️ Technical Architecture

### 📂 Project Structure
```
lib/
├── models/          # Data models (Restaurant, MenuItem, Cart, Reservation)
├── screens/         # UI screens and pages
├── widgets/         # Reusable UI components
├── services/        # Business logic and data services
├── utils/           # Helper functions and utilities
└── main.dart        # App entry point

assets/
├── data/            # Mock JSON data files
└── images/          # Local image assets
```

### 🛠️ Tech Stack
- **Framework**: Flutter 3.7.2+
- **Language**: Dart
- **State Management**: Provider pattern
- **HTTP Client**: http package for API calls (future use)
- **Image Caching**: cached_network_image
- **Local Storage**: shared_preferences
- **UI Design**: Material 3 components

### 📦 Key Dependencies
```yaml
dependencies:
  flutter:
    sdk: flutter
  provider: ^6.1.2
  http: ^1.2.2
  cached_network_image: ^3.4.0
  shared_preferences: ^2.3.2
  cupertino_icons: ^1.0.8
```

## 🚀 Getting Started

### Prerequisites
- Flutter SDK (3.7.2 or higher)
- Dart SDK
- Android Studio / VS Code with Flutter extensions
- Android/iOS device or emulator

### Installation
1. **Clone the repository**
   ```bash
   git clone https://github.com/yourusername/multilingual_restaurant_app.git
   cd multilingual_restaurant_app
   ```

2. **Install dependencies**
   ```bash
   flutter pub get
   ```

3. **Run the app**
   ```bash
   flutter run
   ```

### Building for Release
```bash
# Android APK
flutter build apk --release

# iOS (requires macOS and Xcode)
flutter build ios --release
```

## 📊 Sample Data

The app includes mock data for **3 sample restaurants**:

1. **La Bella Vista** 🇮🇹
   - Italian cuisine
   - Menu items: Margherita Pizza, Spaghetti Carbonara, Tiramisu
   - Rating: 4.5/5 (245 reviews)

2. **Sakura Sushi** 🇯🇵
   - Japanese cuisine  
   - Menu items: Salmon Nigiri, Dragon Roll, Miso Soup
   - Rating: 4.7/5 (189 reviews)

3. **Taco Fiesta** 🇲🇽
   - Mexican cuisine
   - Menu items: Carne Asada Tacos, Chicken Quesadilla, Guacamole & Chips
   - Rating: 4.3/5 (312 reviews)

## 🎯 App Flow

1. **Launch** → Splash screen with app branding
2. **Onboarding** → 4-step walkthrough explaining key features
3. **Language Selection** → Choose preferred language (persistent)
4. **Main Navigation** → Bottom tab bar with 4 sections:
   - **Home**: Restaurant discovery and search
   - **Reservations**: View and manage table bookings
   - **Tips**: Cultural dining etiquette guide
   - **Profile**: User settings and preferences

5. **Restaurant Details** → Tabbed interface:
   - **Menu**: Browse translated menu items with cart functionality
   - **Details**: Hours, location, contact information

6. **Booking Flow** → Reservation form with date/time picker
7. **Order Flow** → Shopping cart with checkout process

## 🔄 State Management

The app uses the **Provider pattern** for state management:

- **LanguageService**: Manages current language and translations
- **CartProvider**: Handles shopping cart state and operations
- **Local Storage**: Persists user preferences using SharedPreferences

## 🎨 UI/UX Design

### Design Principles
- **Tourist-Focused**: Designed specifically for travelers and tourists
- **Accessibility**: Clear typography, sufficient color contrast, intuitive navigation
- **Cultural Sensitivity**: Respectful representation of different cuisines and cultures
- **Responsive Design**: Adapts to different screen sizes and orientations

### Color Scheme
- **Primary**: Deep Orange (#FF5722) - Warm, inviting, food-associated
- **Surface**: Clean whites and light grays
- **Accent**: Complementary colors for status indicators and highlights

## 🌟 Future Enhancements

### Phase 2 Features
- **Backend Integration**: Connect to real restaurant APIs
- **User Authentication**: Personal accounts and preferences
- **GPS Integration**: Location-based restaurant discovery
- **Push Notifications**: Reservation reminders and special offers
- **Social Features**: Reviews, ratings, and photo sharing
- **Offline Mode**: Cached data for use without internet
- **More Languages**: Expand to 10+ supported languages
- **Accessibility**: Enhanced screen reader support and voice navigation

### Technical Improvements
- **Performance Optimization**: Image compression and lazy loading
- **Error Handling**: Comprehensive error states and retry mechanisms  
- **Testing**: Unit tests, integration tests, and UI tests
- **CI/CD Pipeline**: Automated testing and deployment
- **Analytics**: User behavior tracking and app performance monitoring

## 📱 Screenshots

*Note: As this is a code-only implementation, actual screenshots would be available when running the app*

| Feature | Description |
|---------|-------------|
| Splash Screen | App logo with loading animation |
| Onboarding | 4-step feature introduction |
| Home Screen | Restaurant list with search functionality |
| Restaurant Details | Tabbed view with menu and information |
| Language Selector | Dropdown menu with flag indicators |
| Reservation Form | Date/time picker with form validation |
| Shopping Cart | Item management with price calculation |
| Dining Tips | Cultural etiquette guides |
| Profile Settings | Language preferences and app information |

## 🤝 Contributing

This is a demo/MVP project showcasing Flutter development skills and multilingual app design. For educational purposes and portfolio demonstration.

## 📄 License

This project is created for educational and demonstration purposes. Not intended for commercial use.

## 🙏 Acknowledgments

- **Unsplash** for high-quality food and restaurant imagery
- **Material Design** for UI component guidelines
- **Flutter Community** for excellent packages and resources
- **Cultural Consultants** for authentic dining etiquette information

---

**Built with ❤️ using Flutter & Dart**

*TourEats - Exploring the world, one meal at a time* 🌍🍽️
