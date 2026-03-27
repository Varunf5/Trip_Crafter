import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../models/models.dart';
import '../services/places_api.dart';
import '../services/itinerary_generator.dart';

/// Provider for fetching places for a destination
final placesProvider = FutureProvider.family<List<Place>, String>((ref, destination) async {
  return await PlacesAPI.getPlacesForDestination(destination, 7);
});

/// Provider for generating complete itinerary
final itineraryProvider = FutureProvider.family<List<ItineraryDay>, (String, DateTime, DateTime, List<Place>)>(
  (ref, params) async {
    final (destination, startDate, endDate, places) = params;
    return await ItineraryGenerator.generateItinerary(
      destination: destination,
      startDate: startDate,
      endDate: endDate,
      places: places,
    );
  },
);

/// State for managing expanded day selection
class ItineraryViewModel extends StateNotifier<int?> {
  ItineraryViewModel() : super(null);

  /// Toggle day expansion
  void toggleDay(int day) {
    state = state == day ? null : day;
  }

  /// Expand specific day
  void expandDay(int day) {
    state = day;
  }

  /// Collapse all days
  void collapseAll() {
    state = null;
  }
}

/// Riverpod provider for ItineraryViewModel
final itineraryViewModelProvider = StateNotifierProvider<ItineraryViewModel, int?>(
  (ref) => ItineraryViewModel(),
);
