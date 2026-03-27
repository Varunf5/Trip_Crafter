/// Place model representing attractions and destinations
class Place {
  final String id;
  final String name;
  final String description;
  final String address;
  final List<String> imageUrls;
  final double lat;
  final double lng;
  final double? estimatedCost;

  Place({
    required this.id,
    required this.name,
    required this.description,
    required this.address,
    required this.imageUrls,
    required this.lat,
    required this.lng,
    this.estimatedCost,
  });

  /// Create a copy of the place with modified fields
  Place copyWith({
    String? id,
    String? name,
    String? description,
    String? address,
    List<String>? imageUrls,
    double? lat,
    double? lng,
    double? estimatedCost,
  }) {
    return Place(
      id: id ?? this.id,
      name: name ?? this.name,
      description: description ?? this.description,
      address: address ?? this.address,
      imageUrls: imageUrls ?? this.imageUrls,
      lat: lat ?? this.lat,
      lng: lng ?? this.lng,
      estimatedCost: estimatedCost ?? this.estimatedCost,
    );
  }

  @override
  String toString() =>
      'Place(id: $id, name: $name, description: $description, address: $address)';
}
