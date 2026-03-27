import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:trip_crafter/theme/app_theme.dart';
import 'package:trip_crafter/routes/app_router.dart';

void main() {
  runApp(const ProviderScope(child: TripCrafterApp()));
}

/// Main app widget with theme and routing configuration
class TripCrafterApp extends StatelessWidget {
  const TripCrafterApp({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'TripCrafter',
      debugShowCheckedModeBanner: false,
      theme: AppTheme.lightTheme,
      darkTheme: AppTheme.darkTheme,
      themeMode: ThemeMode.light,
      initialRoute: '/',
      onGenerateRoute: AppRouter.generateRoute,
    );
  }
}
