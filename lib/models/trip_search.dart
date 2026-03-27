/// Trip search criteria provided by the user
class TripSearch {
  final String origin;
  final String destination;
  final DateTime startDate;
  final DateTime endDate;
  final String travelMode; // flight, train, bus, car
  final double budget;
  final int numberOfTravelers;

  TripSearch({
    required this.origin,
    required this.destination,
    required this.startDate,
    required this.endDate,
    required this.travelMode,
    required this.budget,
    required this.numberOfTravelers,
  });

  /// Get the number of days for the trip
  int get tripDays => endDate.difference(startDate).inDays + 1;

  /// Create a copy of the trip search with modified fields
  TripSearch copyWith({
    String? origin,
    String? destination,
    DateTime? startDate,
    DateTime? endDate,
    String? travelMode,
    double? budget,
    int? numberOfTravelers,
  }) {
    return TripSearch(
      origin: origin ?? this.origin,
      destination: destination ?? this.destination,
      startDate: startDate ?? this.startDate,
      endDate: endDate ?? this.endDate,
      travelMode: travelMode ?? this.travelMode,
      budget: budget ?? this.budget,
      numberOfTravelers: numberOfTravelers ?? this.numberOfTravelers,
    );
  }

  @override
  String toString() =>
      'TripSearch(from: $origin, to: $destination, mode: $travelMode, budget: $budget, travelers: $numberOfTravelers)';
}
