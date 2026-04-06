
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:shared_preferences/shared_preferences.dart';

class SettingState{
  final double defaultTip;

  SettingState({this.defaultTip = 0});
  SettingState copyWith({double? defaultTip}) {
    return SettingState(
      defaultTip: defaultTip ?? this.defaultTip
    );
  }
}

class SettingNotifier extends StateNotifier<SettingState> {
  final SharedPreferences _pref;
  SettingNotifier(this._pref): super(SettingState()) {
    _loadData();
  }
  void _loadData() {
    state = state.copyWith(
      defaultTip: _pref.getDouble('defaultTip')
    );
  }
  Future<void> setDefaultTip(double value) async{
    state = state.copyWith(defaultTip: value);
    await _pref.setDouble('defaultTip', value);
  }
}

final sharedPreferencesProvider =Provider<SharedPreferences>((ref) {
  throw UnimplementedError();
});

final settingProvider = StateNotifierProvider<SettingNotifier,SettingState>((ref) {
  final pref = ref.watch(sharedPreferencesProvider);
  return SettingNotifier(pref);
});