/// Travel option model representing available transport options
class TravelOption {
  final String id;
  final String mode; // flight, train, bus, car
  final String provider;
  final double price;
  final double durationHours;
  final DateTime departure;
  final DateTime arrival;
  final bool isReturn; // true for return journey
  final DateTime? returnDeparture; // for return trip
  final DateTime? returnArrival; // for return trip
  final double returnPrice; // 0 if not return option

  TravelOption({
    required this.id,
    required this.mode,
    required this.provider,
    required this.price,
    required this.durationHours,
    required this.departure,
    required this.arrival,
    this.isReturn = false,
    this.returnDeparture,
    this.returnArrival,
    this.returnPrice = 0,
  });

  /// Create a copy of the travel option with modified fields
  TravelOption copyWith({
    String? id,
    String? mode,
    String? provider,
    double? price,
    double? durationHours,
    DateTime? departure,
    DateTime? arrival,
    bool? isReturn,
    DateTime? returnDeparture,
    DateTime? returnArrival,
    double? returnPrice,
  }) {
    return TravelOption(
      id: id ?? this.id,
      mode: mode ?? this.mode,
      provider: provider ?? this.provider,
      price: price ?? this.price,
      durationHours: durationHours ?? this.durationHours,
      departure: departure ?? this.departure,
      arrival: arrival ?? this.arrival,
      isReturn: isReturn ?? this.isReturn,
      returnDeparture: returnDeparture ?? this.returnDeparture,
      returnArrival: returnArrival ?? this.returnArrival,
      returnPrice: returnPrice ?? this.returnPrice,
    );
  }

  @override
  String toString() =>
      'TravelOption(id: $id, mode: $mode, provider: $provider, price: $price, durationHours: $durationHours)';
}
