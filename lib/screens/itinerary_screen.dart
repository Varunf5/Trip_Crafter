import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../models/models.dart';
import '../viewmodels/viewmodels.dart';
import '../widgets/widgets.dart';

/// Screen displaying the day-by-day itinerary
class ItineraryScreen extends ConsumerWidget {
  const ItineraryScreen({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final search = ref.watch(searchViewModelProvider);
    final placesAsync = ref.watch(placesProvider(search!.destination));
    final expandedDay = ref.watch(itineraryViewModelProvider);

    return Scaffold(
      appBar: AppBar(
        title: const Text('Your Itinerary'),
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back),
          onPressed: () => Navigator.pop(context),
        ),
      ),
      body: placesAsync.when(
        data: (places) {
          final itineraryAsync = ref.watch(
            itineraryProvider((
              search.destination,
              search.startDate,
              search.endDate,
              places,
            )),
          );

          return itineraryAsync.when(
            data: (itinerary) => Column(
              children: [
                // Summary section
                Container(
                  padding: const EdgeInsets.all(16),
                  color: const Color(0xFFF5F5F5),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'Exploring ${search.destination}',
                        style: const TextStyle(
                          fontSize: 18,
                          fontWeight: FontWeight.bold,
                          color: Color(0xFF333333),
                        ),
                      ),
                      const SizedBox(height: 8),
                      Text(
                        '${itinerary.length} days • ${search.numberOfTravelers} traveler${search.numberOfTravelers > 1 ? 's' : ''}',
                        style: const TextStyle(
                          fontSize: 13,
                          color: Color(0xFF666666),
                        ),
                      ),
                      const SizedBox(height: 8),
                      // Cost summary
                      Container(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 12,
                          vertical: 8,
                        ),
                        decoration: BoxDecoration(
                          color: const Color(0xFF4CAF50).withOpacity(0.1),
                          borderRadius: BorderRadius.circular(8),
                        ),
                        child: Consumer(builder: (context, ref, _) {
                          final settings = ref.watch(settingsViewModelProvider);
                          final currency = settings.currency;
                          final total = itinerary.fold<double>(0, (sum, day) => sum + day.activities.fold<double>(0, (daySum, activity) => daySum + activity.cost));
                          String symbol = '₹';
                          final formatted = (currency == 'INR') ? total.toStringAsFixed(0) : total.toStringAsFixed(2);
                          if (currency == 'USD') symbol = '\$';
                          if (currency == 'EUR') symbol = '€';
                          if (currency == 'GBP') symbol = '£';
                          if (currency == 'JPY') symbol = '¥';

                          return Text(
                            'Total Activities Cost: $symbol$formatted',
                            style: const TextStyle(
                              fontSize: 13,
                              fontWeight: FontWeight.w600,
                              color: Color(0xFF4CAF50),
                            ),
                          );
                        }),
                      ),
                    ],
                  ),
                ),
                // Action buttons
                Container(
                  padding: const EdgeInsets.all(16),
                  child: Column(
                    children: [
                      Row(
                        children: [
                          Expanded(
                            child: ElevatedButton.icon(
                              onPressed: () {
                                Navigator.pushNamed(
                                  context,
                                  '/hotels',
                                  arguments: {
                                    'destination': search.destination,
                                    'checkIn': search.startDate,
                                    'checkOut': search.endDate,
                                    'rooms': 1,
                                    'guests': search.numberOfTravelers,
                                    'maxBudget': search.budget,
                                  },
                                );
                              },
                              icon: const Icon(Icons.hotel),
                              label: const Text('Hotels'),
                              style: ElevatedButton.styleFrom(
                                backgroundColor: Colors.teal,
                              ),
                            ),
                          ),
                          const SizedBox(width: 12),
                          Expanded(
                            child: ElevatedButton.icon(
                              onPressed: () {
                                Navigator.pushNamed(
                                  context,
                                  '/ai-recommendations',
                                  arguments: {
                                    'fromCity': search.origin,
                                    'toCity': search.destination,
                                    'budget': search.budget,
                                    'travelers': search.numberOfTravelers,
                                    'days': search.tripDays,
                                    'season': 'winter',
                                  },
                                );
                              },
                              icon: const Icon(Icons.lightbulb),
                              label: const Text('AI Tips'),
                              style: ElevatedButton.styleFrom(
                                backgroundColor: Colors.purple,
                              ),
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 12),
                      SizedBox(
                        width: double.infinity,
                        child: ElevatedButton.icon(
                          onPressed: () {
                            Navigator.pushNamed(
                              context,
                              '/cart-summary',
                              arguments: {
                                'destination': search.destination,
                                'startDate': search.startDate,
                                'endDate': search.endDate,
                                'numberOfTravelers': search.numberOfTravelers,
                                'tripBudget': search.budget,
                              },
                            );
                          },
                          icon: const Icon(Icons.receipt_long),
                          label: const Text('View Price Summary'),
                          style: ElevatedButton.styleFrom(
                            backgroundColor: Colors.indigo,
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
                // Itinerary list
                Expanded(
                  child: ListView.builder(
                    padding: const EdgeInsets.all(16),
                    itemCount: itinerary.length,
                    itemBuilder: (context, index) {
                      final day = itinerary[index];
                      final isExpanded = expandedDay == day.day;

                      return ItineraryDayCard(
                        day: day,
                        isExpanded: isExpanded,
                        onExpand: () {
                          ref
                              .read(itineraryViewModelProvider.notifier)
                              .toggleDay(day.day);
                        },
                      );
                    },
                  ),
                ),
              ],
            ),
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
      floatingActionButton: FloatingActionButton(
        onPressed: () {
          Navigator.pushNamed(context, '/home');
        },
        backgroundColor: const Color(0xFF2196F3),
        child: const Icon(Icons.home),
      ),
    );
  }
}
