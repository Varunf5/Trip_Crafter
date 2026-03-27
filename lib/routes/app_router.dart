import 'package:flutter/material.dart';
import '../models/models.dart';
import '../screens/screens.dart';

/// App router configuration with named routes
class AppRouter {
  static Route<dynamic> generateRoute(RouteSettings settings) {
    switch (settings.name) {
      case '/':
        return MaterialPageRoute(
          builder: (_) => const LoginScreen(),
        );
      case '/home':
        return MaterialPageRoute(
          builder: (_) => const HomeScreen(),
        );
      case '/profile':
        return MaterialPageRoute(
          builder: (_) => const ProfileScreen(),
        );
      case '/travel-options':
        return MaterialPageRoute(
          builder: (_) => const TravelOptionsScreen(),
        );
      case '/itinerary':
        return MaterialPageRoute(
          builder: (_) => const ItineraryScreen(),
        );
      case '/cart-summary':
        final args = settings.arguments as Map<String, dynamic>? ?? {};
        return MaterialPageRoute(
          builder: (_) => CartSummaryScreen(
            destination: args['destination'] ?? 'Delhi',
            startDate: args['startDate'] ?? DateTime.now(),
            endDate: args['endDate'] ?? DateTime.now().add(const Duration(days: 3)),
            numberOfTravelers: args['numberOfTravelers'] ?? 2,
            tripBudget: args['tripBudget'] ?? 50000,
            selectedTravel: args['selectedTravel'],
            selectedHotel: args['selectedHotel'],
            hotelTotalCost: args['hotelTotalCost'],
          ),
        );
      case '/place-details':
        final place = settings.arguments as Place;
        return MaterialPageRoute(
          builder: (_) => PlaceDetailsScreen(place: place),
        );
      case '/settings':
        return MaterialPageRoute(
          builder: (_) => const SettingsScreen(),
        );
        case '/hotels':
          final args = settings.arguments as Map<String, dynamic>? ?? {};
          return MaterialPageRoute(
            builder: (_) => HotelsScreen(
              destination: args['destination'] ?? 'Delhi',
              checkIn: args['checkIn'] ?? DateTime.now(),
              checkOut: args['checkOut'] ?? DateTime.now().add(const Duration(days: 3)),
              rooms: args['rooms'] ?? 1,
              guests: args['guests'] ?? 2,
              maxBudget: args['maxBudget'],
            ),
          );
        case '/ai-recommendations':
          final args = settings.arguments as Map<String, dynamic>? ?? {};
          return MaterialPageRoute(
            builder: (_) => AIRecommendationsScreen(
              fromCity: args['fromCity'] ?? 'Delhi',
              toCity: args['toCity'] ?? 'Mumbai',
              budget: args['budget'] ?? 60000,
              travelers: args['travelers'] ?? 2,
              days: args['days'] ?? 5,
              season: args['season'] ?? 'winter',
              interests: args['interests'] ?? [],
            ),
          );
      default:
        return MaterialPageRoute(
          builder: (_) => Scaffold(
            appBar: AppBar(title: const Text('Error')),
            body: Center(
              child: Text('No route defined for ${settings.name}'),
            ),
          ),
        );
    }
  }
}
