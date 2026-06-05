import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:gse_weather/presentation/providers/local_storage_provider.dart';
import '../../config/theme/app_theme.dart';
import 'package:gse_weather/config/helpers/date_helper.dart';


class FavoritesScreen extends ConsumerWidget {
  const FavoritesScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final favoritesAsync = ref.watch(favoritesProvider);

    return Scaffold(
      backgroundColor: primaryColor,
      appBar: AppBar(
        title: const Text('Favoritos',
            style: TextStyle(color: textPrimary, fontWeight: FontWeight.bold)),
        backgroundColor: primaryColor,
      ),
      body: favoritesAsync.when(
        loading: () => const Center(
          child: CircularProgressIndicator(color: accentColor),
        ),
        error: (error, _) => Center(
          child: Text('Error: $error',
              style: const TextStyle(color: textPrimary)),
        ),
        data: (favorites) => favorites.isEmpty
            ? const Center(
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Icon(Icons.star_outline, color: textSecondary, size: 64),
                    SizedBox(height: 16),
                    Text('No tienes favoritos aún',
                        style: TextStyle(color: textSecondary, fontSize: 16)),
                    SizedBox(height: 8),
                    Text('Agrega eventos desde la pantalla de Eventos',
                        style: TextStyle(color: textSecondary, fontSize: 12)),
                  ],
                ),
              )
            : ListView.builder(
                padding: const EdgeInsets.all(16),
                itemCount: favorites.length,
                itemBuilder: (context, index) {
                  final event = favorites[index];
                  return Card(
                    color: cardColor,
                    margin: const EdgeInsets.only(bottom: 12),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(16),
                    ),
                    child: Padding(
                      padding: const EdgeInsets.all(16),
                      child: Row(
                        children: [
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                if (event.location.isNotEmpty)
                                Row(
                                  children: [
                                    const Icon(Icons.location_on, color: accentColor, size: 14),
                                    const SizedBox(width: 4),
                                    Expanded(
                                      child: Text(
                                        RegExp(r'^-?\d').hasMatch(event.location)
                                          ? 'Mi ubicación'
                                          : event.location,
                                        style: const TextStyle(
                                          color: accentColor,
                                          fontSize: 12,
                                          fontWeight: FontWeight.w600,
                                        ),
                                      ),
                                    ),
                                  ],
                                ),
                              const SizedBox(height: 4),
                                Text(DateHelper.formatDate(event.datetime),
                                    style: const TextStyle(
                                        color: accentColor,
                                        fontWeight: FontWeight.bold)),
                                const SizedBox(height: 4),
                                Text(event.conditions,
                                    style: const TextStyle(color: textPrimary)),
                                const SizedBox(height: 4),
                                Text(event.description,
                                    style: const TextStyle(
                                        color: textSecondary, fontSize: 12)),
                                
                              ],
                            ),
                          ),
                          IconButton(
                            icon: const Icon(Icons.delete_outline,
                                color: Colors.redAccent),
                            onPressed: () async {
                              final repo = ref.read(localStorageRepositoryProvider);
                              final favKey = '${event.datetime}_${event.latitude.toStringAsFixed(2)}_${event.longitude.toStringAsFixed(2)}';
                              await repo.removeFavorite(favKey);
                              ref.invalidate(favoritesProvider);
                              ref.invalidate(isFavoriteProvider(favKey));
                            },
                          ),
                        ],
                      ),
                    ),
                  );
                },
              ),
      ),
    );
  }
}