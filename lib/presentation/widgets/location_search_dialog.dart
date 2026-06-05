import 'package:flutter/material.dart';
import '../../config/theme/app_theme.dart';

class LocationSearchDialog extends StatelessWidget {
  final TextEditingController controller;
  final Function(String) onSearch;

  const LocationSearchDialog({
    super.key,
    required this.controller,
    required this.onSearch,
  });

  @override
  Widget build(BuildContext context) {
    return AlertDialog(
      backgroundColor: cardColor,
      title: const Text('Buscar ciudad',
          style: TextStyle(color: textPrimary)),
      content: TextField(
        controller: controller,
        style: const TextStyle(color: textPrimary),
        decoration: const InputDecoration(
          hintText: 'Ej: Bogota,Colombia',
          hintStyle: TextStyle(color: textSecondary),
          enabledBorder: UnderlineInputBorder(
            borderSide: BorderSide(color: accentColor),
          ),
        ),
      ),
      actions: [
        TextButton(
          onPressed: () => Navigator.pop(context),
          child: const Text('Cancelar',
              style: TextStyle(color: textSecondary)),
        ),
        TextButton(
          onPressed: () {
            if (controller.text.isNotEmpty) {
              onSearch(controller.text.trim());
            }
            Navigator.pop(context);
          },
          child: const Text('Buscar',
              style: TextStyle(color: accentColor)),
        ),
      ],
    );
  }
}