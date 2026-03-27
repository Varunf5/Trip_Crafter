import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../models/models.dart';
import '../services/services.dart';

/// Provider for fetching travel options based on search criteria
final travelOptionsProvider = FutureProvider.family<List<TravelOption>, TripSearch>((ref, search) async {
  return await TravelAPI.getTravelOptions(
    origin: search.origin,
    destination: search.destination,
    departureDate: search.startDate,
    mode: search.travelMode,
    travelers: search.numberOfTravelers,
  );
});

/// State for managing selected travel option
class TravelOptionsViewModel extends StateNotifier<TravelOption?> {
  TravelOptionsViewModel() : super(null);

  /// Select a travel option
  void selectTravelOption(TravelOption option) {
    state = option;
  }

  /// Clear selection
  void clearSelection() {
    state = null;
  }
}

/// Riverpod provider for TravelOptionsViewModel
final travelOptionsViewModelProvider = StateNotifierProvider<TravelOptionsViewModel, TravelOption?>(
  (ref) => TravelOptionsViewModel(),
);
