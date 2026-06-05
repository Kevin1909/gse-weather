import 'package:connectivity_plus/connectivity_plus.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:gse_weather/infrastructure/datasources/cache_datasources_impl.dart';
import '../../domain/entities/weather_response.dart';
import '../../domain/repositories/weather_repository.dart';
import '../../infrastructure/datasources/weather_datasource_impl.dart';
import '../../infrastructure/repositories/weather_repository_impl.dart';

final weatherRepositoryProvider = Provider<WeatherRepository>((ref) {
  return WeatherRepositoryImpl(datasource: WeatherDatasourceImpl());
});

final cacheDatasourceProvider = Provider<CacheDatasourceImpl>((ref) {
  return CacheDatasourceImpl();
});

typedef WeatherParams = ({double lat, double lng, String? cityName});

final forecastProvider = FutureProvider.family<WeatherResponse, WeatherParams>((ref, params) async {
  final cache = ref.read(cacheDatasourceProvider);
  final connectivity = await Connectivity().checkConnectivity();
  final hasInternet = connectivity.any((r) => r != ConnectivityResult.none);

  if (!hasInternet) {
    final cached = await cache.getLastForecast();
    if (cached != null) {
      return WeatherResponse(
      days: cached,
      resolvedAddress: 'Último dato cargado',
    );
    }
    throw Exception('Sin conexión y sin datos en caché');
  }

  final repository = ref.watch(weatherRepositoryProvider);
  final result = await repository.getLast5Days(
    params.lat,
    params.lng,
    cityName: params.cityName,
  );
  await cache.saveForecast(result.days);
  return result;
});

final eventsProvider = FutureProvider.family<EventsResponse, WeatherParams>((ref, params) async {
  final cache = ref.read(cacheDatasourceProvider);
  final connectivity = await Connectivity().checkConnectivity();
  final hasInternet = connectivity.any((r) => r != ConnectivityResult.none);

  if (!hasInternet) {
    final cached = await cache.getLastEvents();
    if (cached != null) {
      return EventsResponse(
      events: cached,
      resolvedAddress: 'Último dato cargado',
    );
    }
    throw Exception('Sin conexión y sin datos en caché');
  }

  final repository = ref.watch(weatherRepositoryProvider);
  final result = await repository.getEvents(
    params.lat,
    params.lng,
    cityName: params.cityName,
  );
  await cache.saveEvents(result.events);
  return result;
});