# GSE Weather

Aplicación móvil de consulta meteorológica desarrollada en Flutter como prueba técnica para **Gestión de Seguridad Electrónica S.A. (GSE S.A.)**.

La aplicación permite consultar eventos climáticos y el pronóstico de los últimos 5 días basándose en la ubicación del usuario, con soporte para búsqueda manual por ciudad, gestión de favoritos y funcionamiento sin conexión.

**Autor:** Kevin Lievano
**Contacto:** lvrd07@gmail.com

---

## Características

- **Eventos climáticos:** información del clima con nivel de riesgo basado en la ubicación del usuario.
- **Pronóstico 5 días:** clima detallado de los últimos 5 días con temperatura, humedad, viento, probabilidad de lluvia e índice UV.
- **Ubicación automática:** detección de la ubicación del dispositivo vía GPS.
- **Búsqueda manual:** consulta del clima de cualquier ciudad ingresando su nombre.
- **Favoritos:** guardado y eliminación de eventos climáticos persistidos localmente.
- **Modo sin conexión:** muestra la última información cargada cuando no hay internet, con notificación visual.
- **Flavors:** dos entornos (dev y prod) con configuración independiente.
- **Datos en español y sistema métrico.**

---

## Arquitectura

El proyecto sigue una arquitectura limpia por capas, separando responsabilidades para facilitar el mantenimiento y las pruebas:

```
lib/
├── config/             # Configuración global
│   ├── constant/       # Variables de entorno
│   ├── helpers/        # Utilidades (formato de fechas)
│   ├── router/         # Navegación
│   └── theme/          # Tema visual
├── domain/             # Capa de dominio (lógica pura)
│   ├── datasources/    # Contratos de fuentes de datos
│   ├── entities/       # Entidades de negocio
│   └── repositories/   # Contratos de repositorios
├── infrastructure/     # Implementaciones concretas
│   ├── datasources/    # Llamadas a API y almacenamiento local
│   ├── models/         # Modelos de datos (mapeo JSON)
│   └── repositories/   # Implementación de repositorios
└── presentation/       # Capa de presentación
    ├── providers/      # Gestión de estado (Riverpod)
    ├── screens/        # Pantallas
    └── widgets/        # Componentes reutilizables
```

Esta separación implementa el principio de **inversión de dependencias**: la capa de presentación depende de contratos abstractos del dominio, no de implementaciones concretas. Esto permite intercambiar fuentes de datos sin afectar la interfaz y facilita la creación de pruebas unitarias.

---

## Tecnologías y paquetes

| Paquete | Uso |
|---|---|
| `flutter_riverpod` | Gestión de estado |
| `dio` | Cliente HTTP para consumir la API |
| `hive` / `hive_flutter` | Base de datos local (favoritos y caché offline) |
| `go_router` | Navegación |
| `geolocator` | Obtención de ubicación GPS |
| `connectivity_plus` | Detección de conectividad |
| `flutter_dotenv` | Gestión de variables de entorno |
| `intl` | Formato de fechas en español |

---

## API

Los datos se obtienen de la **VisualCrossing Timeline Weather API**.

- Endpoint de eventos: `/timeline/{ubicación}?include=days,events`
- Endpoint de pronóstico: `/timeline/{ubicación}/last5days`

---

## Configuración del proyecto

### Requisitos previos

- Flutter SDK 3.44 o superior
- Android SDK 36
- Java 17

### Pasos

1. Clonar el repositorio:
   ```bash
   git clone https://github.com/usuario/gse-weather-test.git
   cd gse-weather-test
   ```

2. Crear un archivo `.env` en la raíz del proyecto con la API key de VisualCrossing:
   ```
   WEATHER_KEY=tu_api_key_aqui
   ```

3. Instalar dependencias:
   ```bash
   flutter pub get
   ```

---

## Ejecución

La aplicación cuenta con dos flavors. Para ejecutarlos:

**Entorno de desarrollo:**
```bash
flutter run --flavor dev -t lib/main_dev.dart
```

**Entorno de producción:**
```bash
flutter run --flavor prod -t lib/main_prod.dart
```

---

## Estructura de favoritos

Los favoritos se almacenan localmente usando Hive. Cada favorito utiliza una clave única compuesta por fecha y coordenadas (`fecha_latitud_longitud`) para evitar conflictos entre eventos de distintas ciudades en la misma fecha.

---

## Notas

- El archivo `.env` no se incluye en el repositorio por seguridad. Debe crearse manualmente con una API key válida.
- La aplicación está optimizada para Android. Es compatible con iOS a nivel de código, aunque su compilación requiere un entorno macOS.