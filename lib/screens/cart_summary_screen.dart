import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../models/models.dart';
import '../viewmodels/viewmodels.dart';

/// Screen displaying complete price summary of all trip selections
class CartSummaryScreen extends ConsumerWidget {
  final String destination;
  final DateTime startDate;
  final DateTime endDate;
  final int numberOfTravelers;
  final double tripBudget;
  final TravelOption? selectedTravel;
  final String? selectedHotel;
  final double? hotelTotalCost;

  const CartSummaryScreen({
    Key? key,
    required this.destination,
    required this.startDate,
    required this.endDate,
    required this.numberOfTravelers,
    required this.tripBudget,
    this.selectedTravel,
    this.selectedHotel,
    this.hotelTotalCost,
  }) : super(key: key);

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final settings = ref.watch(settingsViewModelProvider);
    final currency = settings.currency;
    final search = ref.watch(searchViewModelProvider);
    final placesAsync = ref.watch(placesProvider(destination));

    String getCurrencySymbol() {
      switch (currency) {
        case 'USD':
          return '\$';
        case 'EUR':
          return '€';
        case 'GBP':
          return '£';
        case 'JPY':
          return '¥';
        default:
          return '₹';
      }
    }

    String formatPrice(double price) {
      if (currency == 'INR') {
        return price.toStringAsFixed(0);
      }
      return price.toStringAsFixed(2);
    }

    return Scaffold(
      appBar: AppBar(
        title: const Text('Price Summary'),
        elevation: 0,
        backgroundColor: Colors.teal,
      ),
      body: placesAsync.when(
        data: (places) {
          final itineraryAsync = ref.watch(
            itineraryProvider((destination, startDate, endDate, places)),
          );

          return itineraryAsync.when(
            data: (itinerary) {
              // Calculate activities cost (total spent on itinerary activities)
              final itineraryTotal = itinerary.fold<double>(
                0,
                (sum, day) => sum +
                    day.activities.fold<double>(
                      0,
                      (daySum, activity) => daySum + activity.cost,
                    ),
              );

              // Calculate travel cost
              final travelCost = selectedTravel?.price ?? 0;
              final returnTravelCost = selectedTravel?.returnPrice ?? 0;
              final totalTravelCost = travelCost + returnTravelCost;

              // Calculate hotel cost
              final totalHotelCost = hotelTotalCost ?? 0;

              // Calculate meals estimate
              final daysCount = endDate.difference(startDate).inDays + 1;
              const mealsPerDayPerPerson = 600.0; // ₹ or equivalent
              final mealsCost =
                  daysCount * numberOfTravelers * mealsPerDayPerPerson;

              // Calculate activities buffer
              final activitiesBufferPerDay = 500.0;
              final activitiesBuffer = daysCount * activitiesBufferPerDay;

                // Total calculation
                // Use `itineraryTotal` as the total spent on itinerary activities
                final grandTotal = itineraryTotal +
                  totalTravelCost +
                  totalHotelCost +
                  mealsCost +
                  activitiesBuffer;

              final currencySymbol = getCurrencySymbol();

              return SingleChildScrollView(
                child: Column(
                  children: [
                    // Header with destination
                    Container(
                      padding: const EdgeInsets.all(20),
                      color: Colors.teal,
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            'Trip to $destination',
                            style: const TextStyle(
                              fontSize: 24,
                              fontWeight: FontWeight.bold,
                              color: Colors.white,
                            ),
                          ),
                          const SizedBox(height: 8),
                          Text(
                            '${startDate.toString().split(' ')[0]} to ${endDate.toString().split(' ')[0]}',
                            style: const TextStyle(
                              fontSize: 14,
                              color: Colors.white70,
                            ),
                          ),
                          const SizedBox(height: 4),
                          Text(
                            '$numberOfTravelers traveler${numberOfTravelers > 1 ? 's' : ''}',
                            style: const TextStyle(
                              fontSize: 14,
                              color: Colors.white70,
                            ),
                          ),
                        ],
                      ),
                    ),

                    // Summary breakdown
                    Padding(
                      padding: const EdgeInsets.all(16),
                      child: Column(
                        children: [
                          // Itinerary total (activities) Card
                          _buildCostCard(
                            title: '🎭 Total Spent on Itinerary',
                            amount: itineraryTotal,
                            symbol: currencySymbol,
                            formatted: formatPrice(itineraryTotal),
                            description:
                                '${itinerary.length} days of itinerary activities',
                            backgroundColor: Colors.blue,
                          ),
                          const SizedBox(height: 12),

                          // Travel Cost Card
                          _buildCostCard(
                            title: '✈️ Travel (Onward & Return)',
                            amount: totalTravelCost,
                            symbol: currencySymbol,
                            formatted: formatPrice(totalTravelCost),
                            description: selectedTravel != null
                                ? '${selectedTravel!.provider} (${selectedTravel!.mode})'
                                : 'Not selected',
                            backgroundColor: Colors.orange,
                            details: selectedTravel != null
                                ? 'Onward: $currencySymbol${formatPrice(travelCost)} | Return: $currencySymbol${formatPrice(returnTravelCost)}'
                                : null,
                          ),
                          const SizedBox(height: 12),

                          // Hotel Cost Card
                          _buildCostCard(
                            title: '🏨 Accommodation',
                            amount: totalHotelCost,
                            symbol: currencySymbol,
                            formatted: formatPrice(totalHotelCost),
                            description: selectedHotel ?? 'Not selected',
                            backgroundColor: Colors.purple,
                            details: totalHotelCost > 0
                                ? '${endDate.difference(startDate).inDays} nights'
                                : null,
                          ),
                          const SizedBox(height: 12),

                          // Meals Estimate Card
                          _buildCostCard(
                            title: '🍽️ Meals Estimate',
                            amount: mealsCost,
                            symbol: currencySymbol,
                            formatted: formatPrice(mealsCost),
                            description:
                                '₹$mealsPerDayPerPerson/person/day × $numberOfTravelers travelers × $daysCount days',
                            backgroundColor: Colors.green,
                          ),
                          const SizedBox(height: 12),

                          // Activities Buffer Card
                          _buildCostCard(
                            title: '🎪 Additional Activities Buffer',
                            amount: activitiesBuffer,
                            symbol: currencySymbol,
                            formatted: formatPrice(activitiesBuffer),
                            description: 'Extra activities, local experiences',
                            backgroundColor: Colors.deepOrange,
                          ),
                          const SizedBox(height: 20),

                          // Grand Total Card
                          Container(
                            width: double.infinity,
                            padding: const EdgeInsets.all(20),
                            decoration: BoxDecoration(
                              gradient: LinearGradient(
                                colors: [Colors.teal, Colors.teal.shade700],
                              ),
                              borderRadius: BorderRadius.circular(12),
                              boxShadow: [
                                BoxShadow(
                                  color: Colors.teal.withOpacity(0.3),
                                  blurRadius: 8,
                                  offset: const Offset(0, 4),
                                ),
                              ],
                            ),
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                const Text(
                                  'TOTAL ESTIMATED COST',
                                  style: TextStyle(
                                    fontSize: 12,
                                    fontWeight: FontWeight.w600,
                                    color: Colors.white70,
                                    letterSpacing: 1,
                                  ),
                                ),
                                const SizedBox(height: 12),
                                Row(
                                  mainAxisAlignment:
                                      MainAxisAlignment.spaceBetween,
                                  children: [
                                    const Text(
                                      'Grand Total:',
                                      style: TextStyle(
                                        fontSize: 18,
                                        fontWeight: FontWeight.bold,
                                        color: Colors.white,
                                      ),
                                    ),
                                    Text(
                                      '$currencySymbol${formatPrice(grandTotal)}',
                                      style: const TextStyle(
                                        fontSize: 28,
                                        fontWeight: FontWeight.bold,
                                        color: Colors.white,
                                      ),
                                    ),
                                  ],
                                ),
                                const SizedBox(height: 12),
                                Container(
                                  padding: const EdgeInsets.symmetric(
                                    horizontal: 12,
                                    vertical: 8,
                                  ),
                                  decoration: BoxDecoration(
                                    color: Colors.white.withOpacity(0.2),
                                    borderRadius: BorderRadius.circular(8),
                                  ),
                                  child: Text(
                                    'Per traveler: $currencySymbol${formatPrice(grandTotal / numberOfTravelers)}',
                                    style: const TextStyle(
                                      fontSize: 14,
                                      color: Colors.white,
                                    ),
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ],
                      ),
                    ),

                    // Breakdown details section
                    Padding(
                      padding: const EdgeInsets.all(16),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          const Text(
                            'Detailed Breakdown by Day',
                            style: TextStyle(
                              fontSize: 16,
                              fontWeight: FontWeight.bold,
                              color: Color(0xFF333333),
                            ),
                          ),
                          const SizedBox(height: 12),
                          ...itinerary.asMap().entries.map((entry) {
                            final dayIndex = entry.key + 1;
                            final day = entry.value;
                            final dayTotal = day.activities.fold<double>(
                              0,
                              (sum, activity) => sum + activity.cost,
                            );
                            return _buildDayDetailCard(
                              dayNumber: dayIndex,
                              date: day.date,
                              activities: day.activities,
                              totalCost: dayTotal,
                              symbol: currencySymbol,
                              formatted: formatPrice(dayTotal),
                            );
                          }).toList(),
                        ],
                      ),
                    ),

                    // Budget comparison
                    Padding(
                      padding: const EdgeInsets.all(16),
                      child: Container(
                        padding: const EdgeInsets.all(16),
                        decoration: BoxDecoration(
                          color: Colors.grey[100],
                          borderRadius: BorderRadius.circular(12),
                          border: Border.all(
                            color: Colors.grey[300]!,
                          ),
                        ),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            const Text(
                              'Budget Analysis',
                              style: TextStyle(
                                fontSize: 14,
                                fontWeight: FontWeight.bold,
                                color: Color(0xFF333333),
                              ),
                            ),
                            const SizedBox(height: 12),
                            Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                const Text(
                                  'Your Budget:',
                                  style: TextStyle(
                                    fontSize: 13,
                                    color: Color(0xFF666666),
                                  ),
                                ),
                                Text(
                                  '$currencySymbol${formatPrice(tripBudget)}',
                                  style: const TextStyle(
                                    fontSize: 13,
                                    fontWeight: FontWeight.w600,
                                    color: Color(0xFF333333),
                                  ),
                                ),
                              ],
                            ),
                            const SizedBox(height: 8),
                            Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                const Text(
                                  'Estimated Total:',
                                  style: TextStyle(
                                    fontSize: 13,
                                    color: Color(0xFF666666),
                                  ),
                                ),
                                Text(
                                  '$currencySymbol${formatPrice(grandTotal)}',
                                  style: const TextStyle(
                                    fontSize: 13,
                                    fontWeight: FontWeight.w600,
                                    color: Color(0xFF333333),
                                  ),
                                ),
                              ],
                            ),
                            const SizedBox(height: 12),
                            ClipRRect(
                              borderRadius: BorderRadius.circular(8),
                              child: LinearProgressIndicator(
                                value: (grandTotal / tripBudget).clamp(0, 1),
                                minHeight: 8,
                                backgroundColor: Colors.grey[300],
                                valueColor: AlwaysStoppedAnimation(
                                  grandTotal > tripBudget
                                      ? Colors.red
                                      : Colors.green,
                                ),
                              ),
                            ),
                            const SizedBox(height: 8),
                            Text(
                              grandTotal > tripBudget
                                  ? '⚠️ Over budget by $currencySymbol${formatPrice(grandTotal - tripBudget)}'
                                  : '✅ Within budget by $currencySymbol${formatPrice(tripBudget - grandTotal)}',
                              style: TextStyle(
                                fontSize: 12,
                                fontWeight: FontWeight.w600,
                                color: grandTotal > tripBudget
                                    ? Colors.red
                                    : Colors.green,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),

                    // Action buttons
                    Padding(
                      padding: const EdgeInsets.all(16),
                      child: Column(
                        children: [
                          ElevatedButton(
                            onPressed: () {
                              ScaffoldMessenger.of(context).showSnackBar(
                                const SnackBar(
                                  content: Text('Trip booked successfully! 🎉'),
                                  backgroundColor: Colors.green,
                                ),
                              );
                              Navigator.pop(context);
                            },
                            style: ElevatedButton.styleFrom(
                              backgroundColor: Colors.teal,
                              padding: const EdgeInsets.symmetric(
                                horizontal: 32,
                                vertical: 16,
                              ),
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(12),
                              ),
                            ),
                            child: const Text(
                              'Proceed to Booking',
                              style: TextStyle(
                                fontSize: 16,
                                fontWeight: FontWeight.bold,
                                color: Colors.white,
                              ),
                            ),
                          ),
                          const SizedBox(height: 12),
                          OutlinedButton(
                            onPressed: () => Navigator.pop(context),
                            style: OutlinedButton.styleFrom(
                              padding: const EdgeInsets.symmetric(
                                horizontal: 32,
                                vertical: 16,
                              ),
                              side: const BorderSide(
                                color: Colors.teal,
                                width: 2,
                              ),
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(12),
                              ),
                            ),
                            child: const Text(
                              'Continue Shopping',
                              style: TextStyle(
                                fontSize: 16,
                                fontWeight: FontWeight.bold,
                                color: Colors.teal,
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                    const SizedBox(height: 20),
                  ],
                ),
              );
            },
            loading: () => const Center(
              child: CircularProgressIndicator(),
            ),
            error: (error, stack) => Center(
              child: Text('Error: $error'),
            ),
          );
        },
        loading: () => const Center(
          child: CircularProgressIndicator(),
        ),
        error: (error, stack) => Center(
          child: Text('Error: $error'),
        ),
      ),
    );
  }

  Widget _buildCostCard({
    required String title,
    required double amount,
    required String symbol,
    required String formatted,
    required String description,
    required Color backgroundColor,
    String? details,
  }) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: backgroundColor.withOpacity(0.1),
        border: Border.all(color: backgroundColor.withOpacity(0.3)),
        borderRadius: BorderRadius.circular(12),
      ),
      child: Row(
        children: [
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: const TextStyle(
                    fontSize: 14,
                    fontWeight: FontWeight.w600,
                    color: Color(0xFF333333),
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  description,
                  style: const TextStyle(
                    fontSize: 12,
                    color: Color(0xFF999999),
                  ),
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                ),
                if (details != null) ...[
                  const SizedBox(height: 4),
                  Text(
                    details,
                    style: const TextStyle(
                      fontSize: 11,
                      color: Color(0xFFAAAAA),
                    ),
                  ),
                ]
              ],
            ),
          ),
          const SizedBox(width: 12),
          Text(
            '$symbol$formatted',
            style: TextStyle(
              fontSize: 16,
              fontWeight: FontWeight.bold,
              color: backgroundColor,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildDayDetailCard({
    required int dayNumber,
    required DateTime date,
    required List<dynamic> activities,
    required double totalCost,
    required String symbol,
    required String formatted,
  }) {
    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: Colors.grey[50],
        border: Border.all(color: Colors.grey[300]!),
        borderRadius: BorderRadius.circular(8),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                'Day $dayNumber - ${date.toString().split(' ')[0]}',
                style: const TextStyle(
                  fontSize: 13,
                  fontWeight: FontWeight.w600,
                  color: Color(0xFF333333),
                ),
              ),
              Text(
                '$symbol$formatted',
                style: const TextStyle(
                  fontSize: 13,
                  fontWeight: FontWeight.bold,
                  color: Color(0xFF2196F3),
                ),
              ),
            ],
          ),
          const SizedBox(height: 8),
                  ...activities.map((activity) {
            return Padding(
              padding: const EdgeInsets.only(bottom: 4),
              child: Row(
                children: [
                  const Text('  • ', style: TextStyle(fontSize: 12)),
                  Expanded(
                    child: Text(
                              activity.placeName ?? 'Activity',
                      style: const TextStyle(
                        fontSize: 12,
                        color: Color(0xFF666666),
                      ),
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                    ),
                  ),
                  Text(
                            '$symbol${activity.cost.toStringAsFixed(0)}',
                    style: const TextStyle(
                      fontSize: 12,
                      fontWeight: FontWeight.w600,
                      color: Color(0xFF666666),
                    ),
                  ),
                ],
              ),
            );
          }).toList(),
        ],
      ),
    );
  }
}
