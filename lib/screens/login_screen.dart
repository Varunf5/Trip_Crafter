import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../viewmodels/viewmodels.dart';
import '../widgets/widgets.dart';

/// Login screen with demo credentials
class LoginScreen extends ConsumerStatefulWidget {
  const LoginScreen({Key? key}) : super(key: key);

  @override
  ConsumerState<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends ConsumerState<LoginScreen> {
  late TextEditingController usernameController;
  late TextEditingController passwordController;
  late TextEditingController nameController;
  late TextEditingController budgetController;
  late TextEditingController emailController;
  late TextEditingController phoneController;
  bool _showPassword = false;
  bool _isLoading = false;
  String? _errorMessage;

  @override
  void initState() {
    super.initState();
    usernameController = TextEditingController();
    passwordController = TextEditingController();
    nameController = TextEditingController();
    budgetController = TextEditingController();
    emailController = TextEditingController();
    phoneController = TextEditingController();
  }

  @override
  void dispose() {
    usernameController.dispose();
    passwordController.dispose();
    nameController.dispose();
    budgetController.dispose();
    emailController.dispose();
    phoneController.dispose();
    super.dispose();
  }

  void _handleLogin() async {
    setState(() {
      _isLoading = true;
      _errorMessage = null;
    });

    try {
      await Future.delayed(const Duration(seconds: 1));

      final userViewModel = ref.read(userViewModelProvider.notifier);
      final budget = double.tryParse(budgetController.text) ?? 50000.0;

      userViewModel.login(
        usernameController.text,
        passwordController.text,
        nameController.text,
        budget,
        emailController.text,
        phoneController.text,
      );

      if (mounted) {
        Navigator.pushReplacementNamed(context, '/home');
      }
    } catch (e) {
      setState(() {
        _errorMessage = e.toString().replaceAll('Exception: ', '');
      });
    } finally {
      setState(() {
        _isLoading = false;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        decoration: BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
            colors: [
              const Color(0xFF2196F3),
              const Color(0xFF2196F3).withOpacity(0.7),
            ],
          ),
        ),
        child: SafeArea(
          child: SingleChildScrollView(
            child: Padding(
              padding: const EdgeInsets.all(20),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  const SizedBox(height: 40),
                  // Logo
                  Container(
                    alignment: Alignment.center,
                    child: const Text(
                      '✈️ TripCrafter',
                      style: TextStyle(
                        fontSize: 32,
                        fontWeight: FontWeight.bold,
                        color: Colors.white,
                      ),
                    ),
                  ),
                  const SizedBox(height: 12),
                  const Text(
                    'Plan Your Perfect Journey',
                    textAlign: TextAlign.center,
                    style: TextStyle(
                      fontSize: 16,
                      color: Colors.white70,
                    ),
                  ),
                  const SizedBox(height: 40),
                  // Login card
                  Card(
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(16),
                    ),
                    elevation: 8,
                    child: Padding(
                      padding: const EdgeInsets.all(24),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          const Text(
                            'Welcome Back',
                            style: TextStyle(
                              fontSize: 20,
                              fontWeight: FontWeight.bold,
                              color: Color(0xFF333333),
                            ),
                          ),
                          const SizedBox(height: 24),
                          // Username
                          InputField(
                            label: 'Username',
                            hint: 'Enter username',
                            controller: usernameController,
                            keyboardType: TextInputType.text,
                            suffix: const Icon(Icons.person),
                          ),
                          const SizedBox(height: 16),
                          // Password
                          InputField(
                            label: 'Password',
                            hint: 'Enter password',
                            controller: passwordController,
                            keyboardType: TextInputType.text,
                            suffix: _showPassword
                                ? const Icon(Icons.visibility)
                                : const Icon(Icons.visibility_off),
                            onTap: () {
                              setState(() => _showPassword = !_showPassword);
                            },
                          ),
                          const SizedBox(height: 16),
                          // Full name
                          InputField(
                            label: 'Full Name',
                            hint: 'Your full name',
                            controller: nameController,
                            keyboardType: TextInputType.text,
                            suffix: const Icon(Icons.person_outline),
                          ),
                          const SizedBox(height: 16),
                          // Budget
                          InputField(
                            label: 'Budget (₹)',
                            hint: 'Trip budget in rupees',
                            controller: budgetController,
                            keyboardType: TextInputType.number,
                            suffix: const Icon(Icons.wallet),
                          ),
                          const SizedBox(height: 16),
                          // Email
                          InputField(
                            label: 'Email Address',
                            hint: 'your.email@example.com',
                            controller: emailController,
                            keyboardType: TextInputType.emailAddress,
                            suffix: const Icon(Icons.email_outlined),
                          ),
                          const SizedBox(height: 16),
                          // Phone
                          InputField(
                            label: 'Phone Number',
                            hint: '+91-XXXXXXXXXX',
                            controller: phoneController,
                            keyboardType: TextInputType.phone,
                            suffix: const Icon(Icons.phone_outlined),
                          ),
                          const SizedBox(height: 16),
                          // Demo info hint
                          Container(
                            padding: const EdgeInsets.all(8),
                            decoration: BoxDecoration(
                              color: const Color(0xFF2196F3).withValues(alpha: 0.1),
                              borderRadius: BorderRadius.circular(6),
                            ),
                            child: const Text(
                              'Demo Account: demo / demo',
                              style: TextStyle(
                                fontSize: 11,
                                color: Color(0xFF2196F3),
                              ),
                            ),
                          ),
                          // Error message
                          if (_errorMessage != null)
                            Padding(
                              padding: const EdgeInsets.only(top: 16),
                              child: Container(
                                padding: const EdgeInsets.all(12),
                                decoration: BoxDecoration(
                                  color: Colors.red.withOpacity(0.1),
                                  borderRadius: BorderRadius.circular(8),
                                  border: Border.all(color: Colors.red),
                                ),
                                child: Text(
                                  _errorMessage!,
                                  style: const TextStyle(
                                    color: Colors.red,
                                    fontSize: 12,
                                  ),
                                ),
                              ),
                            ),
                          const SizedBox(height: 24),
                          // Login button
                          SizedBox(
                            width: double.infinity,
                            height: 48,
                            child: ElevatedButton(
                              onPressed: _isLoading ? null : _handleLogin,
                              style: ElevatedButton.styleFrom(
                                backgroundColor: const Color(0xFF2196F3),
                                shape: RoundedRectangleBorder(
                                  borderRadius: BorderRadius.circular(12),
                                ),
                              ),
                              child: _isLoading
                                  ? const SizedBox(
                                      width: 24,
                                      height: 24,
                                      child: CircularProgressIndicator(
                                        valueColor: AlwaysStoppedAnimation<Color>(
                                          Colors.white,
                                        ),
                                        strokeWidth: 2,
                                      ),
                                    )
                                  : const Text(
                                      'LOGIN',
                                      style: TextStyle(
                                        fontWeight: FontWeight.bold,
                                        fontSize: 16,
                                        color: Colors.white,
                                      ),
                                    ),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                  const SizedBox(height: 32),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
