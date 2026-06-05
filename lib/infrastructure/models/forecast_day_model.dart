import '../../domain/entities/forecast_day.dart';

class ForecastDayModel extends ForecastDay {
  ForecastDayModel({
    required super.datetime,
    required super.tempMax,
    required super.tempMin,
    required super.temp,
    required super.feelsLike,
    required super.humidity,
    required super.precipProb,
    required super.windSpeed,
    required super.conditions,
    required super.description,
    required super.icon,
    super.uvIndex,
    super.cloudCover,
    super.sunrise,
    super.sunset,
  });

  factory ForecastDayModel.fromJson(Map<String, dynamic> json) {
    return ForecastDayModel(
      datetime: json['datetime'] ?? '',
      tempMax: (json['tempmax'] ?? 0).toDouble(),
      tempMin: (json['tempmin'] ?? 0).toDouble(),
      temp: (json['temp'] ?? 0).toDouble(),
      feelsLike: (json['feelslike'] ?? 0).toDouble(),
      humidity: (json['humidity'] ?? 0).toDouble(),
      precipProb: (json['precipprob'] ?? 0).toDouble(),
      windSpeed: (json['windspeed'] ?? 0).toDouble(),
      conditions: json['conditions'] ?? '',
      description: json['description'] ?? '',
      icon: json['icon'] ?? '',
      uvIndex: (json['uvindex'] as num?)?.toDouble(),
      cloudCover: (json['cloudcover'] as num?)?.toDouble(),
      sunrise: json['sunrise'],
      sunset: json['sunset'],
    );
  }
}