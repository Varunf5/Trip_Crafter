# TripCrafter - Flutter Trip Planning App

A complete Flutter mobile application for planning trips with travel options, itineraries, and place recommendations.

## 📋 Features

### Core Functionality
- **Trip Search**: Enter origin, destination, dates, travel mode, budget, and number of travelers
- **Travel Options**: Browse 3+ travel options (flights, trains, buses, cars) with prices and durations
- **Itinerary Generator**: Automatic day-by-day itinerary based on trip dates
- **Place Recommendations**: Popular attractions with images, descriptions, and estimated costs
- **Settings**: Currency and theme preferences

### Screens
1. **Splash Screen** - Animated intro with app branding
2. **Home Screen** - Trip search form with all parameters
3. **Travel Options Screen** - Compare and select travel options
4. **Itinerary Screen** - Expandable day-by-day schedule
5. **Place Details Screen** - Image carousel and location details
6. **Settings Screen** - App preferences

### Design Features
- Material 3 design with clean, modern UI
- Smooth animations and transitions
- Responsive layout for all screen sizes
- Travel-themed color palette (blue, green, orange)
- Dark mode support

## 🏗️ Architecture

### MVVM Pattern
- **Models**: Data classes (TravelOption, Place, ItineraryDay, ItineraryActivity, TripSearch)
- **ViewModels**: State management using Riverpod
- **Views**: Screen widgets with consumer patterns

### State Management
- **Riverpod**: For reactive state management
- **StateNotifier**: For mutable state
- **FutureProvider**: For async operations

### Services (Mock APIs)
- **TravelAPI**: Returns flight, train, bus, car options
- **PlacesAPI**: Returns attractions with mock data for major cities
- **ItineraryGenerator**: Creates day-by-day activity schedules

## 📁 Project Structure

```
trip_crafter/
├── lib/
│   ├── main.dart
│   ├── models/
│   │   ├── travel_option.dart
│   │   ├── place.dart
│   │   ├── itinerary_activity.dart
│   │   ├── itinerary_day.dart
│   │   ├── trip_search.dart
│   │   └── models.dart
│   ├── services/
│   │   ├── travel_api.dart
│   │   ├── places_api.dart
│   │   ├── itinerary_generator.dart
│   │   └── services.dart
│   ├── viewmodels/
│   │   ├── search_viewmodel.dart
│   │   ├── travel_options_viewmodel.dart
│   │   ├── itinerary_viewmodel.dart
│   │   ├── settings_viewmodel.dart
│   │   └── viewmodels.dart
│   ├── screens/
│   │   ├── splash_screen.dart
│   │   ├── home_screen.dart
│   │   ├── travel_options_screen.dart
│   │   ├── itinerary_screen.dart
│   │   ├── place_details_screen.dart
│   │   ├── settings_screen.dart
│   │   └── screens.dart
│   ├── widgets/
│   │   ├── input_field.dart
│   │   ├── date_picker_widget.dart
│   │   ├── place_card.dart
│   │   ├── travel_option_card.dart
│   │   ├── itinerary_day_card.dart
│   │   └── widgets.dart
│   ├── routes/
│   │   └── app_router.dart
│   ├── theme/
│   │   └── app_theme.dart
│   └── constants/
├── pubspec.yaml
├── README.md
└── .gitignore
```

## 🚀 Getting Started

### Prerequisites
- Flutter 3.0+ installed
- Dart 3.0+ installed
- Android Studio or Xcode for running emulators

### Installation Steps

1. **Clone or extract the project**
   ```bash
   cd trip_crafter
   ```

2. **Install dependencies**
   ```bash
   flutter pub get
   ```

3. **Run the app**
   ```bash
   flutter run
   ```

   Or for specific device:
   ```bash
   flutter run -d chrome  # Web
   flutter run -d android # Android emulator
   flutter run -d ios     # iOS simulator
   ```

4. **Build for release**
   ```bash
   flutter build apk       # Android
   flutter build ios       # iOS
   flutter build web       # Web
   ```

## 📦 Dependencies

```yaml
flutter_riverpod: ^2.4.0        # State management
riverpod_annotation: ^2.1.0     # Annotations for Riverpod
intl: ^0.18.0                   # Internationalization & date formatting
cached_network_image: ^3.3.0    # Image caching
smooth_page_indicator: ^1.1.0   # Page indicators
google_fonts: ^4.0.0            # Google Fonts integration
```

## 🎨 Color Palette

| Color | Hex | Usage |
|-------|-----|-------|
| Primary Blue | #2196F3 | Main actions, headers |
| Secondary Green | #4CAF50 | Success, positive actions |
| Accent Orange | #FF9800 | Highlights |
| Dark Text | #333333 | Primary text |
| Light Text | #666666 | Secondary text |
| Light Gray | #F5F5F5 | Backgrounds |

## 🔄 User Flow

```
Splash Screen (2 seconds)
    ↓
Home Screen
    ↓ [Fill form & Plan Trip]
Travel Options Screen
    ↓ [Select option]
Itinerary Screen
    ↓ [View day details]
Place Details Screen (optional)
    ↓
Settings Screen (optional)
```

## 📊 Sample Data

### Travel Options
- **Airlines**: SkyWings, CloudFlare Airways, AeroJet Express
- **Train**: RailExpress, SpeediRail, ComfortTrain
- **Bus**: BusGo, FastRoute, LuxusBus
- **Car Rentals**: RentCar Plus, DriveEasy, CarConnect

### Featured Destinations
- **Paris**: Eiffel Tower, Louvre Museum, Notre-Dame, Arc de Triomphe, Versailles
- **Tokyo**: Senso-ji Temple, Tokyo Skytree, Shibuya Crossing, Meiji Shrine, Imperial Palace
- **New York**: Statue of Liberty, Central Park, Times Square, Empire State, Brooklyn Bridge
- **London**: Big Ben, Tower of London, British Museum, London Eye, Buckingham Palace

## 🔍 Key Implementation Details

### Mock Data System
- All APIs return deterministic mock data
- No real network calls required
- Realistic prices, times, and image URLs
- Configurable for easy testing

### Image Sources
- All images from Unsplash (free, high-quality)
- Cached using `cached_network_image`
- Fallback handling for load errors

### State Management
- Riverpod providers for reactive data flow
- StateNotifier for mutable state
- FutureProvider for async operations
- No manual setState() calls

### Navigation
- Named routes for type-safe navigation
- Route parameters for passing data
- Deep linking ready

## 🧪 Testing Tips

1. **Test trip search**
   - Fill all fields and tap "Plan My Trip"
   - Verify travel options load in ~1.5 seconds

2. **Test itinerary generation**
   - Select a travel option
   - Tap "Continue to Itinerary"
   - Expand days to see activities

3. **Test settings**
   - Toggle dark mode
   - Change currency
   - Reset to defaults

4. **Test place details**
   - Tap place images in itinerary
   - Swipe through image carousel
   - View coordinates

## 🐛 Troubleshooting

### Images not loading
- Check internet connection
- Verify image URLs are accessible
- Clear app cache: `flutter clean`

### State not updating
- Ensure using `ref.watch()` for consumption
- Use `ref.read()` only for one-time reads
- Check Riverpod DevTools for state inspection

### Navigation issues
- Verify route names in `app_router.dart`
- Check parameter passing in `pushNamed()`
- Use `Navigator.of(context)` with proper context

## 📝 Code Quality

- **Null Safety**: Full null safety enabled
- **Comments**: Well-documented code
- **Naming**: Clear, descriptive names
- **Organization**: Logical folder structure
- **No TODOs**: Complete implementation

## 🚀 Deployment

### Android
```bash
flutter build apk --release
# Find APK: build/app/outputs/flutter-apk/app-release.apk
```

### iOS
```bash
flutter build ios --release
# Use Xcode to deploy
```

### Web
```bash
flutter build web --release
# Upload build/web/ to hosting
```

## 📄 License

This is a demonstration project for educational purposes.

## 👤 Author

Created as a complete Flutter sample application showcasing MVVM architecture, Riverpod state management, and Material 3 design.

## 🔗 Useful Resources

- [Flutter Documentation](https://flutter.dev/docs)
- [Riverpod Documentation](https://riverpod.dev)
- [Material Design 3](https://m3.material.io)
- [Google Fonts](https://fonts.google.com)

---

**Happy Traveling! ✈️** 

Enjoy planning your perfect trips with TripCrafter!
