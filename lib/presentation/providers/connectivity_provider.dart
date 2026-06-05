import 'package:connectivity_plus/connectivity_plus.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:gse_weather/infrastructure/datasources/cache_datasources_impl.dart';

final cacheDatasourceProvider = Provider<CacheDatasourceImpl>((ref) {
  return CacheDatasourceImpl();
});

final connectivityProvider = StreamProvider<bool>((ref) {
  return Connectivity().onConnectivityChanged.map((results) {
    return results.any((r) => r != ConnectivityResult.none);
  });
});