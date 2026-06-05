import '../../domain/datasources/weather_datasource.dart';
import '../../domain/entities/weather_response.dart';
import '../../domain/repositories/weather_repository.dart';

class WeatherRepositoryImpl implements WeatherRepository {
  final WeatherDatasource datasource;

  WeatherRepositoryImpl({required this.datasource});

  @override
  Future<WeatherResponse> getLast5Days(double lat, double lng, {String? cityName}) {
    return datasource.getLast5Days(lat, lng, cityName: cityName);
  }

  @override
  Future<EventsResponse> getEvents(double lat, double lng, {String? cityName}) {
    return datasource.getEvents(lat, lng, cityName: cityName);
  }
}