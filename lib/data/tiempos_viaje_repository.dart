/// Tiempos de viaje entre ciudades bolivianas
class TiemposViajeRepository {
  /// Tiempos de viaje en horas entre ciudades
  static const Map<String, Map<String, String>> tiemposViaje = {
    'La Paz': {
      'Cochabamba': '7-8h',
      'Santa Cruz': '16-18h',
      'Sucre': '10-12h',
      'Potosí': '9-11h',
      'Tarija': '16-20h',
      'Oruro': '3-4h',
      'Trinidad': '11-13h',
      'Cobija': '20-24h',
    },
    'Cochabamba': {
      'La Paz': '7-8h',
      'Santa Cruz': '9-10h',
      'Sucre': '6-7h',
      'Potosí': '9-11h',
      'Tarija': '14-16h',
      'Oruro': '3-4h',
      'Trinidad': '11-13h',
      'Cobija': '20-24h',
    },
    'Santa Cruz': {
      'La Paz': '16-18h',
      'Cochabamba': '9-10h',
      'Sucre': '10-12h',
      'Potosí': '14-16h',
      'Tarija': '12-14h',
      'Oruro': '16-18h',
      'Trinidad': '8-10h',
      'Cobija': '18-20h',
    },
    'Sucre': {
      'La Paz': '10-12h',
      'Cochabamba': '6-7h',
      'Santa Cruz': '10-12h',
      'Potosí': '3-4h',
      'Tarija': '9-11h',
      'Oruro': '9-11h',
      'Trinidad': '14-16h',
      'Cobija': '22-26h',
    },
    'Potosí': {
      'La Paz': '9-11h',
      'Cochabamba': '9-11h',
      'Santa Cruz': '14-16h',
      'Sucre': '3-4h',
      'Tarija': '7-9h',
      'Oruro': '7-8h',
      'Trinidad': '15-17h',
      'Cobija': '22-24h',
    },
    'Tarija': {
      'La Paz': '16-20h',
      'Cochabamba': '14-16h',
      'Santa Cruz': '12-14h',
      'Sucre': '9-11h',
      'Potosí': '7-9h',
      'Oruro': '15-17h',
      'Trinidad': '16-18h',
      'Cobija': '20-22h',
    },
    'Oruro': {
      'La Paz': '3-4h',
      'Cochabamba': '3-4h',
      'Santa Cruz': '16-18h',
      'Sucre': '9-11h',
      'Potosí': '7-8h',
      'Tarija': '15-17h',
      'Trinidad': '12-14h',
      'Cobija': '20-24h',
    },
    'Trinidad': {
      'La Paz': '11-13h',
      'Cochabamba': '11-13h',
      'Santa Cruz': '8-10h',
      'Sucre': '14-16h',
      'Potosí': '15-17h',
      'Tarija': '16-18h',
      'Oruro': '12-14h',
      'Cobija': '12-14h',
    },
    'Cobija': {
      'La Paz': '20-24h',
      'Cochabamba': '20-24h',
      'Santa Cruz': '18-20h',
      'Sucre': '22-26h',
      'Potosí': '22-24h',
      'Tarija': '20-22h',
      'Oruro': '20-24h',
      'Trinidad': '12-14h',
    },
  };

  /// Obtiene el tiempo de viaje entre dos ciudades
  static String? getTiempoViaje(String origen, String destino) {
    return tiemposViaje[origen]?[destino];
  }

  /// Verifica si existe una ruta entre dos ciudades
  static bool existeRuta(String origen, String destino) {
    return tiemposViaje[origen]?.containsKey(destino) ?? false;
  }
}
