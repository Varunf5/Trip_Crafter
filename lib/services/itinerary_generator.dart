import '../models/models.dart';
import 'places_api.dart';

/// Itinerary Generator service that creates day-by-day trip plans
class ItineraryGenerator {
  /// Generate a complete itinerary for the trip (multi-day format)
  static Future<List<ItineraryDay>> generateItinerary({
    required String destination,
    required DateTime startDate,
    required DateTime endDate,
    required List<Place> places,
  }) async {
    // Simulate processing time
    await Future.delayed(const Duration(milliseconds: 1000));

    final itineraryDays = <ItineraryDay>[];
    final tripDays = endDate.difference(startDate).inDays + 1;

    // Distribute activities across days
    final placesPerDay = (places.length / tripDays).ceil();
    var placeIndex = 0;

    for (int day = 1; day <= tripDays; day++) {
      final currentDate = startDate.add(Duration(days: day - 1));
      final activities = <ItineraryActivity>[];

      // Time slots for each day
      // Limit daily activities to morning / early afternoon slots up to 01:30 PM
      final timeSlots = [
        '08:00 AM - 09:30 AM',
        '10:00 AM - 11:30 AM',
        '12:00 PM - 01:30 PM',
      ];

      // Assign activities for this day
      int activitiesToday = day == tripDays
          ? places.length - placeIndex
          : (placeIndex + placesPerDay <= places.length
              ? placesPerDay
              : places.length - placeIndex);

      for (int i = 0; i < activitiesToday && placeIndex < places.length; i++) {
        final place = places[placeIndex];
        final timeSlot = timeSlots[i % timeSlots.length];
        final cost = place.estimatedCost ?? 0.0;

        activities.add(
          ItineraryActivity(
            placeId: place.id,
            placeName: place.name,
            description: place.description,
            timeRange: timeSlot,
            cost: cost,
            imageUrl: place.imageUrls.isNotEmpty ? place.imageUrls[0] : null,
          ),
        );

        placeIndex++;
      }

      itineraryDays.add(
        ItineraryDay(
          day: day,
          date: currentDate,
          activities: activities,
        ),
      );
    }

    return itineraryDays;
  }
}
