import '../../domain/entities/weather_event.dart';

class WeatherEventModel extends WeatherEvent {
  WeatherEventModel({
    required super.datetime,
    required super.conditions,
    required super.description,
    super.severeRisk,
    required super.icon,
    required super.latitude,
    required super.longitude,
    super.location,
  });

  factory WeatherEventModel.fromJson(
      Map<String, dynamic> json, double lat, double lng, {String location = ''}) {
    return WeatherEventModel(
      datetime: json['datetime'] ?? '',
      conditions: json['conditions'] ?? '',
      description: json['description'] ?? '',
      severeRisk: (json['severerisk'] as num?)?.toDouble(),
      icon: json['icon'] ?? '',
      latitude: lat,
      longitude: lng,
      location: location,
    );
  }
}