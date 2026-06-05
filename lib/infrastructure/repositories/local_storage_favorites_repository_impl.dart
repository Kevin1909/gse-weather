import 'package:gse_weather/domain/datasources/local_storage_favorites_datasource.dart';
import 'package:gse_weather/domain/repositories/local_storage_favorites_repository.dart';
import '../../domain/entities/weather_event.dart';


class LocalStorageRepositoryImpl implements LocalStorageRepository {
  final LocalStorageDatasource datasource;

  LocalStorageRepositoryImpl({required this.datasource});

  @override
  Future<List<WeatherEvent>> getFavorites() {
    return datasource.getFavorites();
  }

  @override
  Future<void> addFavorite(WeatherEvent event) {
    return datasource.addFavorite(event);
  }

  @override
  Future<void> removeFavorite(String datetime) {
    return datasource.removeFavorite(datetime);
  }

  @override
  Future<bool> isFavorite(String datetime) {
    return datasource.isFavorite(datetime);
  }
}