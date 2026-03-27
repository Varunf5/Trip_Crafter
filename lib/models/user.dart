/// User model for authentication and profile management
class User {
  final String id;
  final String name;
  final String email;
  final double budget;
  final String profileImage;
  final String phone;
  final String city;

  User({
    required this.id,
    required this.name,
    required this.email,
    required this.budget,
    this.profileImage = 'https://images.unsplash.com/photo-1535713707442-18ad1b54d6b3?w=200&q=80',
    this.phone = '+91-9876543210',
    this.city = 'New Delhi',
  });

  /// Create a copy with modified fields
  User copyWith({
    String? id,
    String? name,
    String? email,
    double? budget,
    String? profileImage,
    String? phone,
    String? city,
  }) {
    return User(
      id: id ?? this.id,
      name: name ?? this.name,
      email: email ?? this.email,
      budget: budget ?? this.budget,
      profileImage: profileImage ?? this.profileImage,
      phone: phone ?? this.phone,
      city: city ?? this.city,
    );
  }

  @override
  String toString() =>
      'User(id: $id, name: $name, email: $email, budget: ₹$budget)';
}
