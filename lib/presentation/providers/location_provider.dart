import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:geolocator/geolocator.dart';

final locationProvider = FutureProvider<(double, double)>((ref) async {
  bool serviceEnabled = await Geolocator.isLocationServiceEnabled();
  if (!serviceEnabled) {
    return (4.44, -75.16); 
  }

  LocationPermission permission = await Geolocator.checkPermission();
  if (permission == LocationPermission.denied) {
    permission = await Geolocator.requestPermission();
    if (permission == LocationPermission.denied) {
      return (4.44, -75.16);
    }
  }

  if (permission == LocationPermission.deniedForever) {
    return (4.44, -75.16);
  }

  final position = await Geolocator.getCurrentPosition(
    desiredAccuracy: LocationAccuracy.low,
  );
  print('Ubicación: ${position.latitude}, ${position.longitude}');
  return (position.latitude, position.longitude);
});