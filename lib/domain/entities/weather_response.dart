import 'forecast_day.dart';
import 'weather_event.dart';

class WeatherResponse {
  final List<ForecastDay> days;
  final String resolvedAddress;

  WeatherResponse({
    required this.days,
    required this.resolvedAddress,
  });
}

class EventsResponse {
  final List<WeatherEvent> events;
  final String resolvedAddress;

  EventsResponse({
    required this.events,
    required this.resolvedAddress,
  });
}