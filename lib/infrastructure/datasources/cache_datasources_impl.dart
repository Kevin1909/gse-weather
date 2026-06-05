import 'package:hive_flutter/hive_flutter.dart';
import '../../domain/datasources/cache_datasource.dart';
import '../../domain/entities/forecast_day.dart';
import '../../domain/entities/weather_event.dart';
import '../models/forecast_day_model.dart';
import '../models/weather_event_model.dart';

class CacheDatasourceImpl implements CacheDatasource {
  static const String _forecastBox = 'forecast_cache';
  static const String _eventsBox = 'events_cache';

  @override
  Future<void> saveForecast(List<ForecastDay> days) async {
    final box = await Hive.openBox(_forecastBox);
    final data = days.map((d) => {
      'datetime': d.datetime,
      'tempmax': d.tempMax,
      'tempmin': d.tempMin,
      'temp': d.temp,
      'feelslike': d.feelsLike,
      'humidity': d.humidity,
      'precipprob': d.precipProb,
      'windspeed': d.windSpeed,
      'conditions': d.conditions,
      'description': d.description,
      'icon': d.icon,
      'uvindex': d.uvIndex,
      'cloudcover': d.cloudCover,
      'sunrise': d.sunrise,
      'sunset': d.sunset,
    }).toList();
    await box.put('last_forecast', data);
  }

  @override
  Future<List<ForecastDay>?> getLastForecast() async {
    final box = await Hive.openBox(_forecastBox);
    final data = box.get('last_forecast');
    if (data == null) return null;
    return (data as List).map((d) =>
      ForecastDayModel.fromJson(Map<String, dynamic>.from(d))
    ).toList();
  }

  @override
  Future<void> saveEvents(List<WeatherEvent> events) async {
    final box = await Hive.openBox(_eventsBox);
    final data = events.map((e) => {
      'datetime': e.datetime,
      'conditions': e.conditions,
      'description': e.description,
      'severerisk': e.severeRisk,
      'icon': e.icon,
      'latitude': e.latitude,
      'longitude': e.longitude,
    }).toList();
    await box.put('last_events', data);
  }

  @override
  Future<List<WeatherEvent>?> getLastEvents() async {
    final box = await Hive.openBox(_eventsBox);
    final data = box.get('last_events');
    if (data == null) return null;
    return (data as List).map((e) {
      final map = Map<String, dynamic>.from(e);
      return WeatherEventModel.fromJson(
        map,
        (map['latitude'] as num).toDouble(),
        (map['longitude'] as num).toDouble(),
      );
    }).toList();
  }
}