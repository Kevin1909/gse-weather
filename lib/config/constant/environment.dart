import 'package:flutter_dotenv/flutter_dotenv.dart';


class Environment {

  static String weatherKey = dotenv.env['WEATHER_KEY'] ?? 'No hay api key';


}