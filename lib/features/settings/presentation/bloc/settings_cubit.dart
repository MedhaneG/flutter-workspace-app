import 'package:flutter_bloc/flutter_bloc.dart';

enum AppThemeMode { light, dark, system }

class SettingsState {
  final AppThemeMode themeMode;
  final bool notificationsEnabled;
  final bool cloudSyncEnabled;
  const SettingsState({this.themeMode = AppThemeMode.system, this.notificationsEnabled = true, this.cloudSyncEnabled = false});
  SettingsState copyWith({AppThemeMode? themeMode, bool? notificationsEnabled, bool? cloudSyncEnabled}) =>
    SettingsState(themeMode: themeMode ?? this.themeMode, notificationsEnabled: notificationsEnabled ?? this.notificationsEnabled, cloudSyncEnabled: cloudSyncEnabled ?? this.cloudSyncEnabled);
}

class SettingsCubit extends Cubit<SettingsState> {
  SettingsCubit() : super(const SettingsState());
  void setTheme(AppThemeMode mode) => emit(state.copyWith(themeMode: mode));
  void toggleNotifications() => emit(state.copyWith(notificationsEnabled: !state.notificationsEnabled));
  void toggleCloudSync() => emit(state.copyWith(cloudSyncEnabled: !state.cloudSyncEnabled));
}
