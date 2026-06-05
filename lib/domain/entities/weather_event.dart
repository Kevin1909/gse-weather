class WeatherEvent {
  final String datetime;
  final String conditions;
  final String description;
  final double? severeRisk;
  final String icon;
  final double latitude;
  final double longitude;
  final String location;

  WeatherEvent({
    required this.datetime,
    required this.conditions,
    required this.description,
    this.severeRisk,
    required this.icon,
    required this.latitude,
    required this.longitude,
    this.location = '', 
  });
}