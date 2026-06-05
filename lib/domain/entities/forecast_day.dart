class ForecastDay {
  final String datetime;
  final double tempMax;
  final double tempMin;
  final double temp;
  final double feelsLike;
  final double humidity;
  final double precipProb;
  final double windSpeed;
  final String conditions;
  final String description;
  final String icon;
  final double? uvIndex;         
  final double? cloudCover;      
  final String? sunrise;         
  final String? sunset;  

  ForecastDay({
    required this.datetime,
    required this.tempMax,
    required this.tempMin,
    required this.temp,
    required this.feelsLike,
    required this.humidity,
    required this.precipProb,
    required this.windSpeed,
    required this.conditions,
    required this.description,
    required this.icon,
    this.uvIndex,
    this.cloudCover,
    this.sunrise,
    this.sunset,
  });
}