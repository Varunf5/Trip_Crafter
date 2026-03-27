import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../services/ai_recommender.dart';

/// Provider for AI recommendations
final aiRecommendationsProvider =
    FutureProvider.family<Map<String, dynamic>, Map<String, dynamic>>(
  (ref, params) async {
    return AIRecommender.getRecommendations(
      fromCity: params['from'] ?? 'Delhi',
      toCity: params['to'] ?? 'Mumbai',
      budget: params['budget'] ?? 60000,
      travelers: params['travelers'] ?? 2,
      days: params['days'] ?? 5,
      season: params['season'] ?? 'winter',
      interests: params['interests'] ?? [],
    );
  },
);

class AIRecommendationsScreen extends ConsumerWidget {
  final String fromCity;
  final String toCity;
  final double budget;
  final int travelers;
  final int days;
  final String season;
  final List<String> interests;

  const AIRecommendationsScreen({
    Key? key,
    required this.fromCity,
    required this.toCity,
    required this.budget,
    required this.travelers,
    required this.days,
    required this.season,
    this.interests = const [],
  }) : super(key: key);

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final params = {
      'from': fromCity,
      'to': toCity,
      'budget': budget,
      'travelers': travelers,
      'days': days,
      'season': season,
      'interests': interests,
    };

    final recommendationsAsync = ref.watch(aiRecommendationsProvider(params));

    return Scaffold(
      appBar: AppBar(
        title: const Text('🤖 AI Recommendations'),
        backgroundColor: Colors.deepPurple,
        elevation: 0,
      ),
      body: recommendationsAsync.when(
        loading: () => const Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              CircularProgressIndicator(),
              SizedBox(height: 20),
              Text('Analyzing your trip preferences...'),
            ],
          ),
        ),
        error: (err, stack) => Center(
          child: Text('Error: $err'),
        ),
        data: (recommendations) {
          return SingleChildScrollView(
            child: Padding(
              padding: const EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // Trip Summary
                  _buildTripSummary(),
                  const SizedBox(height: 20),

                  // Main Recommendation
                  _buildRecommendationCard(
                    title: '✨ AI Recommendation',
                    content: recommendations['recommendation'] ?? '',
                    color: Colors.deepPurple,
                  ),
                  const SizedBox(height: 16),

                  // Best Time to Visit
                  _buildInfoCard(
                    icon: '📅',
                    title: 'Best Time to Visit',
                    content: recommendations['bestTimeToVisit'] ?? '',
                  ),
                  const SizedBox(height: 12),

                  // Weather Information
                  _buildWeatherCard(recommendations['weatherInfo']),
                  const SizedBox(height: 12),

                  // Crowd Level
                  _buildCrowdCard(
                    level: recommendations['crowdLevel'] ?? 'Moderate',
                    advice: recommendations['crowdAdvice'] ?? '',
                  ),
                  const SizedBox(height: 12),

                  // Transport Recommendation
                  _buildInfoCard(
                    icon: '🚆',
                    title: 'Recommended Transport',
                    content: recommendations['transportScore'] ?? '',
                  ),
                  const SizedBox(height: 12),

                  // Cost Breakdown
                  _buildCostBreakdown(recommendations['estimatedCost']),
                  const SizedBox(height: 12),

                  // Recommended Activities
                  _buildActivitiesSection(recommendations['activities']),
                  const SizedBox(height: 12),

                  // Packing Tips
                  _buildPackingTips(recommendations['packingTips']),
                  const SizedBox(height: 12),

                  // Local Tips
                  _buildLocalTips(recommendations['localTips']),
                  const SizedBox(height: 12),

                  // Hotel Price Range
                  _buildHotelInfo(recommendations['hotelPriceRange']),
                  const SizedBox(height: 20),

                  // Action Button
                  SizedBox(
                    width: double.infinity,
                    child: ElevatedButton.icon(
                      onPressed: () {
                        ScaffoldMessenger.of(context).showSnackBar(
                          const SnackBar(
                            content: Text('✅ Trip plan saved to My Trips!'),
                          ),
                        );
                      },
                      icon: const Icon(Icons.bookmark),
                      label: const Text('Save This Plan'),
                      style: ElevatedButton.styleFrom(
                        backgroundColor: Colors.deepPurple,
                        padding: const EdgeInsets.symmetric(vertical: 12),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          );
        },
      ),
    );
  }

  Widget _buildTripSummary() {
    return Card(
      color: Colors.deepPurple[50],
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              '$fromCity → $toCity',
              style: const TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 12),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                _buildSummaryItem('📅', '$days Days'),
                _buildSummaryItem('👥', '$travelers Travelers'),
                _buildSummaryItem('💰', '₹${budget.toStringAsFixed(0)}'),
              ],
            ),
            const SizedBox(height: 8),
            Text(
              'Per Person: ₹${(budget / travelers).toStringAsFixed(0)}/day: ₹${(budget / travelers / days).toStringAsFixed(0)}',
              style: const TextStyle(
                fontSize: 12,
                color: Colors.grey,
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildSummaryItem(String icon, String text) {
    return Column(
      children: [
        Text(icon, style: const TextStyle(fontSize: 24)),
        const SizedBox(height: 4),
        Text(
          text,
          style: const TextStyle(fontSize: 12, fontWeight: FontWeight.w500),
        ),
      ],
    );
  }

  Widget _buildRecommendationCard({
    required String title,
    required String content,
    required Color color,
  }) {
    return Card(
      color: color.withOpacity(0.1),
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(12),
        side: BorderSide(color: color, width: 2),
      ),
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              title,
              style: TextStyle(
                fontSize: 16,
                fontWeight: FontWeight.bold,
                color: color,
              ),
            ),
            const SizedBox(height: 12),
            Text(
              content,
              style: const TextStyle(
                fontSize: 14,
                height: 1.6,
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildInfoCard({
    required String icon,
    required String title,
    required String content,
  }) {
    return Card(
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Text(icon, style: const TextStyle(fontSize: 24)),
                const SizedBox(width: 12),
                Text(
                  title,
                  style: const TextStyle(
                    fontSize: 14,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ],
            ),
            const SizedBox(height: 12),
            Text(
              content,
              style: const TextStyle(
                fontSize: 13,
                color: Colors.grey,
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildWeatherCard(Map<String, String> weatherInfo) {
    return Card(
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Row(
              children: [
                Text('🌤️', style: TextStyle(fontSize: 24)),
                SizedBox(width: 12),
                Text(
                  'Weather Info',
                  style: TextStyle(
                    fontSize: 14,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ],
            ),
            const SizedBox(height: 12),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Text(
                      'Temperature',
                      style: TextStyle(fontSize: 12, color: Colors.grey),
                    ),
                    Text(
                      weatherInfo['temperature'] ?? '25°C',
                      style: const TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ],
                ),
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Text(
                      'Condition',
                      style: TextStyle(fontSize: 12, color: Colors.grey),
                    ),
                    Text(
                      weatherInfo['condition'] ?? 'Pleasant',
                      style: const TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ],
                ),
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Text(
                      'Rainfall',
                      style: TextStyle(fontSize: 12, color: Colors.grey),
                    ),
                    Text(
                      weatherInfo['rainfall'] ?? 'Moderate',
                      style: const TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildCrowdCard({required String level, required String advice}) {
    return Card(
      color: level == 'Very High' ? Colors.red[50] : Colors.green[50],
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                const Text('👥 Crowd Level', style: TextStyle(fontSize: 14, fontWeight: FontWeight.bold)),
                Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 8,
                    vertical: 4,
                  ),
                  decoration: BoxDecoration(
                    color: level == 'Very High'
                        ? Colors.red
                        : level == 'High'
                            ? Colors.orange
                            : Colors.green,
                    borderRadius: BorderRadius.circular(4),
                  ),
                  child: Text(
                    level,
                    style: const TextStyle(
                      color: Colors.white,
                      fontSize: 12,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 12),
            Text(
              advice,
              style: const TextStyle(fontSize: 13),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildCostBreakdown(Map<String, int> costBreakdown) {
    return Card(
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              '💰 Estimated Cost Breakdown',
              style: TextStyle(fontSize: 14, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 12),
            _buildCostItem('Hotel', costBreakdown['hotel'] ?? 0),
            _buildCostItem('Food', costBreakdown['food'] ?? 0),
            _buildCostItem('Local Transport', costBreakdown['localTransport'] ?? 0),
            _buildCostItem('Attractions', costBreakdown['attractions'] ?? 0),
            _buildCostItem('Miscellaneous', costBreakdown['miscellaneous'] ?? 0),
            const Divider(),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                const Text(
                  'Total',
                  style: TextStyle(fontWeight: FontWeight.bold),
                ),
                Text(
                  '₹${costBreakdown['total'] ?? 0}',
                  style: const TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.bold,
                    color: Colors.deepPurple,
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildCostItem(String label, int amount) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 6),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(label),
          Text('₹${amount.toStringAsFixed(0)}'),
        ],
      ),
    );
  }

  Widget _buildActivitiesSection(List<String> activities) {
    return Card(
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              '🎯 Recommended Activities',
              style: TextStyle(fontSize: 14, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 12),
            ...activities.map((activity) {
              return Padding(
                padding: const EdgeInsets.only(bottom: 8),
                child: Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Text('• ', style: TextStyle(fontSize: 16)),
                    Expanded(
                      child: Text(activity),
                    ),
                  ],
                ),
              );
            }).toList(),
          ],
        ),
      ),
    );
  }

  Widget _buildPackingTips(List<String> tips) {
    return Card(
      color: Colors.blue[50],
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              '🎒 Packing Tips',
              style: TextStyle(fontSize: 14, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 12),
            ...tips.map((tip) {
              return Padding(
                padding: const EdgeInsets.only(bottom: 8),
                child: Text('• $tip'),
              );
            }).toList(),
          ],
        ),
      ),
    );
  }

  Widget _buildLocalTips(List<String> tips) {
    return Card(
      color: Colors.orange[50],
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              '💡 Local Tips & Insights',
              style: TextStyle(fontSize: 14, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 12),
            ...tips.map((tip) {
              return Padding(
                padding: const EdgeInsets.only(bottom: 8),
                child: Text('• $tip'),
              );
            }).toList(),
          ],
        ),
      ),
    );
  }

  Widget _buildHotelInfo(Map<String, int> priceRange) {
    return Card(
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              '🏨 Hotel Price Range',
              style: TextStyle(fontSize: 14, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 12),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Text(
                      'Budget',
                      style: TextStyle(fontSize: 12, color: Colors.grey),
                    ),
                    Text(
                      '₹${priceRange['budget'] ?? 0}/night',
                      style: const TextStyle(fontWeight: FontWeight.bold),
                    ),
                  ],
                ),
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Text(
                      'Mid-Range',
                      style: TextStyle(fontSize: 12, color: Colors.grey),
                    ),
                    Text(
                      '₹${priceRange['mid'] ?? 0}/night',
                      style: const TextStyle(fontWeight: FontWeight.bold),
                    ),
                  ],
                ),
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Text(
                      'Luxury',
                      style: TextStyle(fontSize: 12, color: Colors.grey),
                    ),
                    Text(
                      '₹${priceRange['luxury'] ?? 0}/night',
                      style: const TextStyle(fontWeight: FontWeight.bold),
                    ),
                  ],
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
