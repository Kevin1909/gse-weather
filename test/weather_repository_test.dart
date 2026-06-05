import 'package:flutter_test/flutter_test.dart';
import 'package:gse_weather/domain/datasources/weather_datasource.dart';
import 'package:gse_weather/domain/entities/forecast_day.dart';
import 'package:gse_weather/domain/entities/weather_response.dart';
import 'package:gse_weather/infrastructure/repositories/weather_repository_impl.dart';

// Mock manual del datasource
class MockWeatherDatasource implements WeatherDatasource {
  @override
  Future<WeatherResponse> getLast5Days(double lat, double lng, {String? cityName}) async {
    return WeatherResponse(
      resolvedAddress: 'Ciudad de Prueba',
      days: [
        ForecastDay(
          datetime: '2026-05-28',
          tempMax: 30.0,
          tempMin: 20.0,
          temp: 25.0,
          feelsLike: 26.0,
          humidity: 60.0,
          precipProb: 50.0,
          windSpeed: 10.0,
          conditions: 'Despejado',
          description: 'Día de prueba',
          icon: 'clear-day',
        ),
      ],
    );
  }

  @override
  Future<EventsResponse> getEvents(double lat, double lng, {String? cityName}) async {
    return EventsResponse(resolvedAddress: 'Ciudad de Prueba', events: []);
  }
}

void main() {
  group('WeatherRepositoryImpl', () {
    late WeatherRepositoryImpl repository;

    setUp(() {
      repository = WeatherRepositoryImpl(datasource: MockWeatherDatasource());
    });

    test('getLast5Days debe retornar la respuesta del datasource', () async {
      // Act
      final result = await repository.getLast5Days(4.44, -75.16);

      // Assert
      expect(result.days.length, 1);
      expect(result.resolvedAddress, 'Ciudad de Prueba');
      expect(result.days.first.conditions, 'Despejado');
    });

    test('getEvents debe retornar lista vacía cuando no hay eventos', () async {
      // Act
      final result = await repository.getEvents(4.44, -75.16);

      // Assert
      expect(result.events, isEmpty);
    });
  });
}