import 'itinerary_activity.dart';

/// Represents a single day in the trip itinerary
class ItineraryDay {
  final int day;
  final DateTime date;
  final List<ItineraryActivity> activities;

  ItineraryDay({
    required this.day,
    required this.date,
    required this.activities,
  });

  /// Create a copy of the itinerary day with modified fields
  ItineraryDay copyWith({
    int? day,
    DateTime? date,
    List<ItineraryActivity>? activities,
  }) {
    return ItineraryDay(
      day: day ?? this.day,
      date: date ?? this.date,
      activities: activities ?? this.activities,
    );
  }

  @override
  String toString() =>
      'ItineraryDay(day: $day, date: $date, activities: ${activities.length} items)';
}
