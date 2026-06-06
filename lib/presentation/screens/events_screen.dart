import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:gse_weather/presentation/providers/local_storage_provider.dart';
import 'package:gse_weather/presentation/providers/selected_location_provider.dart';
import 'package:gse_weather/presentation/widgets/location_search_dialog.dart';
import '../../config/theme/app_theme.dart';
import 'package:gse_weather/config/helpers/date_helper.dart';
import '../providers/weather_provider.dart';
import '../providers/connectivity_provider.dart';
import '../providers/location_provider.dart';

class EventsScreen extends ConsumerStatefulWidget {
  const EventsScreen({super.key});

  @override
  ConsumerState<EventsScreen> createState() => _EventsScreenState();
}

class _EventsScreenState extends ConsumerState<EventsScreen> {
  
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

    final eventsAsync = ref.watch(eventsProvider((
      lat: coords.$1,
      lng: coords.$2,
      cityName: cityName,
    )));

    
  

    return Scaffold(
      backgroundColor: primaryColor,
      appBar: AppBar(
        title: const Text('Eventos Climáticos',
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
          eventsAsync.maybeWhen(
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
            child: eventsAsync.when(
              loading: () => const Center(
                child: CircularProgressIndicator(color: accentColor),
              ),
              error: (error, _) => Center(
                child: Text('Error: $error',
                    style: const TextStyle(color: textPrimary)),
              ),
              data: (data) => ListView.builder(
                padding: const EdgeInsets.all(16),
                itemCount: data.events.length,
                itemBuilder: (context, index) {
                  final event = data.events[index];
                  return Card(
                    color: cardColor,
                    margin: const EdgeInsets.only(bottom: 12),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(16),
                    ),
                    child: Stack(
                      children: [
                        Padding(
                          padding: const EdgeInsets.all(16),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Row(
                                mainAxisAlignment:
                                    MainAxisAlignment.spaceBetween,
                                children: [
                                  Text(DateHelper.formatDate(event.datetime),
                                      style: const TextStyle(
                                          color: accentColor,
                                          fontWeight: FontWeight.bold)),
                                  if (event.severeRisk != null)
                                    Container(
                                      padding: const EdgeInsets.symmetric(
                                          horizontal: 8, vertical: 4),
                                      decoration: BoxDecoration(
                                        color: _getRiskColor(event.severeRisk!),
                                        borderRadius: BorderRadius.circular(8),
                                      ),
                                      child: Text(
                                        'Riesgo severo: ${event.severeRisk!.toInt()}%',
                                        style: const TextStyle(
                                            color: Colors.white, fontSize: 12),
                                      ),
                                    ),
                                ],
                              ),
                              const SizedBox(height: 8),
                              Row(
                                children: [
                                  
                                
                                  Icon(_getWeatherIcon(event.icon),
                                      color: accentColor, size: 20),
                                  const SizedBox(width: 8),
                                  Text(event.conditions,
                                      style: const TextStyle(
                                          color: textPrimary,
                                          fontWeight: FontWeight.w600)),
                                ],
                              ),
                              const SizedBox(height: 4),
                              Text(event.description,
                                  style: const TextStyle(color: textSecondary)),
                              const SizedBox(height: 32),
                            ],
                          ),
                        ),
                       Positioned(
                        bottom: 4,
                        right: 4,
                        child: Consumer(
                          builder: (context, ref, _) {
                            final favKey = '${event.datetime}_${event.latitude.toStringAsFixed(2)}_${event.longitude.toStringAsFixed(2)}';
                            final isFavAsync = ref.watch(isFavoriteProvider(favKey));
                            return isFavAsync.when(
                              loading: () => const SizedBox(width: 24, height: 24),
                              error: (_, __) => const SizedBox(),
                              data: (isFav) {
                              return IconButton(
                                icon: Icon(
                                  isFav ? Icons.star : Icons.star_outline,
                                  color: isFav ? Colors.amber : textSecondary,
                                ),
                                onPressed: () async {
                                  final repo = ref.read(localStorageRepositoryProvider);
                                  if (isFav) {
                                    await repo.removeFavorite(favKey);
                                  } else {
                                    await repo.addFavorite(event);
                                  }
                                  ref.invalidate(isFavoriteProvider(favKey));
                                  ref.invalidate(favoritesProvider);
                                },
                              );}
                            );
                          },
                        ),
                      ),
                      ],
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

  Color _getRiskColor(double risk) {
    if (risk >= 70) return Colors.red;
    if (risk >= 40) return Colors.orange;
    return Colors.green;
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