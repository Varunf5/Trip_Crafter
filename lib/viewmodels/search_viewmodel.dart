import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../models/models.dart';
import '../services/services.dart';

/// Provider for managing search form state
class SearchViewModel extends StateNotifier<TripSearch?> {
  SearchViewModel() : super(null);

  /// Update origin city
  void setOrigin(String origin) {
    if (state != null) {
      state = state!.copyWith(origin: origin);
    }
  }

  /// Update destination city
  void setDestination(String destination) {
    if (state != null) {
      state = state!.copyWith(destination: destination);
    }
  }

  /// Update travel mode
  void setTravelMode(String mode) {
    if (state != null) {
      state = state!.copyWith(travelMode: mode);
    }
  }

  /// Update start date
  void setStartDate(DateTime date) {
    if (state != null) {
      state = state!.copyWith(startDate: date);
    }
  }

  /// Update end date
  void setEndDate(DateTime date) {
    if (state != null) {
      state = state!.copyWith(endDate: date);
    }
  }

  /// Update budget
  void setBudget(double budget) {
    if (state != null) {
      state = state!.copyWith(budget: budget);
    }
  }

  /// Update number of travelers
  void setNumberOfTravelers(int travelers) {
    if (state != null) {
      state = state!.copyWith(numberOfTravelers: travelers);
    }
  }

  /// Initialize search with default values
  void initializeSearch() {
    final now = DateTime.now();
    state = TripSearch(
      origin: 'New York',
      destination: 'Paris',
      startDate: now.add(const Duration(days: 1)),
      endDate: now.add(const Duration(days: 8)),
      travelMode: 'flight',
      budget: 5000.0,
      numberOfTravelers: 1,
    );
  }

  /// Reset search form
  void resetSearch() {
    state = null;
  }
}

/// Riverpod provider for SearchViewModel
final searchViewModelProvider = StateNotifierProvider<SearchViewModel, TripSearch?>(
  (ref) => SearchViewModel()..initializeSearch(),
);
