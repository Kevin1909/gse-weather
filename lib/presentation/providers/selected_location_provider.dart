import 'package:flutter_riverpod/flutter_riverpod.dart';

class SelectedLocation {
  final String? cityName;
  final double? lat;
  final double? lng;

  SelectedLocation({this.cityName, this.lat, this.lng});
}

class SelectedLocationNotifier extends StateNotifier<SelectedLocation> {
  SelectedLocationNotifier() : super(SelectedLocation());

  void setCity(String cityName) {
    state = SelectedLocation(cityName: cityName);
  }

  void clear() {
    state = SelectedLocation();
  }
}

final selectedLocationProvider =
    StateNotifierProvider<SelectedLocationNotifier, SelectedLocation>((ref) {
  return SelectedLocationNotifier();
});