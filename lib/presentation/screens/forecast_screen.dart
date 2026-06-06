import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:gse_weather/presentation/providers/selected_location_provider.dart';
import 'package:gse_weather/presentation/widgets/location_search_dialog.dart';
import '../../config/theme/app_theme.dart';
import 'package:gse_weather/config/helpers/date_helper.dart';
import '../providers/weather_provider.dart';
import '../providers/connectivity_provider.dart';
import '../providers/location_provider.dart';

class ForecastScreen extends ConsumerStatefulWidget {
  const ForecastScreen({super.key});

  @override
  ConsumerState<ForecastScreen> createState() => _ForecastScreenState();
}

class _ForecastScreenState extends ConsumerState<ForecastScreen> {
  
  final _controller = TextEditingController();

  @override
  Widget build(BuildContext context) {
    final locationAsync = ref.watch(locationProvider);
    final coords = locationAsync.maybeWhen(
      data: (loc) => loc,
      orElse: () => (4.44, -75.16),
    );

    final selectedLocation = ref.watch(selectedLocationProvider);
    final cityName = selectedLocation.cityName;

    final forecastAsync = ref.watch(forecastProvider((
      lat: coords.$1,
      lng: coords.$2,
      cityName: cityName,
    )));

    
    
    return Scaffold(
      backgroundColor: primaryColor,
      appBar: AppBar(
        title: const Text('Últimos 5 días',
            style: TextStyle(color: textPrimary, fontWeight: FontWeight.bold)),
        backgroundColor: primaryColor,
        actions: [
          IconButton(
            icon: const Icon(Icons.my_location, color: accentColor),
            onPressed: () {
              ref.read(selectedLocationProvider.notifier).clear();
            },
          ),
          IconButton(
            icon: const Icon(Icons.search, color: accentColor),
            onPressed: () => _showLocationDialog(),
          ),
        ],
      ),
      body: Column(
        children: [
          Consumer(
            builder: (context, ref, _) {
              final connectivity = ref.watch(connectivityProvider);
              return connectivity.when(
                data: (hasInternet) => hasInternet
                    ? const SizedBox()
                    : Container(
                        width: double.infinity,
                        padding: const EdgeInsets.symmetric(
                            vertical: 6, horizontal: 16),
                        color: Colors.orange,
                        child: const Row(
                          children: [
                            Icon(Icons.wifi_off, color: Colors.white, size: 16),
                            SizedBox(width: 8),
                            Text(
                              'Sin conexión — mostrando último dato cargado',
                              style: TextStyle(color: Colors.white, fontSize: 12),
                            ),
                          ],
                        ),
                      ),
                loading: () => const SizedBox(),
                error: (_, __) => const SizedBox(),
              );
            },
          ),
          forecastAsync.maybeWhen(
            data: (data) => Container(
              width: double.infinity,
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 6),
              color: secondaryColor,
              child: Row(
                children: [
                  const Icon(Icons.location_on, color: accentColor, size: 16),
                  const SizedBox(width: 6),
                  Text(
                  _getLocationLabel(data.resolvedAddress, cityName),                    
                  style: const TextStyle(color: textPrimary, fontSize: 13),
                  ),
                ],
              ),
            ),
            orElse: () => const SizedBox(),
          ),
          Expanded(
            child: forecastAsync.when(
              loading: () => const Center(
                child: CircularProgressIndicator(color: accentColor),
              ),
              error: (error, _) => Center(
                child: Text('Error: $error',
                    style: const TextStyle(color: textPrimary)),
              ),
              data: (data) => ListView.builder(
                padding: const EdgeInsets.all(16),
                itemCount: data.days.length,
                itemBuilder: (context, index) {
                  final day = data.days[index];
                  return Card(
                    color: cardColor,
                    margin: const EdgeInsets.only(bottom: 12),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(16),
                    ),
                    child: Padding(
                      padding: const EdgeInsets.all(16),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              Text(DateHelper.formatDate(day.datetime),
                                  style: const TextStyle(
                                      color: accentColor,
                                      fontWeight: FontWeight.bold,
                                      fontSize: 16)),
                              Row(
                                children: [
                                  const Icon(Icons.thermostat,
                                      color: Colors.orange, size: 18),
                                  Text(
                                    '${day.tempMax.toInt()}° / ${day.tempMin.toInt()}°',
                                    style: const TextStyle(color: textPrimary),
                                  ),
                                ],
                              ),
                            ],
                          ),
                          const SizedBox(height: 12),
                          Row(
                            children: [
                              Icon(_getWeatherIcon(day.icon),
                                  color: accentColor, size: 20),
                              const SizedBox(width: 8),
                              Expanded(
                                child: Text(day.conditions,
                                    style: const TextStyle(
                                        color: textPrimary,
                                        fontWeight: FontWeight.w600)),
                              ),
                            ],
                          ),
                          const SizedBox(height: 8),
                          Text(day.description,
                              style: const TextStyle(color: textSecondary)),
                          const SizedBox(height: 12),
                          Row(
                            mainAxisAlignment: MainAxisAlignment.spaceAround,
                            children: [
                              _buildStat(Icons.water_drop,
                                  '${day.humidity.toInt()}%', 'Humedad'),
                              _buildStat(Icons.air,
                                  '${day.windSpeed.toInt()} km/h', 'Viento'),
                              _buildStat(Icons.umbrella,
                                  '${day.precipProb.toInt()}%', 'Lluvia'),
                              if (day.uvIndex != null)
                                _buildStat(Icons.wb_sunny,
                                    '${day.uvIndex!.toInt()}', 'UV'),
                            ],
                          ),
                        ],
                      ),
                    ),
                  );
                },
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildStat(IconData icon, String value, String label) {
    return Column(
      children: [
        Icon(icon, color: accentColor, size: 18),
        const SizedBox(height: 4),
        Text(value,
            style: const TextStyle(
                color: textPrimary,
                fontWeight: FontWeight.bold,
                fontSize: 12)),
        Text(label,
            style: const TextStyle(color: textSecondary, fontSize: 10)),
      ],
    );
  }

  String _getLocationLabel(String resolvedAddress, String? cityName) {
    if (cityName != null) return resolvedAddress;
    if (RegExp(r'^-?\d').hasMatch(resolvedAddress)) return 'Mi ubicación';
    return resolvedAddress;
  }


  IconData _getWeatherIcon(String icon) {
    switch (icon) {
      case 'rain': return Icons.umbrella;
      case 'snow': return Icons.ac_unit;
      case 'fog': return Icons.cloud;
      case 'wind': return Icons.air;
      case 'cloudy': return Icons.cloud;
      case 'partly-cloudy-day': return Icons.wb_cloudy;
      case 'clear-day': return Icons.wb_sunny;
      default: return Icons.wb_cloudy;
    }
  }

  void _showLocationDialog() {
    showDialog(
      context: context,
      builder: (context) => LocationSearchDialog(
        controller: _controller,
        onSearch: (city) {
          ref.read(selectedLocationProvider.notifier).setCity(city);
        },
      ),
    );
  }
}