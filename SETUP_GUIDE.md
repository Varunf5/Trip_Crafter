# 🚀 TripCrafter Setup & Run Instructions

## Quick Start (5 minutes)

### Step 1: Install Flutter Dependencies
```bash
cd path/to/trip_crafter
flutter pub get
```

### Step 2: Run the App
```bash
# For Android/iOS emulator
flutter run

# For specific device
flutter run -d chrome      # Web browser
flutter run -d android     # Android emulator
flutter run -d ios         # iOS simulator
```

## Detailed Setup Instructions

### Windows/Mac/Linux Setup

1. **Verify Flutter Installation**
   ```bash
   flutter --version
   flutter doctor
   ```
   All items should show checkmarks (✓)

2. **Clone/Extract Project**
   ```bash
   git clone <repository-url>
   cd trip_crafter
   ```

3. **Get Dependencies**
   ```bash
   flutter pub get
   flutter pub upgrade  # Optional: update to latest versions
   ```

4. **Run on Emulator/Device**
   ```bash
   # List available devices
   flutter devices
   
   # Run app
   flutter run
   ```

5. **Run on Web**
   ```bash
   flutter run -d chrome --web-port 5000
   # Opens at http://localhost:5000
   ```

## Features to Test

### 🏠 Home Screen (Landing)
- Default values pre-filled:
  - Origin: New York
  - Destination: Paris
  - Dates: Tomorrow to +7 days
  - Mode: Flight
  - Budget: $5000
  - Travelers: 1

- **Try changing:**
  - Pick different cities
  - Select different travel modes (Flight/Train/Bus/Car)
  - Adjust dates with date picker
  - Change budget and traveler count
  - Tap "Plan My Trip"

### ✈️ Travel Options Screen
- Shows 3 travel options based on selections
- Each card displays:
  - Provider name & mode emoji
  - Price per person
  - Departure & arrival times
  - Duration in hours
  - Select button (becomes highlighted when selected)

- **Try selecting:**
  - Different options
  - Notice "Continue to Itinerary" button appears
  - Scroll down to see more options

### 📅 Itinerary Screen
- Shows day-by-day activity breakdown
- Each day card shows:
  - Day number and date
  - Number of activities
  - Expandable timeline

- **Try expanding days:**
  - Tap on day card header
  - See timeline of activities
  - Activity cards show:
    - Time range
    - Place name
    - Description
    - Estimated cost

### 🏛️ Place Details (Optional)
- Access by tapping on places in itinerary
- Image carousel with swipe & pagination
- Location coordinates
- Full description
- Cost information

### ⚙️ Settings Screen
- Access from home screen (gear icon)
- **Toggle Dark Mode**: Switch theme on/off
- **Change Currency**: USD, EUR, GBP, JPY
- **Reset Settings**: Back to defaults
- Shows app version and description

## Default Sample Trip

The app loads with a complete sample trip ready to explore:

```
From: New York → To: Paris
Dates: Tomorrow for 7 days
Mode: Flight
Budget: $5000 for 1 traveler
```

**Just tap "Plan My Trip"** to see the complete flow!

## Troubleshooting

### Issue: Packages not found
```bash
# Solution: Update packages
flutter pub get
flutter pub upgrade
flutter clean
flutter pub get
```

### Issue: Emulator not detected
```bash
# List available devices
flutter devices

# Launch Android emulator
emulator -list-avds
emulator -avd emulator_name
```

### Issue: Build errors
```bash
# Clean build
flutter clean
flutter pub get

# Rebuild
flutter run
```

### Issue: Images not showing
- App requires internet connection for image URLs
- Check connection and wait for images to load
- Images are cached after first load

### Issue: Hot reload not working
- Press 'R' in terminal to hot reload
- Press 'R' twice for hot restart
- Or use: `flutter run --hot`

## Build Commands

### Debug Build (Default)
```bash
flutter run        # Fastest, best for development
```

### Release Build (Production)

**Android:**
```bash
flutter build apk --release
# Output: build/app/outputs/flutter-apk/app-release.apk
```

**iOS:**
```bash
flutter build ios --release
# Use Xcode to deploy
```

**Web:**
```bash
flutter build web --release
# Output: build/web/
```

## Project Structure Quick Reference

```
lib/
├── main.dart                    # App entry point
├── models/                      # Data models
├── services/                    # Mock APIs
├── viewmodels/                  # State management (Riverpod)
├── screens/                     # UI screens
├── widgets/                     # Reusable components
├── routes/                      # Navigation
└── theme/                       # App styling
```

## Navigation Flow

```
/ (Splash) 
  ↓ (2 seconds)
/home (Home Screen)
  ↓ (Plan Trip)
/travel-options (Travel Options)
  ↓ (Select & Continue)
/itinerary (Itinerary)
  ↓ (Settings icon or home)
/settings (Settings)
```

## Performance Tips

1. **Clear Cache Periodically**
   ```bash
   flutter clean
   flutter pub get
   ```

2. **Use Release Mode for Testing**
   ```bash
   flutter run --release
   ```

3. **Enable DevTools**
   ```bash
   flutter pub global activate devtools
   devtools
   ```

## File Descriptions

| File | Purpose |
|------|---------|
| `main.dart` | App initialization with Riverpod & routing |
| `app_theme.dart` | Material 3 theme configuration |
| `*_screen.dart` | UI screens |
| `*_card.dart` | Reusable card widgets |
| `*_viewmodel.dart` | State management logic |
| `*_api.dart` | Mock service implementations |

## Common Tasks

### Change Default Trip Values
Edit: `lib/viewmodels/search_viewmodel.dart`
```dart
void initializeSearch() {
  final now = DateTime.now();
  state = TripSearch(
    origin: 'New York',        // ← Change here
    destination: 'Paris',      // ← Change here
    startDate: now.add(const Duration(days: 1)),
    endDate: now.add(const Duration(days: 8)),
    travelMode: 'flight',
    budget: 5000.0,
    numberOfTravelers: 1,
  );
}
```

### Add New Destination
Edit: `lib/services/places_api.dart`
```dart
'destination_name': [
  Place(
    id: 'unique_id',
    name: 'Attraction Name',
    description: 'Description',
    address: 'Address',
    imageUrls: ['url1', 'url2'],
    lat: 0.0,
    lng: 0.0,
    estimatedCost: 10.0,
  ),
]
```

### Customize Colors
Edit: `lib/theme/app_theme.dart`
```dart
class AppTheme {
  static const Color primaryColor = Color(0xFF2196F3);     // ← Change
  static const Color secondaryColor = Color(0xFF4CAF50);  // ← Change
  // ...
}
```

## Testing Checklist

- [ ] Splash screen animates
- [ ] Home screen loads with default values
- [ ] Date picker opens and selects dates
- [ ] Travel mode selection works
- [ ] "Plan My Trip" shows travel options
- [ ] Can select different travel options
- [ ] Itinerary screen shows days
- [ ] Days expand to show activities
- [ ] Settings page opens
- [ ] Currency selection works
- [ ] Dark mode toggle works
- [ ] Navigation back works throughout

## Need Help?

1. **Check Flutter Setup**
   ```bash
   flutter doctor -v
   ```

2. **View Recent Errors**
   ```bash
   flutter run -v
   ```

3. **Check Riverpod State**
   - Use Flutter DevTools to inspect state
   - Look at console output for warnings

4. **Common Flutter Issues**
   - https://flutter.dev/docs/testing/debugging

---

**Ready to run?** Execute: `flutter run` 🎉
