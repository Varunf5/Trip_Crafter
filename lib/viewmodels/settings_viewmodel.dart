import 'package:flutter_riverpod/flutter_riverpod.dart';

/// State for managing app settings
class SettingsViewModel extends StateNotifier<({String currency, bool darkMode})> {
  SettingsViewModel()
      : super((
          currency: 'INR',
          darkMode: false,
        ));

  /// Update currency preference
  void setCurrency(String currency) {
    state = (currency: currency, darkMode: state.darkMode);
  }

  /// Toggle dark mode
  void toggleDarkMode() {
    state = (currency: state.currency, darkMode: !state.darkMode);
  }

  /// Reset settings to defaults
  void resetSettings() {
    state = (currency: 'INR', darkMode: false);
  }
}

/// Riverpod provider for SettingsViewModel
final settingsViewModelProvider = StateNotifierProvider<SettingsViewModel, ({String currency, bool darkMode})>(
  (ref) => SettingsViewModel(),
);
