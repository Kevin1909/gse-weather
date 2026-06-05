import '../entities/weather_event.dart';

abstract class LocalStorageDatasource {
  Future<List<WeatherEvent>> getFavorites();
  Future<void> addFavorite(WeatherEvent event);
  Future<void> removeFavorite(String datetime);
  Future<bool> isFavorite(String datetime);
}