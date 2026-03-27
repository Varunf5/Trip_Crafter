import 'package:intl/intl.dart';

/// AI Recommendation Engine for personalized trip suggestions
class AIRecommender {
  /// Get AI recommendations based on user profile and preferences
  static Map<String, dynamic> getRecommendations({
    required String fromCity,
    required String toCity,
    required double budget,
    required int travelers,
    required int days,
    required String season,
    List<String> interests = const [],
  }) {
    final perPersonBudget = budget / travelers;
    final weatherScore = _getWeatherScore(toCity, season);
    final costScore = _calculateCostScore(perPersonBudget, days);
    final crowdScore = _getCrowdScore(toCity, season);

    return {
      'recommendation': _getMainRecommendation(
        budget: budget,
        days: days,
        travelers: travelers,
        toCity: toCity,
        season: season,
      ),
      'bestTimeToVisit': _getBestTimeToVisit(toCity),
      'estimatedCost': _estimateTotalCost(
        perPersonBudget: perPersonBudget,
        days: days,
        travelers: travelers,
        toCity: toCity,
      ),
      'weatherInfo': _getWeatherInfo(toCity, season),
      'crowdLevel': crowdScore['level'],
      'crowdAdvice': crowdScore['advice'],
      'attractionsCount': _getAttractionCount(toCity),
      'estimatedDailyBudget': (perPersonBudget / days).round(),
      'transportScore': _getTransportScore(fromCity, toCity, perPersonBudget),
      'hotelPriceRange': _getHotelPriceRange(toCity, season),
      'activities': _recommendActivities(toCity, interests, season),
      'packingTips': _getPackingTips(toCity, season),
      'localTips': _getLocalTips(toCity),
    };
  }

  /// Get main recommendation based on budget and destination
  static String _getMainRecommendation({
    required double budget,
    required int days,
    required int travelers,
    required String toCity,
    required String season,
  }) {
    final perPersonBudget = budget / travelers;
    final dailyBudget = perPersonBudget / days;

    if (dailyBudget < 500) {
      return '💰 Ultra Budget Trip: Stay in hostels, eat street food, use public transport. Perfect for backpackers!';
    } else if (dailyBudget < 1500) {
      return '🎒 Budget Trip: Mix of budget hotels and restaurants, explore local markets, use local transport.';
    } else if (dailyBudget < 3000) {
      return '🏨 Comfort Trip: 3-star hotels, good restaurants, private taxis, enjoy guided tours.';
    } else if (dailyBudget < 6000) {
      return '✨ Premium Trip: 4-star hotels, fine dining, private drivers, premium experiences.';
    } else {
      return '👑 Luxury Trip: 5-star hotels, Michelin-star dining, private jets/trains, exclusive experiences.';
    }
  }

  /// Estimate total trip cost breakdown
  static Map<String, int> _estimateTotalCost({
    required double perPersonBudget,
    required int days,
    required int travelers,
    required String toCity,
  }) {
    final hotelPrice = _getHotelPriceRange(toCity, 'average')['avg'] ?? 2000;
    final foodPerDay = (perPersonBudget * 0.3).toInt();
    final transportLocal = (perPersonBudget * 0.2).toInt();
    final attractions = (perPersonBudget * 0.3).toInt();
    final misc = (perPersonBudget * 0.2).toInt();

    return {
      'hotel': (hotelPrice * days).toInt(),
      'food': foodPerDay * days,
      'localTransport': transportLocal * days,
      'attractions': attractions * days,
      'miscellaneous': misc * days,
      'total': ((hotelPrice + foodPerDay + transportLocal + attractions + misc) * days).toInt(),
    };
  }

  /// Get weather information for destination
  static Map<String, String> _getWeatherInfo(String city, String season) {
    final weatherData = {
      'Delhi': {
        'winter': {'temp': '5-15°C', 'condition': 'Clear & Cool', 'rain': 'Minimal'},
        'summer': {'temp': '30-45°C', 'condition': 'Hot & Dry', 'rain': 'None'},
        'monsoon': {'temp': '25-35°C', 'condition': 'Humid', 'rain': 'Heavy'},
        'spring': {'temp': '15-30°C', 'condition': 'Pleasant', 'rain': 'Light'},
      },
      'Mumbai': {
        'winter': {'temp': '15-30°C', 'condition': 'Pleasant', 'rain': 'Minimal'},
        'summer': {'temp': '30-40°C', 'condition': 'Hot & Humid', 'rain': 'Light'},
        'monsoon': {'temp': '22-30°C', 'condition': 'Very Humid', 'rain': 'Heavy'},
        'spring': {'temp': '20-32°C', 'condition': 'Warm', 'rain': 'Minimal'},
      },
      'Goa': {
        'winter': {'temp': '20-32°C', 'condition': 'Perfect', 'rain': 'Minimal'},
        'summer': {'temp': '28-36°C', 'condition': 'Hot & Humid', 'rain': 'Moderate'},
        'monsoon': {'temp': '22-28°C', 'condition': 'Very Humid', 'rain': 'Heavy'},
        'spring': {'temp': '25-35°C', 'condition': 'Warm', 'rain': 'Light'},
      },
      'Kerala': {
        'winter': {'temp': '20-32°C', 'condition': 'Excellent', 'rain': 'Minimal'},
        'summer': {'temp': '25-35°C', 'condition': 'Warm & Humid', 'rain': 'Moderate'},
        'monsoon': {'temp': '20-28°C', 'condition': 'Cool & Fresh', 'rain': 'Very Heavy'},
        'spring': {'temp': '24-34°C', 'condition': 'Pleasant', 'rain': 'Moderate'},
      },
    };

    final cityWeather = weatherData[city] ?? weatherData['Delhi'];
    final seasonData = cityWeather![season] ?? cityWeather['winter'];

    return {
      'temperature': seasonData!['temp'] ?? '25°C',
      'condition': seasonData['condition'] ?? 'Pleasant',
      'rainfall': seasonData['rain'] ?? 'Moderate',
    };
  }

  /// Get best time to visit destination
  static String _getBestTimeToVisit(String city) {
    final bestMonths = {
      'Delhi': 'October to March',
      'Mumbai': 'November to February',
      'Bangalore': 'September to April',
      'Chennai': 'November to February',
      'Kolkata': 'October to March',
      'Hyderabad': 'November to February',
      'Jaipur': 'October to March',
      'Agra': 'October to March',
      'Goa': 'November to February',
      'Kerala': 'June to September (Monsoon) / October to May (Winter)',
      'Darjeeling': 'March to May, September to November',
      'Ladakh': 'June to September',
    };

    return bestMonths[city] ?? 'October to March (Generally)';
  }

  /// Get attraction count for a city
  static int _getAttractionCount(String city) {
    final counts = {
      'Delhi': 8,
      'Mumbai': 8,
      'Bangalore': 7,
      'Chennai': 6,
      'Kolkata': 6,
      'Hyderabad': 7,
      'Jaipur': 7,
      'Agra': 5,
      'Goa': 6,
      'Kerala': 7,
      'Darjeeling': 5,
      'Ladakh': 5,
    };

    return counts[city] ?? 5;
  }

  /// Calculate cost score (1-10)
  static Map<String, dynamic> _calculateCostScore(double perPersonBudget, int days) {
    return {
      'score': (perPersonBudget / 1000).clamp(1, 10),
      'level': perPersonBudget > 5000 ? 'Premium' : perPersonBudget > 2000 ? 'Mid-range' : 'Budget',
    };
  }

  /// Get weather score (1-10)
  static double _getWeatherScore(String city, String season) {
    final scores = {
      'Delhi': {'winter': 9, 'spring': 8, 'summer': 4, 'monsoon': 6},
      'Mumbai': {'winter': 8, 'spring': 7, 'summer': 5, 'monsoon': 5},
      'Goa': {'winter': 10, 'spring': 8, 'summer': 6, 'monsoon': 5},
      'Kerala': {'winter': 9, 'spring': 7, 'summer': 6, 'monsoon': 8},
    };

    final cityScores = scores[city] ?? scores['Delhi'];
    return (cityScores?[season] ?? 7).toDouble();
  }

  /// Get crowd level and advice
  static Map<String, dynamic> _getCrowdScore(String city, String season) {
    final crowdData = {
      'Delhi': {
        'winter': {'level': 'Very High', 'advice': '⚠️ Peak season - Book hotels early'},
        'summer': {'level': 'Moderate', 'advice': '⚠️ Extreme heat - Avoid midday activities'},
        'monsoon': {'level': 'Low', 'advice': '✅ Best prices, fewer tourists'},
        'spring': {'level': 'High', 'advice': '⚠️ Popular season - Plan ahead'},
      },
      'Goa': {
        'winter': {'level': 'Very High', 'advice': '⚠️ Peak season - Book early'},
        'summer': {'level': 'Low', 'advice': '✅ Budget-friendly, rainy'},
        'monsoon': {'level': 'Low', 'advice': '✅ Cheapest season, scenic'},
        'spring': {'level': 'High', 'advice': '⚠️ Popular season'},
      },
    };

    final cityData = crowdData[city] ?? crowdData['Delhi'];
    final seasonData = cityData?[season] ?? cityData?['winter'];

    return {
      'level': seasonData?['level'] ?? 'Moderate',
      'advice': seasonData?['advice'] ?? '✅ Good time to visit',
    };
  }

  /// Get transport score based on route
  static String _getTransportScore(String fromCity, String toCity, double budget) {
    if (budget > 5000) {
      return '✈️ Flight recommended - Fast and comfortable';
    } else if (budget > 2000) {
      return '🚆 Train recommended - Good balance of comfort and cost';
    } else if (budget > 800) {
      return '🚌 Bus recommended - Budget-friendly and reliable';
    } else {
      return '🚌 Shared transport - Most economical option';
    }
  }

  /// Get hotel price range for a city
  static Map<String, int> _getHotelPriceRange(String city, String season) {
    final priceData = {
      'Delhi': {'budget': 800, 'mid': 2000, 'luxury': 5000, 'avg': 2000},
      'Mumbai': {'budget': 1000, 'mid': 2500, 'luxury': 6000, 'avg': 2500},
      'Bangalore': {'budget': 900, 'mid': 2200, 'luxury': 5500, 'avg': 2200},
      'Goa': {'budget': 700, 'mid': 1800, 'luxury': 4500, 'avg': 1800},
      'Kerala': {'budget': 600, 'mid': 1500, 'luxury': 4000, 'avg': 1500},
    };

    return priceData[city] ?? priceData['Delhi']!;
  }

  /// Recommend activities based on interests
  static List<String> _recommendActivities(
    String city,
    List<String> interests,
    String season,
  ) {
    final activities = {
      'Delhi': [
        '🏛️ Historical tour - Red Fort, Humayun\'s Tomb',
        '🛕 Spiritual - Jama Masjid, Temples',
        '🏪 Shopping - Chandni Chowk, Lajpat Nagar',
        '🍜 Street Food Tour - Chaat, Kebabs',
        '🌳 Parks - Lodhi Gardens, Lodi Art District',
      ],
      'Mumbai': [
        '🏖️ Beach Time - Marine Drive, Worli Sea Face',
        '🏛️ Iconic Sites - Gateway of India, Taj Mahal Palace',
        '🎬 Film Tours - Bollywood Studios',
        '🛍️ Shopping - Bandra, Colaba',
        '🍽️ Fine Dining - Marine Drive restaurants',
      ],
      'Goa': [
        '🏖️ Beach Relaxation - Anjuna, Baga, Calangute',
        '🌅 Sunset Views - Church Hill, Old Goa',
        'water sports - Jet Ski, Paragliding',
        '🍺 Night Life - Beach Shacks, Clubs',
        '🌴 Nature - Spice Plantations, Waterfalls',
      ],
    };

    return activities[city] ??
        [
          '🏛️ Explore Local Heritage',
          '🍜 Food Tour',
          '🛍️ Shopping Markets',
          '🌳 Nature Walks',
          '📸 Photography Tour',
        ];
  }

  /// Get packing tips based on season
  static List<String> _getPackingTips(String city, String season) {
    final tips = {
      'winter': [
        '❄️ Warm clothes - jackets, sweaters',
        '👟 Comfortable walking shoes',
        '🎒 Light scarf and cap',
      ],
      'summer': [
        '☀️ Light clothing - cotton, breathable',
        '😎 Sunscreen and sunglasses',
        '💧 Water bottle - stay hydrated',
        '👒 Hat or cap',
      ],
      'monsoon': [
        '🌧️ Waterproof jacket and umbrella',
        '🥾 Waterproof shoes',
        '🎒 Waterproof bag for electronics',
      ],
      'spring': [
        '👕 Light layers',
        '👟 Comfortable shoes',
        '😎 Sunscreen',
      ],
    };

    return tips[season] ?? tips['spring']!;
  }

  /// Get local tips for a destination
  static List<String> _getLocalTips(String city) {
    final tips = {
      'Delhi': [
        '🚕 Use Uber/Ola, avoid auto rickshaws at night',
        '💵 Carry cash for small vendors',
        '⏰ Start early to beat crowds',
        '🚫 Avoid Chandni Chowk on Sundays (very crowded)',
      ],
      'Mumbai': [
        '🚆 Use local trains - fastest way to move',
        '🏖️ Beach walks best in early morning',
        '💰 Expensive city - budget accordingly',
        '🌧️ June-September gets heavy rain',
      ],
      'Goa': [
        '🏖️ Beaches free except parking',
        '🛵 Rent a scooter for mobility',
        '🍽️ Shack restaurants cheaper than resorts',
        '⚠️ Avoid swimming at night',
      ],
    };

    return tips[city] ??
        [
          '📱 Download offline maps',
          '💵 Carry small denominations',
          '🤝 Respect local customs',
        ];
  }
}
