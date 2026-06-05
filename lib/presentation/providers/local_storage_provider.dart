import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:gse_weather/infrastructure/datasources/local_storage_favorites_datasource_impl.dart';
import 'package:gse_weather/infrastructure/repositories/local_storage_favorites_repository_impl.dart';
import '../../domain/entities/weather_event.dart';
import '../../domain/repositories/local_storage_favorites_repository.dart';

final localStorageRepositoryProvider = Provider<LocalStorageRepository>((ref) {
  return LocalStorageRepositoryImpl(datasource: LocalStorageDatasourceImpl());
});

final favoritesProvider = FutureProvider<List<WeatherEvent>>((ref) async {
  final repository = ref.watch(localStorageRepositoryProvider);
  return repository.getFavorites();
});

final isFavoriteProvider = FutureProvider.family<bool, String>((ref, datetime) async {
  final repository = ref.watch(localStorageRepositoryProvider);
  return repository.isFavorite(datetime);
});