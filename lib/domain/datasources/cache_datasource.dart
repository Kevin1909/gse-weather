import '../entities/forecast_day.dart';
import '../entities/weather_event.dart';

abstract class CacheDatasource {
  Future<void> saveForecast(List<ForecastDay> days);
  Future<List<ForecastDay>?> getLastForecast();
  Future<void> saveEvents(List<WeatherEvent> events);
  Future<List<WeatherEvent>?> getLastEvents();
}