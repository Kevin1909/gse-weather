import 'package:flutter_test/flutter_test.dart';
import 'package:gse_weather/infrastructure/models/forecast_day_model.dart';

void main() {
  group('ForecastDayModel', () {
    test('debe parsear correctamente un JSON completo', () {
      // Arrange - datos de ejemplo como los devuelve la API
      final json = {
        'datetime': '2026-05-28',
        'tempmax': 30.9,
        'tempmin': 21.9,
        'temp': 25.8,
        'feelslike': 26.3,
        'humidity': 65.9,
        'precipprob': 100.0,
        'windspeed': 14.8,
        'conditions': 'Lluvia, Parcialmente nublado',
        'description': 'Parcialmente nublado con lluvia.',
        'icon': 'rain',
        'uvindex': 10.0,
        'cloudcover': 65.2,
        'sunrise': '05:47:26',
        'sunset': '18:08:41',
      };

      // Act
      final model = ForecastDayModel.fromJson(json);

      // Assert
      expect(model.datetime, '2026-05-28');
      expect(model.tempMax, 30.9);
      expect(model.tempMin, 21.9);
      expect(model.conditions, 'Lluvia, Parcialmente nublado');
      expect(model.icon, 'rain');
      expect(model.uvIndex, 10.0);
    });

    test('debe manejar campos opcionales nulos sin fallar', () {
      // Arrange - JSON sin los campos opcionales
      final json = {
        'datetime': '2026-05-28',
        'tempmax': 30.9,
        'tempmin': 21.9,
        'temp': 25.8,
        'feelslike': 26.3,
        'humidity': 65.9,
        'precipprob': 100.0,
        'windspeed': 14.8,
        'conditions': 'Despejado',
        'description': 'Día despejado.',
        'icon': 'clear-day',
        // sin uvindex, cloudcover, sunrise, sunset
      };

      // Act
      final model = ForecastDayModel.fromJson(json);

      // Assert
      expect(model.uvIndex, null);
      expect(model.cloudCover, null);
      expect(model.sunrise, null);
    });
  });
}