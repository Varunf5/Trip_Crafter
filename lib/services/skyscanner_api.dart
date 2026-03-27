/// Skyscanner API integration for real-time flight data
/// Note: This uses mock data in demo. Real implementation requires API key from Skyscanner
class SkyscannerAPI {
  // API endpoint (demo uses mock data)
  static const String baseUrl = 'https://api.skyscanner.net/v1.0.0';
  // In production, use your actual Skyscanner API key
  static const String apiKey = 'YOUR_SKYSCANNER_API_KEY';

  /// Search for flights between two cities
  /// Returns list of flight options with prices and details
  static Future<List<FlightOption>> searchFlights({
    required String origin,
    required String destination,
    required DateTime departureDate,
    required int travelers,
    DateTime? returnDate,
  }) async {
    try {
      // For demo purposes, return mock flight data
      // In production, call real Skyscanner API
      return _getMockFlights(origin, destination, travelers);
    } catch (e) {
      // Fallback to mock data if API call fails
      return _getMockFlights(origin, destination, travelers);
    }
  }

  /// Get mock flight data for demo
  static List<FlightOption> _getMockFlights(
    String origin,
    String destination,
    int travelers,
  ) {
    return [
      FlightOption(
        airline: 'IndiGo',
        flightNumber: '6E-123',
        departure: '06:00',
        arrival: '09:30',
        duration: '3h 30m',
        pricePerPerson: 5500.0,
        totalPrice: 5500.0 * travelers,
        stops: 0,
        aircraft: 'Airbus A320',
        seatAvailable: 180,
        rating: 4.5,
      ),
      FlightOption(
        airline: 'Air India',
        flightNumber: 'AI-245',
        departure: '08:15',
        arrival: '11:45',
        duration: '3h 30m',
        pricePerPerson: 7200.0,
        totalPrice: 7200.0 * travelers,
        stops: 0,
        aircraft: 'Boeing 737',
        seatAvailable: 120,
        rating: 4.2,
      ),
      FlightOption(
        airline: 'SpiceJet',
        flightNumber: 'SG-456',
        departure: '10:30',
        arrival: '13:55',
        duration: '3h 25m',
        pricePerPerson: 4800.0,
        totalPrice: 4800.0 * travelers,
        stops: 0,
        aircraft: 'Boeing 737',
        seatAvailable: 200,
        rating: 4.1,
      ),
      FlightOption(
        airline: 'Go First',
        flightNumber: 'G8-789',
        departure: '14:00',
        arrival: '17:45',
        duration: '3h 45m',
        pricePerPerson: 4200.0,
        totalPrice: 4200.0 * travelers,
        stops: 0,
        aircraft: 'Airbus A320neo',
        seatAvailable: 150,
        rating: 3.9,
      ),
      FlightOption(
        airline: 'Vistara',
        flightNumber: 'UK-567',
        departure: '16:30',
        arrival: '20:00',
        duration: '3h 30m',
        pricePerPerson: 8500.0,
        totalPrice: 8500.0 * travelers,
        stops: 0,
        aircraft: 'Airbus A320neo',
        seatAvailable: 80,
        rating: 4.8,
      ),
      FlightOption(
        airline: 'Alliance Air',
        flightNumber: '9I-234',
        departure: '18:45',
        arrival: '22:30',
        duration: '3h 45m',
        pricePerPerson: 6500.0,
        totalPrice: 6500.0 * travelers,
        stops: 0,
        aircraft: 'ATR 72',
        seatAvailable: 70,
        rating: 3.8,
      ),
      FlightOption(
        airline: 'TruJet',
        flightNumber: 'TR-101',
        departure: '05:50',
        arrival: '08:20',
        duration: '2h 30m',
        pricePerPerson: 3900.0,
        totalPrice: 3900.0 * travelers,
        stops: 0,
        aircraft: 'ATR 72',
        seatAvailable: 60,
        rating: 3.9,
      ),
      FlightOption(
        airline: 'IndiGo',
        flightNumber: '6E-777',
        departure: '07:30',
        arrival: '10:00',
        duration: '2h 30m',
        pricePerPerson: 4700.0,
        totalPrice: 4700.0 * travelers,
        stops: 0,
        aircraft: 'Airbus A320',
        seatAvailable: 150,
        rating: 4.4,
      ),
      FlightOption(
        airline: 'Go First',
        flightNumber: 'G8-550',
        departure: '06:40',
        arrival: '09:10',
        duration: '2h 30m',
        pricePerPerson: 4300.0,
        totalPrice: 4300.0 * travelers,
        stops: 0,
        aircraft: 'A320neo',
        seatAvailable: 120,
        rating: 4.0,
      ),
    ];
  }

  /// Get flight details for booking
  static Future<Map<String, dynamic>> getFlightDetails(String flightNumber) async {
    // Mock implementation
    return {
      'flightNumber': flightNumber,
      'amenities': [
        'Free water and snacks',
        'In-flight entertainment',
        '23kg baggage allowance',
        'Seat selection available',
      ],
      'baggage': {
        'cabin': '7kg',
        'checked': '23kg',
      },
      'cancellation': 'Free cancellation 24 hours before departure',
      'policies': 'Standard airline policies apply',
    };
  }
}

/// Flight option model for search results
class FlightOption {
  final String airline;
  final String flightNumber;
  final String departure;
  final String arrival;
  final String duration;
  final double pricePerPerson;
  final double totalPrice;
  final int stops;
  final String aircraft;
  final int seatAvailable;
  final double rating;

  FlightOption({
    required this.airline,
    required this.flightNumber,
    required this.departure,
    required this.arrival,
    required this.duration,
    required this.pricePerPerson,
    required this.totalPrice,
    required this.stops,
    required this.aircraft,
    required this.seatAvailable,
    required this.rating,
  });

  factory FlightOption.fromJson(Map<String, dynamic> json) {
    return FlightOption(
      airline: json['airline'] ?? '',
      flightNumber: json['flightNumber'] ?? '',
      departure: json['departure'] ?? '',
      arrival: json['arrival'] ?? '',
      duration: json['duration'] ?? '',
      pricePerPerson: (json['pricePerPerson'] ?? 0).toDouble(),
      totalPrice: (json['totalPrice'] ?? 0).toDouble(),
      stops: json['stops'] ?? 0,
      aircraft: json['aircraft'] ?? '',
      seatAvailable: json['seatAvailable'] ?? 0,
      rating: (json['rating'] ?? 0).toDouble(),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'airline': airline,
      'flightNumber': flightNumber,
      'departure': departure,
      'arrival': arrival,
      'duration': duration,
      'pricePerPerson': pricePerPerson,
      'totalPrice': totalPrice,
      'stops': stops,
      'aircraft': aircraft,
      'seatAvailable': seatAvailable,
      'rating': rating,
    };
  }
}
