import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../services/goibibo_api.dart';

/// Provider for hotel search
final hotelSearchProvider = FutureProvider.family<List<HotelOption>, String>(
  (ref, destination) async {
    return GoibiboAPI.searchHotels(
      destination: destination,
      checkInDate: DateTime.now(),
      checkOutDate: DateTime.now().add(const Duration(days: 3)),
      rooms: 1,
      guests: 2,
    );
  },
);

class HotelsScreen extends ConsumerStatefulWidget {
  final String destination;
  final DateTime checkIn;
  final DateTime checkOut;
  final int rooms;
  final int guests;
  final double? maxBudget;

  const HotelsScreen({
    Key? key,
    required this.destination,
    required this.checkIn,
    required this.checkOut,
    required this.rooms,
    required this.guests,
    this.maxBudget,
  }) : super(key: key);

  @override
  ConsumerState<HotelsScreen> createState() => _HotelsScreenState();
}

class _HotelsScreenState extends ConsumerState<HotelsScreen> {
  late String _sortBy; // price, rating, availability
  late int _filterStars; // 0 = all, 1-5 = specific stars

  @override
  void initState() {
    super.initState();
    _sortBy = 'price';
    _filterStars = 0;
  }

  List<HotelOption> _sortHotels(List<HotelOption> hotels) {
    final filtered = _filterStars == 0
        ? hotels
        : hotels.where((h) => h.star >= _filterStars).toList();

    switch (_sortBy) {
      case 'price':
        filtered.sort((a, b) => a.pricePerNight.compareTo(b.pricePerNight));
        break;
      case 'rating':
        filtered.sort((a, b) => b.rating.compareTo(a.rating));
        break;
      case 'availability':
        filtered.sort((a, b) => b.availability.compareTo(a.availability));
        break;
    }

    return filtered;
  }

  @override
  Widget build(BuildContext context) {
    final hotelsAsync = ref.watch(hotelSearchProvider(widget.destination));

    return Scaffold(
      appBar: AppBar(
        title: const Text('🏨 Hotels'),
        backgroundColor: Colors.teal,
        elevation: 0,
        actions: [
          IconButton(
            icon: const Icon(Icons.filter_list),
            onPressed: () => _showFilterMenu(),
          ),
        ],
      ),
      body: hotelsAsync.when(
        loading: () => const Center(
          child: CircularProgressIndicator(),
        ),
        error: (err, stack) => Center(
          child: Text('Error loading hotels: $err'),
        ),
        data: (hotels) {
          if (hotels.isEmpty) {
            return Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Icon(
                    Icons.hotel,
                    size: 80,
                    color: Colors.grey[400],
                  ),
                  const SizedBox(height: 20),
                  const Text(
                    'No hotels found',
                    style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                  ),
                  const SizedBox(height: 10),
                  const Text(
                    'Try adjusting your filters',
                    style: TextStyle(color: Colors.grey),
                  ),
                ],
              ),
            );
          }

          final sortedHotels = _sortHotels(hotels);

          return SingleChildScrollView(
            child: Column(
              children: [
                // Search Info
                Container(
                  padding: const EdgeInsets.all(16),
                  color: Colors.teal[50],
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        widget.destination,
                        style: const TextStyle(
                          fontSize: 18,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      const SizedBox(height: 8),
                      Text(
                        '📅 ${widget.checkIn.toString().split(' ')[0]} to ${widget.checkOut.toString().split(' ')[0]}',
                        style: const TextStyle(color: Colors.grey),
                      ),
                      Text(
                        '👥 ${widget.rooms} Room${widget.rooms > 1 ? 's' : ''} • ${widget.guests} Guest${widget.guests > 1 ? 's' : ''}',
                        style: const TextStyle(color: Colors.grey),
                      ),
                      const SizedBox(height: 8),
                      Text(
                        '🔍 Found ${hotels.length} hotels',
                        style: const TextStyle(
                          fontWeight: FontWeight.w500,
                          color: Colors.teal,
                        ),
                      ),
                    ],
                  ),
                ),

                // Sort & Filter Info
                Padding(
                  padding: const EdgeInsets.all(12),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(
                        'Sort: $_sortBy',
                        style: const TextStyle(fontSize: 12, color: Colors.grey),
                      ),
                      if (_filterStars > 0)
                        Text(
                          'Filter: $_filterStars+ stars',
                          style:
                              const TextStyle(fontSize: 12, color: Colors.grey),
                        ),
                    ],
                  ),
                ),

                // Hotels List
                ListView.builder(
                  physics: const NeverScrollableScrollPhysics(),
                  shrinkWrap: true,
                  itemCount: sortedHotels.length,
                  itemBuilder: (context, index) {
                    final hotel = sortedHotels[index];
                    return _buildHotelCard(hotel);
                  },
                ),
              ],
            ),
          );
        },
      ),
    );
  }

  Widget _buildHotelCard(HotelOption hotel) {
    final nights = widget.checkOut.difference(widget.checkIn).inDays;
    final totalPrice = hotel.pricePerNight * widget.rooms * nights;

    return Card(
      margin: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Image
          Stack(
            children: [
              ClipRRect(
                borderRadius: const BorderRadius.only(
                  topLeft: Radius.circular(12),
                  topRight: Radius.circular(12),
                ),
                child: Image.network(
                  hotel.imageUrl,
                  height: 180,
                  width: double.infinity,
                  fit: BoxFit.cover,
                  errorBuilder: (context, error, stackTrace) {
                    return Container(
                      height: 180,
                      color: Colors.grey[300],
                      child: const Center(
                        child: Icon(Icons.hotel, size: 60),
                      ),
                    );
                  },
                ),
              ),
              // Star Badge
              Positioned(
                top: 8,
                right: 8,
                child: Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 8,
                    vertical: 4,
                  ),
                  decoration: BoxDecoration(
                    color: Colors.amber,
                    borderRadius: BorderRadius.circular(4),
                  ),
                  child: Text(
                    '${'⭐' * hotel.star} ${hotel.star}',
                    style: const TextStyle(
                      fontSize: 12,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
              ),
            ],
          ),

          // Hotel Details
          Padding(
            padding: const EdgeInsets.all(12),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  hotel.name,
                  style: const TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.bold,
                  ),
                  maxLines: 2,
                ),
                const SizedBox(height: 4),
                Text(
                  '📍 ${hotel.location}',
                  style: const TextStyle(
                    fontSize: 12,
                    color: Colors.grey,
                  ),
                ),
                const SizedBox(height: 8),
                Row(
                  children: [
                    Icon(Icons.star, size: 16, color: Colors.amber),
                    const SizedBox(width: 4),
                    Text(
                      '${hotel.rating} (${hotel.reviews} reviews)',
                      style: const TextStyle(fontSize: 12),
                    ),
                  ],
                ),
                const SizedBox(height: 8),
                Text(
                  hotel.description,
                  style: const TextStyle(
                    fontSize: 12,
                    color: Colors.grey,
                  ),
                  maxLines: 2,
                ),
                const SizedBox(height: 12),

                // Amenities
                Wrap(
                  spacing: 4,
                  runSpacing: 4,
                  children: hotel.amenities.take(3).map((amenity) {
                    return Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 8,
                        vertical: 4,
                      ),
                      decoration: BoxDecoration(
                        color: Colors.teal[50],
                        borderRadius: BorderRadius.circular(4),
                      ),
                      child: Text(
                        amenity,
                        style: const TextStyle(fontSize: 10),
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                      ),
                    );
                  }).toList(),
                ),
                const SizedBox(height: 12),

                // Price & Booking
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          '₹${hotel.pricePerNight.toStringAsFixed(0)}/night',
                          style: const TextStyle(
                            fontSize: 14,
                            fontWeight: FontWeight.bold,
                            color: Colors.teal,
                          ),
                        ),
                        Text(
                          'Total: ₹${totalPrice.toStringAsFixed(0)}',
                          style: const TextStyle(
                            fontSize: 12,
                            color: Colors.grey,
                          ),
                        ),
                      ],
                    ),
                    ElevatedButton.icon(
                      onPressed: () {
                        ScaffoldMessenger.of(context).showSnackBar(
                          SnackBar(
                            content: Text(
                              '✅ ${hotel.name} added to cart!',
                            ),
                          ),
                        );
                      },
                      icon: const Icon(Icons.add),
                      label: const Text('Book'),
                      style: ElevatedButton.styleFrom(
                        backgroundColor: Colors.teal,
                      ),
                    ),
                  ],
                ),

                // Availability
                const SizedBox(height: 8),
                Text(
                  '🟢 ${hotel.availability} rooms available',
                  style: const TextStyle(
                    fontSize: 12,
                    color: Colors.green,
                    fontWeight: FontWeight.w500,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  void _showFilterMenu() {
    showModalBottomSheet(
      context: context,
      builder: (context) {
        return StatefulBuilder(
          builder: (context, setState) {
            return Container(
              padding: const EdgeInsets.all(20),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text(
                    'Sort & Filter',
                    style: TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const SizedBox(height: 20),

                  // Sort Options
                  const Text(
                    'Sort by:',
                    style: TextStyle(fontWeight: FontWeight.w500),
                  ),
                  const SizedBox(height: 10),
                  SingleChildScrollView(
                    scrollDirection: Axis.horizontal,
                    child: Row(
                      children: [
                        _buildSortChip('Price', 'price', setState),
                        const SizedBox(width: 8),
                        _buildSortChip('Rating', 'rating', setState),
                        const SizedBox(width: 8),
                        _buildSortChip('Availability', 'availability', setState),
                      ],
                    ),
                  ),
                  const SizedBox(height: 20),

                  // Star Filter
                  const Text(
                    'Minimum stars:',
                    style: TextStyle(fontWeight: FontWeight.w500),
                  ),
                  const SizedBox(height: 10),
                  Wrap(
                    spacing: 8,
                    children: [
                      _buildStarChip(0, 'All', setState),
                      _buildStarChip(3, '3+', setState),
                      _buildStarChip(4, '4+', setState),
                      _buildStarChip(5, '5⭐', setState),
                    ],
                  ),
                  const SizedBox(height: 20),
                  SizedBox(
                    width: double.infinity,
                    child: ElevatedButton(
                      onPressed: () => Navigator.pop(context),
                      style: ElevatedButton.styleFrom(
                        backgroundColor: Colors.teal,
                      ),
                      child: const Text('Apply'),
                    ),
                  ),
                ],
              ),
            );
          },
        );
      },
    );
  }

  Widget _buildSortChip(
    String label,
    String value,
    StateSetter setState,
  ) {
    return FilterChip(
      label: Text(label),
      selected: _sortBy == value,
      onSelected: (selected) {
        setState(() => _sortBy = value);
        this.setState(() {});
      },
      backgroundColor: Colors.grey[200],
      selectedColor: Colors.teal,
      labelStyle: TextStyle(
        color: _sortBy == value ? Colors.white : Colors.black,
      ),
    );
  }

  Widget _buildStarChip(int stars, String label, StateSetter setState) {
    return FilterChip(
      label: Text(label),
      selected: _filterStars == stars,
      onSelected: (selected) {
        setState(() => _filterStars = stars);
        this.setState(() {});
      },
      backgroundColor: Colors.grey[200],
      selectedColor: Colors.amber,
    );
  }
}
