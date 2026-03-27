import '../models/models.dart';

/// Mock Travel API service that simulates real travel booking APIs
class TravelAPI {
  /// Fetch travel options based on search criteria
  /// Returns both onward and return journey options
  /// In a real app, this would call actual APIs like Skyscanner, Booking.com, etc.
  static Future<List<TravelOption>> getTravelOptions({
    required String origin,
    required String destination,
    required DateTime departureDate,
    required String mode,
    required int travelers,
  }) async {
    // Simulate network delay
    await Future.delayed(const Duration(milliseconds: 1500));

    // Mock data for different travel modes with expanded options
    final options = <TravelOption>[];
    
    if (mode == 'flight') {
      // Onward journey flights
      options.addAll([
        TravelOption(
          id: 'flight_1',
          mode: 'flight',
          provider: 'IndiGo Airlines',
          price: 5500.0 * travelers,
          durationHours: 2.5,
          departure: departureDate.add(const Duration(hours: 6)),
          arrival: departureDate.add(const Duration(hours: 8, minutes: 30)),
        ),
        TravelOption(
          id: 'flight_2',
          mode: 'flight',
          provider: 'Air India',
          price: 7200.0 * travelers,
          durationHours: 2.3,
          departure: departureDate.add(const Duration(hours: 8)),
          arrival: departureDate.add(const Duration(hours: 10, minutes: 18)),
        ),
        TravelOption(
          id: 'flight_3',
          mode: 'flight',
          provider: 'SpiceJet',
          price: 4800.0 * travelers,
          durationHours: 2.5,
          departure: departureDate.add(const Duration(hours: 10)),
          arrival: departureDate.add(const Duration(hours: 12, minutes: 30)),
        ),
        TravelOption(
          id: 'flight_4',
          mode: 'flight',
          provider: 'Go First (Budget)',
          price: 4200.0 * travelers,
          durationHours: 2.8,
          departure: departureDate.add(const Duration(hours: 12)),
          arrival: departureDate.add(const Duration(hours: 14, minutes: 48)),
        ),
        TravelOption(
          id: 'flight_5',
          mode: 'flight',
          provider: 'Vistara Premium',
          price: 8500.0 * travelers,
          durationHours: 2.2,
          departure: departureDate.add(const Duration(hours: 14)),
          arrival: departureDate.add(const Duration(hours: 16, minutes: 12)),
        ),
        TravelOption(
          id: 'flight_6',
          mode: 'flight',
          provider: 'Alliance Air Regional',
          price: 6500.0 * travelers,
          durationHours: 3.0,
          departure: departureDate.add(const Duration(hours: 16)),
          arrival: departureDate.add(const Duration(hours: 19)),
        ),
      ]);
      
      // Return journey flights (3 days after departure)
      final returnDate = departureDate.add(const Duration(days: 3));
      options.addAll([
        TravelOption(
          id: 'flight_return_1',
          mode: 'flight',
          provider: 'IndiGo Airlines (Return)',
          price: 5000.0 * travelers,
          durationHours: 2.5,
          departure: returnDate.add(const Duration(hours: 8)),
          arrival: returnDate.add(const Duration(hours: 10, minutes: 30)),
          isReturn: true,
          returnPrice: 5000.0 * travelers,
        ),
        TravelOption(
          id: 'flight_return_2',
          mode: 'flight',
          provider: 'Air India (Return)',
          price: 6800.0 * travelers,
          durationHours: 2.3,
          departure: returnDate.add(const Duration(hours: 10)),
          arrival: returnDate.add(const Duration(hours: 12, minutes: 18)),
          isReturn: true,
          returnPrice: 6800.0 * travelers,
        ),
        TravelOption(
          id: 'flight_return_3',
          mode: 'flight',
          provider: 'SpiceJet (Return)',
          price: 4500.0 * travelers,
          durationHours: 2.5,
          departure: returnDate.add(const Duration(hours: 14)),
          arrival: returnDate.add(const Duration(hours: 16, minutes: 30)),
          isReturn: true,
          returnPrice: 4500.0 * travelers,
        ),
      ]);
      
      return options;
    } else if (mode == 'train') {
      options.addAll([
        TravelOption(
          id: 'train_1',
          mode: 'train',
          provider: 'Local Express - General',
          price: 350.0 * travelers,
          durationHours: 10.0,
          departure: departureDate.add(const Duration(hours: 5)),
          arrival: departureDate.add(const Duration(hours: 15)),
        ),
        TravelOption(
          id: 'train_2',
          mode: 'train',
          provider: 'Express Mail - Sleeper',
          price: 550.0 * travelers,
          durationHours: 9.5,
          departure: departureDate.add(const Duration(hours: 18)),
          arrival: departureDate.add(const Duration(hours: 27, minutes: 30)),
        ),
        TravelOption(
          id: 'train_3',
          mode: 'train',
          provider: 'Shatabdi Express - AC',
          price: 1200.0 * travelers,
          durationHours: 5.5,
          departure: departureDate.add(const Duration(hours: 6)),
          arrival: departureDate.add(const Duration(hours: 11, minutes: 30)),
        ),
        TravelOption(
          id: 'train_4',
          mode: 'train',
          provider: 'Rajdhani Express - 1AC',
          price: 2500.0 * travelers,
          durationHours: 6.0,
          departure: departureDate.add(const Duration(hours: 8)),
          arrival: departureDate.add(const Duration(hours: 14)),
        ),
        TravelOption(
          id: 'train_5',
          mode: 'train',
          provider: 'Jan Shatabdi - 2AC',
          price: 850.0 * travelers,
          durationHours: 7.5,
          departure: departureDate.add(const Duration(hours: 7)),
          arrival: departureDate.add(const Duration(hours: 14, minutes: 30)),
        ),
        TravelOption(
          id: 'train_6',
          mode: 'train',
          provider: 'Premium Express - 3AC',
          price: 950.0 * travelers,
          durationHours: 8.0,
          departure: departureDate.add(const Duration(hours: 19)),
          arrival: departureDate.add(const Duration(hours: 27)),
        ),
      ]);
      
      // Return journey trains
      final returnDate = departureDate.add(const Duration(days: 3));
      options.addAll([
        TravelOption(
          id: 'train_return_1',
          mode: 'train',
          provider: 'Local Express - General (Return)',
          price: 350.0 * travelers,
          durationHours: 10.0,
          departure: returnDate.add(const Duration(hours: 7)),
          arrival: returnDate.add(const Duration(hours: 17)),
          isReturn: true,
          returnPrice: 350.0 * travelers,
        ),
        TravelOption(
          id: 'train_return_2',
          mode: 'train',
          provider: 'Shatabdi Express - AC (Return)',
          price: 1100.0 * travelers,
          durationHours: 5.5,
          departure: returnDate.add(const Duration(hours: 8)),
          arrival: returnDate.add(const Duration(hours: 13, minutes: 30)),
          isReturn: true,
          returnPrice: 1100.0 * travelers,
        ),
        TravelOption(
          id: 'train_return_3',
          mode: 'train',
          provider: 'Rajdhani Express - 1AC (Return)',
          price: 2300.0 * travelers,
          durationHours: 6.0,
          departure: returnDate.add(const Duration(hours: 15)),
          arrival: returnDate.add(const Duration(hours: 21)),
          isReturn: true,
          returnPrice: 2300.0 * travelers,
        ),
      ]);
      
      return options;
    } else if (mode == 'bus') {
      options.addAll([
        TravelOption(
          id: 'bus_1',
          mode: 'bus',
          provider: 'Mega Travels - Non AC',
          price: 350.0 * travelers,
          durationHours: 14.0,
          departure: departureDate.add(const Duration(hours: 6)),
          arrival: departureDate.add(const Duration(hours: 20)),
        ),
        TravelOption(
          id: 'bus_2',
          mode: 'bus',
          provider: 'RedBus - AC Coach',
          price: 600.0 * travelers,
          durationHours: 12.5,
          departure: departureDate.add(const Duration(hours: 8)),
          arrival: departureDate.add(const Duration(hours: 20, minutes: 30)),
        ),
        TravelOption(
          id: 'bus_3',
          mode: 'bus',
          provider: 'Volvo AC Sleeper',
          price: 900.0 * travelers,
          durationHours: 11.0,
          departure: departureDate.add(const Duration(hours: 7)),
          arrival: departureDate.add(const Duration(hours: 18)),
        ),
        TravelOption(
          id: 'bus_4',
          mode: 'bus',
          provider: 'SRS Travels - Sleeper',
          price: 750.0 * travelers,
          durationHours: 12.0,
          departure: departureDate.add(const Duration(hours: 18)),
          arrival: departureDate.add(const Duration(hours: 30)),
        ),
        TravelOption(
          id: 'bus_5',
          mode: 'bus',
          provider: 'FirstRide Express - AC',
          price: 650.0 * travelers,
          durationHours: 13.0,
          departure: departureDate.add(const Duration(hours: 9)),
          arrival: departureDate.add(const Duration(hours: 22)),
        ),
        TravelOption(
          id: 'bus_6',
          mode: 'bus',
          provider: 'Daewoo Premium - Luxury',
          price: 1200.0 * travelers,
          durationHours: 10.5,
          departure: departureDate.add(const Duration(hours: 10)),
          arrival: departureDate.add(const Duration(hours: 20, minutes: 30)),
        ),
      ]);
      
      // Return journey buses
      final returnDate = departureDate.add(const Duration(days: 3));
      options.addAll([
        TravelOption(
          id: 'bus_return_1',
          mode: 'bus',
          provider: 'Mega (Return)',
          price: 300.0 * travelers,
          durationHours: 12.0,
          departure: returnDate.add(const Duration(hours: 7)),
          arrival: returnDate.add(const Duration(hours: 19)),
          isReturn: true,
          returnPrice: 300.0 * travelers,
        ),
        TravelOption(
          id: 'bus_return_2',
          mode: 'bus',
          provider: 'Volvo (Return)',
          price: 850.0 * travelers,
          durationHours: 11.0,
          departure: returnDate.add(const Duration(hours: 9)),
          arrival: returnDate.add(const Duration(hours: 20)),
          isReturn: true,
          returnPrice: 850.0 * travelers,
        ),
        TravelOption(
          id: 'bus_return_3',
          mode: 'bus',
          provider: 'SRS (Return)',
          price: 700.0 * travelers,
          durationHours: 11.5,
          departure: returnDate.add(const Duration(hours: 10)),
          arrival: returnDate.add(const Duration(hours: 21, minutes: 30)),
          isReturn: true,
          returnPrice: 700.0 * travelers,
        ),
      ]);
      
      return options;
    } else {
      // car mode (rental)
      return [
        TravelOption(
          id: 'car_1',
          mode: 'car',
          provider: 'Economy Car Rental',
          price: 2000.0,
          durationHours: 8.0,
          departure: departureDate.add(const Duration(hours: 6)),
          arrival: departureDate.add(const Duration(hours: 14)),
        ),
        TravelOption(
          id: 'car_2',
          mode: 'car',
          provider: 'Sedan Premium Rental',
          price: 3500.0,
          durationHours: 8.0,
          departure: departureDate.add(const Duration(hours: 7)),
          arrival: departureDate.add(const Duration(hours: 15)),
        ),
        TravelOption(
          id: 'car_3',
          mode: 'car',
          provider: 'SUV with Driver',
          price: 4500.0,
          durationHours: 8.0,
          departure: departureDate.add(const Duration(hours: 8)),
          arrival: departureDate.add(const Duration(hours: 16)),
        ),
      ];
    }
  }
}

