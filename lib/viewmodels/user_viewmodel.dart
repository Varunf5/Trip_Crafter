import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../models/models.dart';

/// ViewModel for managing user authentication and profile
class UserViewModel extends StateNotifier<User?> {
  UserViewModel() : super(null);

  /// Login with email and password
  Future<void> login(
    String username,
    String password,
    String name,
    double budget,
    String userEmail,
    String userPhone,
  ) async {
    // Accept any non-empty credentials
    if (username.isNotEmpty && password.isNotEmpty && name.isNotEmpty && budget > 0) {
      state = User(
        id: 'user_${DateTime.now().millisecondsSinceEpoch}',
        name: name,
        email: userEmail.isNotEmpty ? userEmail : '$username@tripcrafted.com',
        budget: budget,
        phone: userPhone.isNotEmpty ? userPhone : '+91-9999999999',
        city: 'New Delhi',
      );
    } else {
      throw Exception('Please fill all fields. Budget must be greater than 0.');
    }
  }

  /// Logout current user
  void logout() {
    state = null;
  }

  /// Update user profile
  void updateProfile({
    String? name,
    String? email,
    double? budget,
    String? phone,
    String? city,
  }) {
    if (state != null) {
      state = state!.copyWith(
        name: name,
        email: email,
        budget: budget,
        phone: phone,
        city: city,
      );
    }
  }

  /// Check if user is logged in
  bool get isLoggedIn => state != null;
}

/// Riverpod provider for UserViewModel
final userViewModelProvider = StateNotifierProvider<UserViewModel, User?>(
  (ref) => UserViewModel(),
);
