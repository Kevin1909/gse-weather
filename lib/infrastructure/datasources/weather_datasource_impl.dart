import 'package:dio/dio.dart';
import '../../config/constant/environment.dart';
import '../../domain/datasources/weather_datasource.dart';
import '../../domain/entities/weather_response.dart';
import '../models/forecast_day_model.dart';
import '../models/weather_event_model.dart';

class WeatherDatasourceImpl implements WeatherDatasource {
  final Dio _dio = Dio(BaseOptions(
    baseUrl: 'https://weather.visualcrossing.com/VisualCrossingWebServices/rest/services/timeline',
  ));

  String _buildLocation(double lat, double lng) => '$lat,$lng';

  @override
  Future<WeatherResponse> getLast5Days(double lat, double lng, {String? cityName}) async {
    final location = cityName ?? _buildLocation(lat, lng);
    final response = await _dio.get(
      '/$location/last5days',
      queryParameters: {
        'unitGroup': 'metric',
        'include': 'days',
        'lang': 'es',
        'key': Environment.weatherKey,
        'contentType': 'json',
      },
    );
    final List days = response.data['days'];
    final resolvedAddress = response.data['resolvedAddress'] ?? location;
    return WeatherResponse(
      days: days.map((day) => ForecastDayModel.fromJson(day)).toList(),
      resolvedAddress: resolvedAddress,
    );
  }

  
  @override
  Future<EventsResponse> getEvents(double lat, double lng, {String? cityName}) async {
    final location = cityName ?? _buildLocation(lat, lng);
    final response = await _dio.get(
      '/$location',
      queryParameters: {
        'unitGroup': 'metric',
        'include': 'days,events',
        'lang': 'es',
        'key': Environment.weatherKey,
        'contentType': 'json',
      },
    );
    final List days = response.data['days'];
    final realLat = (response.data['latitude'] as num).toDouble();
    final realLng = (response.data['longitude'] as num).toDouble();
    final resolvedAddress = response.data['resolvedAddress'] ?? location;
    return EventsResponse(
      events: days.map((day) => WeatherEventModel.fromJson(
        day, realLat, realLng, location: resolvedAddress)).toList(),
      resolvedAddress: resolvedAddress,
    );
  }
}