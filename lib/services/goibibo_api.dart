import 'dart:convert';

/// Goibibo API integration for hotels and buses
/// Note: Uses mock data in demo. Real implementation requires API key from Goibibo
class GoibiboAPI {
  static const String baseUrl = 'https://api.goibibo.com/api/v1';
  // In production, use your actual Goibibo API key
  static const String apiKey = 'YOUR_GOIBIBO_API_KEY';

  /// Search for hotels in a destination
  static Future<List<HotelOption>> searchHotels({
    required String destination,
    required DateTime checkInDate,
    required DateTime checkOutDate,
    required int rooms,
    required int guests,
    double? maxBudget,
  }) async {
    try {
      // Return mock hotel data
      return _getMockHotels(destination, maxBudget);
    } catch (e) {
      return _getMockHotels(destination, maxBudget);
    }
  }

  /// Get mock hotel data
  static List<HotelOption> _getMockHotels(String destination, double? maxBudget) {
    final allHotels = {
      'Delhi': [
        HotelOption(
          id: 'hotel_1',
          name: 'Taj Mahal Hotel',
          location: 'Connaught Place, New Delhi',
          rating: 4.8,
          reviews: 2540,
          pricePerNight: 8500,
          currency: 'INR',
          star: 5,
          amenities: [
            '🏊 Swimming pool',
            '🍽️ Multi-cuisine restaurant',
            '🏋️ Fitness center',
            '🛎️ 24/7 Room service',
            '📶 Free WiFi',
          ],
          imageUrl:
              'https://images.unsplash.com/photo-1566073771259-6a8506099945?w=800&q=80',
          availability: 5,
          description:
              'Luxury 5-star hotel with world-class amenities and services. Perfect for business and leisure travelers.',
        ),
        HotelOption(
          id: 'hotel_2',
          name: 'The Oberoi New Delhi',
          location: 'Diplomatic Enclave, New Delhi',
          rating: 4.7,
          reviews: 1890,
          pricePerNight: 7200,
          currency: 'INR',
          star: 5,
          amenities: [
            '🏊 Olympic-size pool',
            '🍽️ 3 restaurants',
            '🧖 Spa & wellness',
            '🏋️ State-of-art gym',
            '🎿 Sports facilities',
          ],
          imageUrl:
              'https://images.unsplash.com/photo-1564501049721-dde98b93d29e?w=800&q=80',
          availability: 8,
          description:
              'Premium 5-star hotel with elegant rooms and exceptional hospitality. Award-winning service.',
        ),
        HotelOption(
          id: 'hotel_3',
          name: 'Radisson Blu New Delhi',
          location: 'Paschim Vihar, New Delhi',
          rating: 4.4,
          reviews: 1250,
          pricePerNight: 4500,
          currency: 'INR',
          star: 4,
          amenities: [
            '🏊 Heated pool',
            '🍽️ 2 restaurants',
            '🏋️ Fitness center',
            '📶 High-speed WiFi',
            '🅿️ Free parking',
          ],
          imageUrl:
              'https://images.unsplash.com/photo-1561181286-d3fee7d55364?w=800&q=80',
          availability: 12,
          description:
              'Modern 4-star hotel with comfortable rooms and good business facilities.',
        ),
        HotelOption(
          id: 'hotel_4',
          name: 'Comfort Inn New Delhi',
          location: 'Dwarka, New Delhi',
          rating: 4.1,
          reviews: 850,
          pricePerNight: 2500,
          currency: 'INR',
          star: 3,
          amenities: [
            '🍽️ Restaurant',
            '📶 WiFi',
            '🅿️ Parking',
            '🛏️ Comfortable beds',
            '🧹 Daily housekeeping',
          ],
          imageUrl:
              'https://images.unsplash.com/photo-1559329007-40790c361539?w=800&q=80',
          availability: 20,
          description: 'Budget-friendly 3-star hotel with clean rooms and basic amenities.',
        ),
        HotelOption(
          id: 'hotel_5',
          name: 'Hotel Crown Palace',
          location: 'New Delhi Station Area',
          rating: 3.8,
          reviews: 450,
          pricePerNight: 1500,
          currency: 'INR',
          star: 2,
          amenities: [
            '📶 WiFi',
            '🏪 Front desk',
            '🛏️ Basic rooms',
            '🚿 Attached bathrooms',
          ],
          imageUrl:
              'https://images.unsplash.com/photo-1558618666-fcd25c85cd64?w=800&q=80',
          availability: 25,
          description: 'Economy hotel near railway station. Good for budget travelers.',
        ),
      ],
      'Mumbai': [
        HotelOption(
          id: 'hotel_m1',
          name: 'The Taj Mahal Palace Hotel',
          location: 'Colaba, Mumbai',
          rating: 4.9,
          reviews: 3200,
          pricePerNight: 12000,
          currency: 'INR',
          star: 5,
          amenities: [
            '🏖️ Beach access',
            '🍽️ 5 restaurants',
            '🏊 Infinity pool',
            '🧖 Luxury spa',
            '🚁 Helicopter tours',
          ],
          imageUrl:
              'https://images.unsplash.com/photo-1566073771259-6a8506099945?w=800&q=80',
          availability: 4,
          description:
              'Historic 5-star beachfront hotel. Iconic Mumbai landmark with world-class service.',
        ),
        HotelOption(
          id: 'hotel_m2',
          name: 'ITC Maratha Mumbai',
          location: 'Andheri East, Mumbai',
          rating: 4.6,
          reviews: 2100,
          pricePerNight: 6500,
          currency: 'INR',
          star: 4,
          amenities: [
            '🏊 Swimming pool',
            '🍽️ 3 restaurants',
            '🎰 Casino',
            '💼 Business center',
            '🅿️ Valet parking',
          ],
          imageUrl:
              'https://images.unsplash.com/photo-1564501049721-dde98b93d29e?w=800&q=80',
          availability: 10,
          description:
              'Premium business hotel with casino and entertainment options.',
        ),
        HotelOption(
          id: 'hotel_m3',
          name: 'Hyatt Regency Mumbai',
          location: 'Sakinaka, Mumbai',
          rating: 4.5,
          reviews: 1650,
          pricePerNight: 5800,
          currency: 'INR',
          star: 4,
          amenities: [
            '🏊 Pool',
            '🍽️ 2 restaurants',
            '🏋️ Fitness center',
            '🧖 Spa',
            '📶 WiFi',
          ],
          imageUrl:
              'https://images.unsplash.com/photo-1561181286-d3fee7d55364?w=800&q=80',
          availability: 8,
          description: 'Contemporary 4-star hotel with modern amenities.',
        ),
        HotelOption(
          id: 'hotel_m4',
          name: 'The Leela Mumbai',
          location: 'Girgaon, Mumbai',
          rating: 4.7,
          reviews: 2800,
          pricePerNight: 9500,
          currency: 'INR',
          star: 5,
          amenities: [
            '🏖️ Beach access',
            '🍽️ 4 restaurants',
            '🏊 Infinity pool',
            '🧖 Spa & wellness',
            '🎾 Sports facilities',
          ],
          imageUrl:
              'https://images.unsplash.com/photo-1566073771259-6a8506099945?w=800&q=80',
          availability: 6,
          description: 'Luxury 5-star beachfront resort with world-class amenities.',
        ),
        HotelOption(
          id: 'hotel_m5',
          name: 'JW Marriott Mumbai',
          location: 'Juhu, Mumbai',
          rating: 4.6,
          reviews: 2200,
          pricePerNight: 7000,
          currency: 'INR',
          star: 5,
          amenities: [
            '🏊 Pool',
            '🍽️ 3 restaurants',
            '🧖 Spa',
            '💼 Business facilities',
            '🅿️ Parking',
          ],
          imageUrl:
              'https://images.unsplash.com/photo-1559329007-40790c361539?w=800&q=80',
          availability: 9,
          description: 'Premium 5-star hotel with excellent service and amenities.',
        ),
      ],
      'Agra': [
        HotelOption(
          id: 'hotel_a1',
          name: 'ITC Mughal Hotel Agra',
          location: 'Taj Ganj, Agra',
          rating: 4.7,
          reviews: 1900,
          pricePerNight: 6200,
          currency: 'INR',
          star: 5,
          amenities: [
            '🏊 Pool',
            '🍽️ 3 restaurants',
            '🧖 Spa',
            '🎨 Art gallery',
            '📶 WiFi',
          ],
          imageUrl:
              'https://images.unsplash.com/photo-1566073771259-6a8506099945?w=800&q=80',
          availability: 5,
          description: 'Luxury hotel inspired by Mughal architecture near Taj Mahal.',
        ),
        HotelOption(
          id: 'hotel_a2',
          name: 'Oberoi Amarvilas Agra',
          location: 'Taj East Gate Road, Agra',
          rating: 4.8,
          reviews: 2400,
          pricePerNight: 8500,
          currency: 'INR',
          star: 5,
          amenities: [
            '🏊 Heated pool',
            '🍽️ 2 restaurants',
            '🧖 Ayurveda spa',
            '🎭 Cultural programs',
            '🌅 Taj view',
          ],
          imageUrl:
              'https://images.unsplash.com/photo-1564501049721-dde98b93d29e?w=800&q=80',
          availability: 4,
          description:
              'Iconic 5-star hotel with direct view of Taj Mahal from rooms.',
        ),
        HotelOption(
          id: 'hotel_a3',
          name: 'Radisson Blu Agra',
          location: 'Fatehabad Road, Agra',
          rating: 4.4,
          reviews: 1100,
          pricePerNight: 4200,
          currency: 'INR',
          star: 4,
          amenities: [
            '🏊 Pool',
            '🍽️ 2 restaurants',
            '🏋️ Gym',
            '📶 WiFi',
            '🚗 Transfers',
          ],
          imageUrl:
              'https://images.unsplash.com/photo-1561181286-d3fee7d55364?w=800&q=80',
          availability: 10,
          description: 'Modern 4-star hotel with good amenities and location.',
        ),
      ],
      'Jaipur': [
        HotelOption(
          id: 'hotel_j1',
          name: 'The Oberoi Jaipur',
          location: 'Civil Lines, Jaipur',
          rating: 4.7,
          reviews: 1800,
          pricePerNight: 6800,
          currency: 'INR',
          star: 5,
          amenities: [
            '🏊 Pool',
            '🍽️ 2 restaurants',
            '🧖 Spa',
            '🏋️ Gym',
            '🎾 Sports',
          ],
          imageUrl:
              'https://images.unsplash.com/photo-1566073771259-6a8506099945?w=800&q=80',
          availability: 7,
          description: 'Luxury 5-star hotel with royal charm and modern amenities.',
        ),
        HotelOption(
          id: 'hotel_j2',
          name: 'Taj Hotels Jaipur',
          location: 'Bhawani Singh Road, Jaipur',
          rating: 4.6,
          reviews: 1500,
          pricePerNight: 6000,
          currency: 'INR',
          star: 5,
          amenities: [
            '🏊 Pool',
            '🍽️ 3 restaurants',
            '🧖 Spa & wellness',
            '💼 Business center',
            '📶 WiFi',
          ],
          imageUrl:
              'https://images.unsplash.com/photo-1564501049721-dde98b93d29e?w=800&q=80',
          availability: 8,
          description: 'Premium heritage hotel with contemporary facilities.',
        ),
        HotelOption(
          id: 'hotel_j3',
          name: 'Rambagh Palace Jaipur',
          location: 'Bhawani Singh Road, Jaipur',
          rating: 4.8,
          reviews: 2100,
          pricePerNight: 9000,
          currency: 'INR',
          star: 5,
          amenities: [
            '🏊 Olympic pool',
            '🍽️ 4 restaurants',
            '🧖 Palace spa',
            '🎾 Tennis court',
            '🐴 Elephant rides',
          ],
          imageUrl:
              'https://images.unsplash.com/photo-1559329007-40790c361539?w=800&q=80',
          availability: 5,
          description:
              'Iconic palace hotel - former royal residence turned luxury hotel.',
        ),
      ],
      'Bangalore': [
        HotelOption(
          id: 'hotel_b1',
          name: 'The Oberoi Bangalore',
          location: 'Residency Road, Bangalore',
          rating: 4.7,
          reviews: 1700,
          pricePerNight: 5800,
          currency: 'INR',
          star: 5,
          amenities: [
            '🏊 Pool',
            '🍽️ 2 restaurants',
            '🏋️ Fitness center',
            '🧖 Spa',
            '📶 WiFi',
          ],
          imageUrl:
              'https://images.unsplash.com/photo-1566073771259-6a8506099945?w=800&q=80',
          availability: 8,
          description: 'Luxury 5-star hotel in business district of Bangalore.',
        ),
        HotelOption(
          id: 'hotel_b2',
          name: 'ITC Gardenia Bangalore',
          location: 'Residency Road, Bangalore',
          rating: 4.6,
          reviews: 1400,
          pricePerNight: 5500,
          currency: 'INR',
          star: 4,
          amenities: [
            '🏊 Pool',
            '🍽️ 2 restaurants',
            '🏋️ Gym',
            '💼 Business center',
            '🎭 Cultural programs',
          ],
          imageUrl:
              'https://images.unsplash.com/photo-1564501049721-dde98b93d29e?w=800&q=80',
          availability: 10,
          description: 'Premium hotel with IT park proximity.',
        ),
        HotelOption(
          id: 'hotel_b3',
          name: 'Taj West End Bangalore',
          location: 'Race Course Road, Bangalore',
          rating: 4.5,
          reviews: 1200,
          pricePerNight: 5200,
          currency: 'INR',
          star: 4,
          amenities: [
            '🏊 Pool',
            '🍽️ 3 restaurants',
            '🧖 Spa',
            '🏋️ Gym',
            '📶 WiFi',
          ],
          imageUrl:
              'https://images.unsplash.com/photo-1561181286-d3fee7d55364?w=800&q=80',
          availability: 9,
          description: 'Heritage hotel with gardens and modern amenities.',
        ),
      ],
      'Goa': [
        HotelOption(
          id: 'hotel_g1',
          name: 'Taj Exotica Goa',
          location: 'Benaulim Beach, South Goa',
          rating: 4.8,
          reviews: 2300,
          pricePerNight: 7500,
          currency: 'INR',
          star: 5,
          amenities: [
            '🏖️ Beach resort',
            '🍽️ 3 restaurants',
            '🏊 Pool',
            '🧖 Ayurveda spa',
            '🚤 Water sports',
          ],
          imageUrl:
              'https://images.unsplash.com/photo-1566073771259-6a8506099945?w=800&q=80',
          availability: 6,
          description: 'Luxury beachfront resort with exotic ambiance.',
        ),
        HotelOption(
          id: 'hotel_g2',
          name: 'Leela Goa',
          location: 'Cavelossim Beach, South Goa',
          rating: 4.7,
          reviews: 1900,
          pricePerNight: 6800,
          currency: 'INR',
          star: 5,
          amenities: [
            '🏖️ Beach access',
            '🍽️ 4 restaurants',
            '🏊 Pool',
            '🧖 Spa',
            '🎾 Sports',
          ],
          imageUrl:
              'https://images.unsplash.com/photo-1564501049721-dde98b93d29e?w=800&q=80',
          availability: 7,
          description: 'Iconic beachfront luxury resort in Goa.',
        ),
        HotelOption(
          id: 'hotel_g3',
          name: 'Sunburn Goa',
          location: 'Vagator Beach, North Goa',
          rating: 4.3,
          reviews: 800,
          pricePerNight: 3500,
          currency: 'INR',
          star: 3,
          amenities: [
            '🏖️ Beach',
            '🍽️ Restaurant',
            '🍻 Bar',
            '🏊 Pool',
            '🎵 Music events',
          ],
          imageUrl:
              'https://images.unsplash.com/photo-1561181286-d3fee7d55364?w=800&q=80',
          availability: 15,
          description: 'Budget-friendly beach resort known for music and events.',
        ),
      ],
      'Hyderabad': [
        HotelOption(
          id: 'hotel_h1',
          name: 'ITC Kohenur Hyderabad',
          location: 'Banjara Hills, Hyderabad',
          rating: 4.7,
          reviews: 1600,
          pricePerNight: 6000,
          currency: 'INR',
          star: 5,
          amenities: [
            '🏊 Pool',
            '🍽️ 2 restaurants',
            '🧖 Spa',
            '🏋️ Gym',
            '📶 WiFi',
          ],
          imageUrl:
              'https://images.unsplash.com/photo-1566073771259-6a8506099945?w=800&q=80',
          availability: 8,
          description: 'Luxury 5-star hotel in heart of Hyderabad.',
        ),
        HotelOption(
          id: 'hotel_h2',
          name: 'Taj Deccan Hyderabad',
          location: 'Hussain Nagar, Hyderabad',
          rating: 4.6,
          reviews: 1400,
          pricePerNight: 5500,
          currency: 'INR',
          star: 4,
          amenities: [
            '🏊 Pool',
            '🍽️ 2 restaurants',
            '🧖 Spa',
            '💼 Business center',
            '📶 WiFi',
          ],
          imageUrl:
              'https://images.unsplash.com/photo-1564501049721-dde98b93d29e?w=800&q=80',
          availability: 10,
          description: 'Premium hotel with good connectivity.',
        ),
        HotelOption(
          id: 'hotel_h3',
          name: 'Paradise Isle Hotel',
          location: 'Banjara Hills, Hyderabad',
          rating: 4.2,
          reviews: 900,
          pricePerNight: 3200,
          currency: 'INR',
          star: 3,
          amenities: [
            '🍽️ Restaurant',
            '📶 WiFi',
            '🅿️ Parking',
          ],
          imageUrl:
              'https://images.unsplash.com/photo-1559329007-40790c361539?w=800&q=80',
          availability: 12,
          description: 'Comfortable mid-range hotel in Banjara Hills with good connectivity.',
        ),
      ],
      'default': [
        HotelOption(
          id: 'hotel_def1',
          name: 'City Central Hotel',
          location: 'City Center',
          rating: 4.0,
          reviews: 500,
          pricePerNight: 3000,
          currency: 'INR',
          star: 3,
          amenities: [
            '🍽️ Restaurant',
            '📶 WiFi',
            '🏋️ Gym',
          ],
          imageUrl:
              'https://images.unsplash.com/photo-1559329007-40790c361539?w=800&q=80',
          availability: 15,
          description: 'Centrally located 3-star hotel with modern amenities.',
        ),
      ],
    };

    final hotels = allHotels[destination] ?? allHotels['default']!;

    // Filter by budget if provided
    if (maxBudget != null) {
      return hotels.where((h) => h.pricePerNight <= maxBudget).toList();
    }

    return hotels;
  }

  /// Search for buses between two cities
  static Future<List<BusOption>> searchBuses({
    required String origin,
    required String destination,
    required DateTime departureDate,
    required int travelers,
  }) async {
    try {
      return _getMockBuses(origin, destination, travelers);
    } catch (e) {
      return _getMockBuses(origin, destination, travelers);
    }
  }

  /// Get mock bus data
  static List<BusOption> _getMockBuses(
    String origin,
    String destination,
    int travelers,
  ) {
    return [
      BusOption(
        id: 'bus_1',
        name: 'Mega Travels',
        busType: 'Non-AC Sleeper',
        departure: '19:00',
        arrival: '09:00',
        duration: '14h',
        pricePerPerson: 350,
        totalPrice: (350.0 * travelers),
        seatsAvailable: 35,
        rating: 3.8,
        amenities: ['Basic sleeper beds', 'Water bottle', 'Blanket'],
        operator: 'Mega Travels',
      ),
      BusOption(
        id: 'bus_2',
        name: 'RedBus AC Coach',
        busType: 'AC Sleeper',
        departure: '20:00',
        arrival: '10:30',
        duration: '12h 30m',
        pricePerPerson: 600,
        totalPrice: (600.0 * travelers),
        seatsAvailable: 40,
        rating: 4.2,
        amenities: [
          'Air-conditioned',
          'Comfortable sleepers',
          'WiFi',
          'Charging points',
        ],
        operator: 'RedBus',
      ),
      BusOption(
        id: 'bus_3',
        name: 'Volvo AC Sleeper',
        busType: 'Premium AC Sleeper',
        departure: '21:00',
        arrival: '11:00',
        duration: '11h',
        pricePerPerson: 900,
        totalPrice: (900.0 * travelers),
        seatsAvailable: 20,
        rating: 4.5,
        amenities: [
          'Volvo AC',
          'Premium sleepers',
          'WiFi',
          'USB charging',
          'Reading lights',
        ],
        operator: 'Volvo',
      ),
      BusOption(
        id: 'bus_4',
        name: 'SRS Travels Sleeper',
        busType: 'AC Sleeper',
        departure: '22:00',
        arrival: '12:00',
        duration: '12h',
        pricePerPerson: 750,
        totalPrice: (750.0 * travelers),
        seatsAvailable: 25,
        rating: 4.1,
        amenities: [
          'AC sleeper',
          'Good legroom',
          'On-board snacks',
          'Charging',
        ],
        operator: 'SRS Travels',
      ),
      BusOption(
        id: 'bus_5',
        name: 'FirstRide Express',
        busType: 'AC Seater',
        departure: '06:00',
        arrival: '20:00',
        duration: '14h',
        pricePerPerson: 650,
        totalPrice: (650.0 * travelers),
        seatsAvailable: 45,
        rating: 4.0,
        amenities: [
          'AC coach',
          'Reclining seats',
          'WiFi',
          'Meals included',
        ],
        operator: 'FirstRide',
      ),
      BusOption(
        id: 'bus_6',
        name: 'Daewoo Premium',
        busType: 'Luxury AC Sleeper',
        departure: '18:00',
        arrival: '08:00',
        duration: '14h',
        pricePerPerson: 1200,
        totalPrice: (1200.0 * travelers),
        seatsAvailable: 15,
        rating: 4.7,
        amenities: [
          'Luxury sleepers',
          'Premium bedding',
          'WiFi',
          'Power outlets',
          'Snacks & beverages',
        ],
        operator: 'Daewoo',
      ),
    ];
  }
}

/// Hotel option model
class HotelOption {
  final String id;
  final String name;
  final String location;
  final double rating;
  final int reviews;
  final double pricePerNight;
  final String currency;
  final int star;
  final List<String> amenities;
  final String imageUrl;
  final int availability;
  final String description;

  HotelOption({
    required this.id,
    required this.name,
    required this.location,
    required this.rating,
    required this.reviews,
    required this.pricePerNight,
    required this.currency,
    required this.star,
    required this.amenities,
    required this.imageUrl,
    required this.availability,
    required this.description,
  });

  factory HotelOption.fromJson(Map<String, dynamic> json) {
    return HotelOption(
      id: json['id'] ?? '',
      name: json['name'] ?? '',
      location: json['location'] ?? '',
      rating: (json['rating'] ?? 0).toDouble(),
      reviews: json['reviews'] ?? 0,
      pricePerNight: (json['pricePerNight'] ?? 0).toDouble(),
      currency: json['currency'] ?? 'INR',
      star: json['star'] ?? 0,
      amenities: List<String>.from(json['amenities'] ?? []),
      imageUrl: json['imageUrl'] ?? '',
      availability: json['availability'] ?? 0,
      description: json['description'] ?? '',
    );
  }
}

/// Bus option model
class BusOption {
  final String id;
  final String name;
  final String busType;
  final String departure;
  final String arrival;
  final String duration;
  final double pricePerPerson;
  final double totalPrice;
  final int seatsAvailable;
  final double rating;
  final List<String> amenities;
  final String operator;

  BusOption({
    required this.id,
    required this.name,
    required this.busType,
    required this.departure,
    required this.arrival,
    required this.duration,
    required this.pricePerPerson,
    required this.totalPrice,
    required this.seatsAvailable,
    required this.rating,
    required this.amenities,
    required this.operator,
  });
}
