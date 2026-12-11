import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';

import 'core_providers.dart';

const String _themeModeKey = 'themeMode';
const String _dailyGoalKey = 'dailyGoal';
const String _remoteManifestUrlKey = 'remoteManifestUrl';

class AppSettings {
  const AppSettings({
    this.themeMode = ThemeMode.dark,
    this.dailyGoal = 20,
    this.remoteManifestUrl = '',
  });

  final ThemeMode themeMode;
  final int dailyGoal;
  final String remoteManifestUrl;

  AppSettings copyWith({
    ThemeMode? themeMode,
    int? dailyGoal,
    String? remoteManifestUrl,
  }) {
    return AppSettings(
      themeMode: themeMode ?? this.themeMode,
      dailyGoal: dailyGoal ?? this.dailyGoal,
      remoteManifestUrl: remoteManifestUrl ?? this.remoteManifestUrl,
    );
  }
}

class SettingsNotifier extends Notifier<AppSettings> {
  @override
  AppSettings build() {
    final prefs = ref.watch(sharedPreferencesProvider);
    return AppSettings(
      themeMode: ThemeMode.values.firstWhere(
        (mode) => mode.name == prefs.getString(_themeModeKey),
        orElse: () => ThemeMode.dark,
      ),
      dailyGoal: prefs.getInt(_dailyGoalKey) ?? 20,
      remoteManifestUrl: prefs.getString(_remoteManifestUrlKey) ?? '',
    );
  }

  Future<void> setThemeMode(ThemeMode mode) async {
    state = state.copyWith(themeMode: mode);
    await ref.read(sharedPreferencesProvider).setString(_themeModeKey, mode.name);
  }

  Future<void> setDailyGoal(int goal) async {
    final value = goal.clamp(5, 200);
    state = state.copyWith(dailyGoal: value);
    await ref.read(sharedPreferencesProvider).setInt(_dailyGoalKey, value);
  }

  Future<void> setRemoteManifestUrl(String url) async {
    state = state.copyWith(remoteManifestUrl: url.trim());
    await ref
        .read(sharedPreferencesProvider)
        .setString(_remoteManifestUrlKey, url.trim());
  }
}

final settingsProvider = NotifierProvider<SettingsNotifier, AppSettings>(
  SettingsNotifier.new,
);
