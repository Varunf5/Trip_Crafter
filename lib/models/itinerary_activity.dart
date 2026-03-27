/// Activity within an itinerary day
class ItineraryActivity {
  final String placeId;
  final String placeName;
  final String description;
  final String timeRange;
  final double cost;
  final String? imageUrl;

  ItineraryActivity({
    required this.placeId,
    required this.placeName,
    required this.description,
    required this.timeRange,
    required this.cost,
    this.imageUrl,
  });

  /// Create a copy of the itinerary activity with modified fields
  ItineraryActivity copyWith({
    String? placeId,
    String? placeName,
    String? description,
    String? timeRange,
    double? cost,
    String? imageUrl,
  }) {
    return ItineraryActivity(
      placeId: placeId ?? this.placeId,
      placeName: placeName ?? this.placeName,
      description: description ?? this.description,
      timeRange: timeRange ?? this.timeRange,
      cost: cost ?? this.cost,
      imageUrl: imageUrl ?? this.imageUrl,
    );
  }

  @override
  String toString() =>
      'ItineraryActivity(placeId: $placeId, placeName: $placeName, timeRange: $timeRange, cost: $cost)';
}
