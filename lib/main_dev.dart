import 'package:flutter/material.dart';
import 'package:flutter_dotenv/flutter_dotenv.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:hive_flutter/hive_flutter.dart';
import 'package:intl/date_symbol_data_local.dart';
import 'config/router/app_router.dart';
import 'config/theme/app_theme.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await dotenv.load(fileName: '.env');
  await Hive.initFlutter();
  await initializeDateFormatting('es', null);
  runApp(
    const ProviderScope(
      child: MainApp(flavor: 'dev'),
    ),
  );
}

class MainApp extends StatelessWidget {
  final String flavor;
  const MainApp({super.key, required this.flavor});

  @override
  Widget build(BuildContext context) {
    return MaterialApp.router(
      title: 'GSE Weather Dev',
      debugShowCheckedModeBanner: true,
      theme: AppTheme().getTheme(),
      routerConfig: appRouter,
    );
  }
}