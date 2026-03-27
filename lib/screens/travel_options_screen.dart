import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../models/models.dart';
import '../viewmodels/viewmodels.dart';
import '../widgets/widgets.dart';

/// Screen displaying available travel options
class TravelOptionsScreen extends ConsumerWidget {
  const TravelOptionsScreen({Key? key}) : super(key: key);

  /// Calculate total item count including separator
  int _getItemCount(List<TravelOption> options) {
    final onwardCount = options.where((o) => !o.isReturn).length;
    final returnCount = options.where((o) => o.isReturn).length;
    // Add 1 for separator if both types exist
    return onwardCount + returnCount + (onwardCount > 0 && returnCount > 0 ? 1 : 0);
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final search = ref.watch(searchViewModelProvider);
    final travelOptionsAsync =
        ref.watch(travelOptionsProvider(search!));
    final selectedOption = ref.watch(travelOptionsViewModelProvider);
    final userAsync = ref.watch(userViewModelProvider);

    return Scaffold(
      appBar: AppBar(
        title: const Text('Travel Options'),
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back),
          onPressed: () => Navigator.pop(context),
        ),
      ),
      body: travelOptionsAsync.when(
        data: (options) {
          // Filter options by user budget
          final filteredOptions = userAsync != null
              ? options
                  .where((option) =>
                      option.price * search.numberOfTravelers <=
                      userAsync.budget)
                  .toList()
              : options;

          return Column(
          children: [
            // Header with route info
            Container(
              padding: const EdgeInsets.all(16),
              color: const Color(0xFFF5F5F5),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            search.origin,
                            style: const TextStyle(
                              fontSize: 16,
                              fontWeight: FontWeight.bold,
                              color: Color(0xFF333333),
                            ),
                          ),
                          const Text(
                            'Departure',
                            style: TextStyle(
                              fontSize: 12,
                              color: Color(0xFF999999),
                            ),
                          ),
                        ],
                      ),
                      const Icon(
                        Icons.arrow_forward,
                        color: Color(0xFF2196F3),
                        size: 24,
                      ),
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.end,
                        children: [
                          Text(
                            search.destination,
                            style: const TextStyle(
                              fontSize: 16,
                              fontWeight: FontWeight.bold,
                              color: Color(0xFF333333),
                            ),
                          ),
                          const Text(
                            'Arrival',
                            style: TextStyle(
                              fontSize: 12,
                              color: Color(0xFF999999),
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                  const SizedBox(height: 12),
                  if (userAsync != null)
                    Text(
                      'Your Budget: ₹${userAsync.budget.toStringAsFixed(0)}',
                      style: const TextStyle(
                        fontSize: 12,
                        fontWeight: FontWeight.w600,
                        color: Color(0xFF4CAF50),
                      ),
                    ),
                  const SizedBox(height: 8),
                  if (filteredOptions.length < options.length)
                    Text(
                      'Showing ${filteredOptions.length} of ${options.length} options within your budget',
                      style: const TextStyle(
                        fontSize: 13,
                        color: Color(0xFF666666),
                      ),
                    )
                  else
                    Text(
                      'Found ${filteredOptions.length} options for ${search.numberOfTravelers} traveler${search.numberOfTravelers > 1 ? 's' : ''}',
                      style: const TextStyle(
                        fontSize: 13,
                        color: Color(0xFF666666),
                      ),
                    ),
                ],
              ),
            ),
            // Recommendation banner
            if (userAsync != null)
              Container(
                padding: const EdgeInsets.all(12),
                margin: const EdgeInsets.all(16),
                decoration: BoxDecoration(
                  color: const Color(0xFF2196F3).withValues(alpha: 0.1),
                  border: Border.all(color: const Color(0xFF2196F3), width: 1),
                  borderRadius: BorderRadius.circular(8),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Row(
                      children: [
                        Icon(Icons.lightbulb_outline, size: 16, color: Color(0xFF2196F3)),
                        SizedBox(width: 8),
                        Text(
                          'Our Recommendation',
                          style: TextStyle(
                            fontSize: 12,
                            fontWeight: FontWeight.bold,
                            color: Color(0xFF2196F3),
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 8),
                    _buildRecommendation(userAsync.budget, search.numberOfTravelers),
                  ],
                ),
              ),
            // Empty state or options list
            if (filteredOptions.isEmpty)
              Expanded(
                child: Center(
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Icon(
                        Icons.travel_explore,
                        size: 64,
                        color: const Color(0xFF999999).withOpacity(0.5),
                      ),
                      const SizedBox(height: 16),
                      const Text(
                        'No options within your budget',
                        style: TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.bold,
                          color: Color(0xFF333333),
                        ),
                      ),
                      const SizedBox(height: 8),
                      const Text(
                        'Please try increasing your budget\nor changing your travel dates',
                        textAlign: TextAlign.center,
                        style: TextStyle(
                          fontSize: 13,
                          color: Color(0xFF999999),
                        ),
                      ),
                    ],
                  ),
                ),
              )
            else
              // Options list - Onward and Return Journey
              Expanded(
                child: ListView.builder(
                  padding: const EdgeInsets.all(16),
                  itemCount: _getItemCount(filteredOptions),
                  itemBuilder: (context, index) {
                    // Separate onward and return journeys
                    final onwardOptions = filteredOptions.where((o) => !o.isReturn).toList();
                    final returnOptions = filteredOptions.where((o) => o.isReturn).toList();
                    
                    // Add separator between onward and return
                    if (index == onwardOptions.length && returnOptions.isNotEmpty) {
                      return Padding(
                        padding: const EdgeInsets.symmetric(vertical: 16),
                        child: Column(
                          children: [
                            Divider(
                              color: Colors.grey[300],
                              thickness: 1,
                            ),
                            const SizedBox(height: 8),
                            const Text(
                              '↩️ Return Journey Options',
                              style: TextStyle(
                                fontSize: 14,
                                fontWeight: FontWeight.bold,
                                color: Color(0xFF2196F3),
                              ),
                            ),
                            const SizedBox(height: 8),
                            Divider(
                              color: Colors.grey[300],
                              thickness: 1,
                            ),
                          ],
                        ),
                      );
                    }
                    
                    // Calculate actual option index
                    int optionIndex = index;
                    if (index > onwardOptions.length && returnOptions.isNotEmpty) {
                      optionIndex = index - 1 - onwardOptions.length;
                    }
                    
                    final option = index < onwardOptions.length
                        ? onwardOptions[index]
                        : returnOptions[optionIndex];
                    
                    final isSelected = selectedOption?.id == option.id;

                    return Padding(
                      padding: const EdgeInsets.only(bottom: 16),
                      child: TravelOptionCard(
                        option: option,
                        isSelected: isSelected,
                        onSelect: () {
                          ref
                              .read(travelOptionsViewModelProvider.notifier)
                              .selectTravelOption(option);
                          // Show confirmation and navigate
                          ScaffoldMessenger.of(context).showSnackBar(
                            SnackBar(
                              content: Text(
                                '${option.isReturn ? 'Return journey' : 'Onward journey'} selected!',
                              ),
                              duration: const Duration(milliseconds: 800),
                            ),
                          );
                        },
                      ),
                    );
                  },
                ),
              ),
            // Bottom action button
            if (selectedOption != null)
              Padding(
                padding: const EdgeInsets.all(16),
                child: SizedBox(
                  width: double.infinity,
                  height: 56,
                  child: ElevatedButton(
                    onPressed: () {
                      Navigator.pushNamed(context, '/itinerary');
                    },
                    style: ElevatedButton.styleFrom(
                      backgroundColor: const Color(0xFF4CAF50),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(12),
                      ),
                    ),
                    child: const Text(
                      'Continue to Itinerary',
                      style: TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.bold,
                        color: Colors.white,
                      ),
                    ),
                  ),
                ),
              ),
          ],
          );
        },
        loading: () => const Center(
          child: CircularProgressIndicator(),
        ),
        error: (error, stackTrace) => Center(
          child: Text('Error: $error'),
        ),
      ),
    );
  }

  /// Build transport recommendation based on budget
  Widget _buildRecommendation(double budget, int travelers) {
    final pricePerPerson = budget / travelers;
    
    if (pricePerPerson > 5000) {
      return const Text(
        '✈️ Flight: Premium budget allows fastest travel',
        style: TextStyle(fontSize: 12, color: Color(0xFF333333)),
      );
    } else if (pricePerPerson > 2000) {
      return const Text(
        '🚆 Train: Great balance of comfort and economy',
        style: TextStyle(fontSize: 12, color: Color(0xFF333333)),
      );
    } else if (pricePerPerson > 800) {
      return const Text(
        '🚌 Bus: Budget-friendly with good connectivity',
        style: TextStyle(fontSize: 12, color: Color(0xFF333333)),
      );
    } else {
      return const Text(
        '🚌 Bus: Most economical option for your budget',
        style: TextStyle(fontSize: 12, color: Color(0xFF333333)),
      );
    }
  }
}
