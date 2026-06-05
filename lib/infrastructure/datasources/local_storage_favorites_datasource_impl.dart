import 'package:gse_weather/domain/datasources/local_storage_favorites_datasource.dart';
import 'package:hive_flutter/hive_flutter.dart';
import '../../domain/entities/weather_event.dart';

class LocalStorageDatasourceImpl implements LocalStorageDatasource {
  static const String _boxName = 'favorites';

  Future<Box> get _box async => await Hive.openBox(_boxName);

  String _buildKey(WeatherEvent event) {
  final lat = event.latitude.toStringAsFixed(2);
  final lng = event.longitude.toStringAsFixed(2);
  return '${event.datetime}_${lat}_$lng';
}

  @override
  Future<List<WeatherEvent>> getFavorites() async {
    final box = await _box;
    return box.values.map((e) {
      final map = Map<String, dynamic>.from(e);
      return WeatherEvent(
        datetime: map['datetime'],
        conditions: map['conditions'],
        description: map['description'],
        severeRisk: map['severeRisk'],
        icon: map['icon'],
        latitude: map['latitude'],
        longitude: map['longitude'],
        location: map['location'] ?? '', 
      );
    }).toList();
  }

  @override
  Future<void> addFavorite(WeatherEvent event) async {
    final box = await _box;
    await box.put(_buildKey(event), {
      'datetime': event.datetime,
      'conditions': event.conditions,
      'description': event.description,
      'severeRisk': event.severeRisk,
      'icon': event.icon,
      'latitude': event.latitude,
      'longitude': event.longitude,
      'location': event.location,
    });
  }

  @override
  Future<void> removeFavorite(String key) async {
    final box = await _box;
    await box.delete(key);
  }

  @override
  Future<bool> isFavorite(String key) async {
    final box = await _box;
    return box.containsKey(key);
  }
}