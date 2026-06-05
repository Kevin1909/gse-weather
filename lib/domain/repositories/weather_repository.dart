
import '../entities/weather_response.dart';

abstract class WeatherRepository {
  Future<WeatherResponse> getLast5Days(double lat, double lng, {String? cityName});
  Future<EventsResponse> getEvents(double lat, double lng, {String? cityName});
}