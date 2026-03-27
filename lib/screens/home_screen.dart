import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:cached_network_image/cached_network_image.dart';
import '../models/models.dart';
import '../viewmodels/viewmodels.dart';
import '../widgets/widgets.dart';

/// Home screen with trip search form
class HomeScreen extends ConsumerStatefulWidget {
  const HomeScreen({Key? key}) : super(key: key);

  @override
  ConsumerState<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends ConsumerState<HomeScreen> {
  late TextEditingController originController;
  late TextEditingController destinationController;
  late TextEditingController budgetController;
  late TextEditingController travelersController;
  late DateTime startDate;
  late DateTime endDate;

  final travelModes = ['Flight', 'Train', 'Bus', 'Car'];
  late String selectedMode;

  @override
  void initState() {
    super.initState();
    final search = ref.read(searchViewModelProvider);
    final user = ref.read(userViewModelProvider);
    originController = TextEditingController(text: search?.origin ?? '');
    destinationController =
      TextEditingController(text: search?.destination ?? '');
    // Use user's budget from profile if present, otherwise fall back to search
    final initialBudget = user?.budget ?? search?.budget;
    budgetController = TextEditingController(text: initialBudget?.toString() ?? '');
    travelersController =
        TextEditingController(text: search?.numberOfTravelers.toString() ?? '1');
    startDate = search?.startDate ?? DateTime.now().add(const Duration(days: 1));
    endDate = search?.endDate ?? DateTime.now().add(const Duration(days: 8));
    selectedMode = search?.travelMode.toLowerCase() ?? 'flight';
  }

  @override
  void dispose() {
    originController.dispose();
    destinationController.dispose();
    budgetController.dispose();
    travelersController.dispose();
    super.dispose();
  }

  void _planTrip() {
    if (originController.text.isEmpty ||
        destinationController.text.isEmpty ||
        budgetController.text.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Please fill in all required fields'),
          backgroundColor: Colors.red,
        ),
      );
      return;
    }

    final searchViewModel = ref.read(searchViewModelProvider.notifier);
    searchViewModel
      ..setOrigin(originController.text)
      ..setDestination(destinationController.text)
      ..setStartDate(startDate)
      ..setEndDate(endDate)
      ..setTravelMode(selectedMode)
      ..setBudget(double.parse(budgetController.text))
      ..setNumberOfTravelers(int.parse(travelersController.text));

    Navigator.pushNamed(context, '/travel-options');
  }

  @override
  Widget build(BuildContext context) {
    final user = ref.watch(userViewModelProvider);

    return Scaffold(
      appBar: AppBar(
        title: const Text('TripCrafter'),
        elevation: 0,
        actions: [
          // Profile button
          if (user != null)
            Padding(
              padding: const EdgeInsets.only(right: 8),
              child: GestureDetector(
                onTap: () => Navigator.pushNamed(context, '/profile'),
                child: Tooltip(
                  message: user.name,
                  child: ClipRRect(
                    borderRadius: BorderRadius.circular(20),
                    child: CachedNetworkImage(
                      imageUrl: user.profileImage,
                      width: 40,
                      height: 40,
                      fit: BoxFit.cover,
                      errorWidget: (context, url, error) => Container(
                        width: 40,
                        height: 40,
                        decoration: BoxDecoration(
                          color: const Color(0xFF2196F3),
                          borderRadius: BorderRadius.circular(20),
                        ),
                        child: const Icon(Icons.person,
                            color: Colors.white, size: 20),
                      ),
                    ),
                  ),
                ),
              ),
            ),
          IconButton(
            icon: const Icon(Icons.settings),
            onPressed: () => Navigator.pushNamed(context, '/settings'),
          ),
        ],
      ),
      body: user == null
          ? const Center(child: Text('Please login first'))
          : SingleChildScrollView(
              padding: const EdgeInsets.all(20),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // User greeting
                  Container(
                    padding: const EdgeInsets.all(16),
                    decoration: BoxDecoration(
                      gradient: LinearGradient(
                        colors: [
                          const Color(0xFF2196F3),
                          const Color(0xFF2196F3).withOpacity(0.7),
                        ],
                      ),
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          'Welcome, ${user.name}! 👋',
                          style: const TextStyle(
                            fontSize: 20,
                            fontWeight: FontWeight.bold,
                            color: Colors.white,
                          ),
                        ),
                        const SizedBox(height: 4),
                        const Text(
                          'Let\'s plan your next adventure',
                          style: TextStyle(
                            fontSize: 13,
                            color: Colors.white70,
                          ),
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: 24),
                  // Header
                  const Text(
                    'Plan Your Journey',
                    style: TextStyle(
                      fontSize: 28,
                      fontWeight: FontWeight.bold,
                      color: Color(0xFF333333),
                    ),
                  ),
                  const SizedBox(height: 8),
                  const Text(
                    'Enter your travel details to get started',
                    style: TextStyle(
                      fontSize: 14,
                      color: Color(0xFF666666),
                    ),
                  ),
                  const SizedBox(height: 32),

                  // Origin field
                  InputField(
                    label: 'Origin City',
                    hint: 'e.g., New York',
                    controller: originController,
                  ),
            const SizedBox(height: 20),

            // Destination field
            InputField(
              label: 'Destination City',
              hint: 'e.g., Paris',
              controller: destinationController,
            ),
            const SizedBox(height: 20),

            // Date range selection
            Row(
              children: [
                Expanded(
                  child: DatePickerWidget(
                    label: 'Start Date',
                    initialDate: startDate,
                    onDateSelected: (date) {
                      setState(() => startDate = date);
                    },
                    firstDate: DateTime.now(),
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: DatePickerWidget(
                    label: 'End Date',
                    initialDate: endDate,
                    onDateSelected: (date) {
                      setState(() => endDate = date);
                    },
                    firstDate: startDate,
                  ),
                ),
              ],
            ),
            const SizedBox(height: 20),

            // Travel mode selector
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text(
                  'Travel Mode',
                  style: TextStyle(
                    fontWeight: FontWeight.w600,
                    fontSize: 14,
                    color: Color(0xFF333333),
                  ),
                ),
                const SizedBox(height: 8),
                SingleChildScrollView(
                  scrollDirection: Axis.horizontal,
                  child: Row(
                    children: travelModes.map((mode) {
                      final isSelected = selectedMode == mode.toLowerCase();
                      return Padding(
                        padding: const EdgeInsets.only(right: 12),
                        child: FilterChip(
                          label: Text(mode),
                          selected: isSelected,
                          onSelected: (selected) {
                            setState(() {
                              selectedMode = mode.toLowerCase();
                            });
                          },
                          backgroundColor: const Color(0xFFF5F5F5),
                          selectedColor: const Color(0xFF2196F3),
                          labelStyle: TextStyle(
                            color: isSelected ? Colors.white : const Color(0xFF333333),
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                      );
                    }).toList(),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 20),

            // Budget field
            InputField(
              label: 'Budget (₹)',
              hint: 'Enter your budget',
              controller: budgetController,
              keyboardType: TextInputType.number,
            ),
            const SizedBox(height: 20),

            // Number of travelers
            InputField(
              label: 'Number of Travelers',
              hint: '1',
              controller: travelersController,
              keyboardType: TextInputType.number,
            ),
            const SizedBox(height: 32),

            // Plan Trip Button
            SizedBox(
              width: double.infinity,
              height: 56,
              child: ElevatedButton(
                onPressed: _planTrip,
                style: ElevatedButton.styleFrom(
                  backgroundColor: const Color(0xFF2196F3),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                ),
                child: const Text(
                  'Plan My Trip',
                  style: TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.bold,
                    color: Colors.white,
                  ),
                ),
              ),
            ),
            const SizedBox(height: 20),
          ],
        ),
      ),
    );
  }
}
