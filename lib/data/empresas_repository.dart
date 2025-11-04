/// Información de empresas de transporte en Bolivia
class EmpresaTransporte {
  final String nombre;
  final String rutas;
  final String notas;

  const EmpresaTransporte({
    required this.nombre,
    required this.rutas,
    required this.notas,
  });
}

/// Repositorio de datos de empresas
class EmpresasRepository {
  static const Map<String, EmpresaTransporte> empresas = {
    'Trans Copacabana': EmpresaTransporte(
      nombre: 'Trans Copacabana',
      rutas: 'La Paz-Cochabamba, La Paz-Oruro, La Paz-Santa Cruz',
      notas:
          'Una de las más antiguas y confiables; buses semicama con WiFi y AC. Ideal para altiplano.',
    ),
    'Trans Copacabana Men': EmpresaTransporte(
      nombre: 'Trans Copacabana Men',
      rutas: 'Similar a Trans Copacabana, pero rutas más cortas como La Paz-El Alto',
      notas:
          'Variante económica de la misma flota; enfocado en servicios locales y regionales.',
    ),
    'Flota Bolívar': EmpresaTransporte(
      nombre: 'Flota Bolívar',
      rutas: 'Todas las capitales: La Paz-Santa Cruz, Cochabamba-Sucre, etc.',
      notas:
          'La mejor calificada (menos accidentes, buses modernos); cubre internacional a Argentina/Chile.',
    ),
    'Cosmos': EmpresaTransporte(
      nombre: 'Cosmos',
      rutas: 'Cochabamba-Santa Cruz, Cochabamba-La Paz, Santa Cruz-Sucre',
      notas:
          'Buses Volvo nuevos con pantallas y USB; buena para valles y oriente.',
    ),
    'El Dorado': EmpresaTransporte(
      nombre: 'El Dorado',
      rutas: 'La Paz-Cochabamba, Santa Cruz-Trinidad, Potosí-Tarija',
      notas: 'Enfocada en comodidad (cama suite); rutas al sur y Beni.',
    ),
    'Trans 27 de Julio': EmpresaTransporte(
      nombre: 'Trans 27 de Julio',
      rutas: 'La Paz-Oruro-Potosí, Cochabamba-Sucre',
      notas: 'Económica y frecuente; buena para mineros y viajes cortos.',
    ),
    'Trans 6 de Octubre': EmpresaTransporte(
      nombre: 'Trans 6 de Octubre',
      rutas: 'Cochabamba-La Paz, Cochabamba-Santa Cruz',
      notas: 'Rápida y directa; popular desde el valle alto.',
    ),
    'Trans Manco Kapac': EmpresaTransporte(
      nombre: 'Trans Manco Kapac',
      rutas: 'La Paz-Puno (Perú), La Paz-Copacabana',
      notas: 'Internacional al lago Titicaca; buses cómodos para turistas.',
    ),
    'Expreso El Bermejeño': EmpresaTransporte(
      nombre: 'Expreso El Bermejeño',
      rutas: 'Tarija-Bermejo, Yacuiba-Argentina, rutas sur',
      notas:
          'Especializada en frontera sur; moderna para cruces internacionales.',
    ),
    'Trans Omar': EmpresaTransporte(
      nombre: 'Trans Omar',
      rutas: 'Santa Cruz-Cochabamba, Santa Cruz-Sucre',
      notas: 'Rápida en llanos; opción económica con salidas frecuentes.',
    ),
    'Trans Perla del Sur': EmpresaTransporte(
      nombre: 'Trans Perla del Sur',
      rutas: 'Tarija-Potosí, Sucre-Tarija',
      notas: 'Rutas serranas; buena para el Chaco.',
    ),
    'Trans J&P': EmpresaTransporte(
      nombre: 'Trans J&P',
      rutas: 'La Paz-Santa Cruz, Cochabamba-Trinidad',
      notas: 'Cubre todo el país; buses con entretenimiento.',
    ),
    'Expreso Virgen del Carmen': EmpresaTransporte(
      nombre: 'Expreso Virgen del Carmen',
      rutas: 'Potosí-Sucre, Oruro-Potosí',
      notas: 'Regional andina; económica para altiplano.',
    ),
  };

  static EmpresaTransporte? getEmpresa(String nombre) {
    return empresas[nombre];
  }

  static List<String> getNombresEmpresas() {
    return empresas.keys.toList();
  }
}
