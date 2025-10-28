import 'package:flutter/material.dart';
import '../theme/app_theme.dart';
import '../models/viaje.dart';
import 'passenger_details_screen.dart';

class SearchResultsScreen extends StatefulWidget {
  final String origen;
  final String destino;
  final DateTime fechaViaje;
  final int cantidadPasajeros;
  final bool esIdaYVuelta;

  const SearchResultsScreen({
    super.key,
    required this.origen,
    required this.destino,
    required this.fechaViaje,
    required this.cantidadPasajeros,
    required this.esIdaYVuelta,
  });

  @override
  State<SearchResultsScreen> createState() => _SearchResultsScreenState();
}

class _SearchResultsScreenState extends State<SearchResultsScreen> {
  String _filtroActivo = '';
  List<Viaje> _viajesFiltrados = [];

  @override
  void initState() {
    super.initState();
    _viajesFiltrados = _viajesDisponibles;
  }

  void _aplicarFiltro(String filtro) {
    setState(() {
      _filtroActivo = filtro;

      switch (filtro) {
        case 'Precio':
          _viajesFiltrados = List.from(_viajesDisponibles)
            ..sort((a, b) => a.precio.compareTo(b.precio));
          break;
        case 'Horario':
          _viajesFiltrados = List.from(_viajesDisponibles)
            ..sort((a, b) => a.fechaSalida.compareTo(b.fechaSalida));
          break;
        case 'Empresa':
          _viajesFiltrados = List.from(_viajesDisponibles)
            ..sort((a, b) => a.empresa.compareTo(b.empresa));
          break;
        case 'Tipo':
          _viajesFiltrados = List.from(_viajesDisponibles)
            ..sort((a, b) => a.tipoAutobus.compareTo(b.tipoAutobus));
          break;
        default:
          _viajesFiltrados = _viajesDisponibles;
      }
    });
  }

  // Datos de empresas bolivianas
  static const Map<String, Map<String, String>> _empresasInfo = {
    'Trans Copacabana': {
      'rutas': 'La Paz-Cochabamba, La Paz-Oruro, La Paz-Santa Cruz',
      'notas':
          'Una de las más antiguas y confiables; buses semicama con WiFi y AC. Ideal para altiplano.',
    },
    'Trans Copacabana Men': {
      'rutas':
          'Similar a Trans Copacabana, pero rutas más cortas como La Paz-El Alto',
      'notas':
          'Variante económica de la misma flota; enfocado en servicios locales y regionales.',
    },
    'Flota Bolívar': {
      'rutas': 'Todas las capitales: La Paz-Santa Cruz, Cochabamba-Sucre, etc.',
      'notas':
          'La mejor calificada (menos accidentes, buses modernos); cubre internacional a Argentina/Chile.',
    },
    'Cosmos': {
      'rutas': 'Cochabamba-Santa Cruz, Cochabamba-La Paz, Santa Cruz-Sucre',
      'notas':
          'Buses Volvo nuevos con pantallas y USB; buena para valles y oriente.',
    },
    'El Dorado': {
      'rutas': 'La Paz-Cochabamba, Santa Cruz-Trinidad, Potosí-Tarija',
      'notas': 'Enfocada en comodidad (cama suite); rutas al sur y Beni.',
    },
    'Trans 27 de Julio': {
      'rutas': 'La Paz-Oruro-Potosí, Cochabamba-Sucre',
      'notas': 'Económica y frecuente; buena para mineros y viajes cortos.',
    },
    'Trans 6 de Octubre': {
      'rutas': 'Cochabamba-La Paz, Cochabamba-Santa Cruz',
      'notas': 'Rápida y directa; popular desde el valle alto.',
    },
    'Trans Manco Kapac': {
      'rutas': 'La Paz-Puno (Perú), La Paz-Copacabana',
      'notas': 'Internacional al lago Titicaca; buses cómodos para turistas.',
    },
    'Expreso El Bermejeño': {
      'rutas': 'Tarija-Bermejo, Yacuiba-Argentina, rutas sur',
      'notas':
          'Especializada en frontera sur; moderna para cruces internacionales.',
    },
    'Trans Omar': {
      'rutas': 'Santa Cruz-Cochabamba, Santa Cruz-Sucre',
      'notas': 'Rápida en llanos; opción económica con salidas frecuentes.',
    },
    'Trans Perla del Sur': {
      'rutas': 'Tarija-Potosí, Sucre-Tarija',
      'notas': 'Rutas serranas; buena para el Chaco.',
    },
    'Trans J&P': {
      'rutas': 'La Paz-Santa Cruz, Cochabamba-Trinidad',
      'notas': 'Cubre todo el país; buses con entretenimiento.',
    },
    'Expreso Virgen del Carmen': {
      'rutas': 'Potosí-Sucre, Oruro-Potosí',
      'notas': 'Regional andina; económica para altiplano.',
    },
  };

  // Tiempos de viaje reales entre ciudades (en horas)
  static const Map<String, Map<String, String>> _tiemposViaje = {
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
      'Cobija': '14-16h',
    },
    'Cobija': {
      'La Paz': '20-24h',
      'Cochabamba': '20-24h',
      'Santa Cruz': '18-20h',
      'Sucre': '22-26h',
      'Potosí': '22-24h',
      'Tarija': '20-22h',
      'Oruro': '20-24h',
      'Trinidad': '14-16h',
    },
  };

  // Generar duración basada en origen y destino
  Duration _calcularDuracionViaje() {
    final tiempoStr = _tiemposViaje[widget.origen]?[widget.destino] ?? '8-10h';
    final horas = int.tryParse(tiempoStr.split('-')[0]) ?? 8;
    return Duration(hours: horas);
  }

  // Datos de viajes con empresas y tiempos reales
  List<Viaje> get _viajesDisponibles {
    final duracion = _calcularDuracionViaje();
    final empresas = _empresasInfo.keys.toList();
    final tiposBus = [
      'Ejecutivo',
      'Semi Cama',
      'Cama Suite',
      'Económico',
      'Premium',
    ];

    return List.generate(6, (index) {
      final empresa = empresas[index % empresas.length];
      final tipo = tiposBus[index % tiposBus.length];
      final horaSalida = 6 + (index * 3); // Salidas cada 3 horas
      final precioBase = tipo == 'Cama Suite'
          ? 120.0
          : tipo == 'Premium'
          ? 100.0
          : tipo == 'Ejecutivo'
          ? 80.0
          : tipo == 'Semi Cama'
          ? 60.0
          : 45.0;

      return Viaje(
        id: '${index + 1}',
        origen: widget.origen,
        destino: widget.destino,
        fechaSalida: widget.fechaViaje.add(Duration(hours: horaSalida)),
        fechaLlegada: widget.fechaViaje.add(
          Duration(hours: horaSalida) + duracion,
        ),
        precio: precioBase + (index * 5), // Variación de precio
        asientosDisponibles: 8 + (index * 3),
        empresa: empresa,
        tipoAutobus: tipo,
      );
    });
  }

  Widget _buildFilterChip(String label, IconData icon) {
    final isActive = _filtroActivo == label;
    return GestureDetector(
      onTap: () => _aplicarFiltro(label),
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
        decoration: BoxDecoration(
          color: isActive ? AppTheme.primaryColor : Colors.grey[200],
          borderRadius: BorderRadius.circular(20),
        ),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(
              icon,
              size: 16,
              color: isActive ? Colors.white : Colors.grey[600],
            ),
            const SizedBox(width: 4),
            Text(
              label,
              style: TextStyle(
                color: isActive ? Colors.white : Colors.grey[600],
                fontSize: 12,
                fontWeight: FontWeight.w500,
              ),
            ),
          ],
        ),
      ),
    );
  }

  String _formatDuration(DateTime salida, DateTime llegada) {
    final duracion = llegada.difference(salida);
    final horas = duracion.inHours;
    final minutos = duracion.inMinutes % 60;
    return '${horas}h ${minutos}m de viaje';
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('${widget.origen} → ${widget.destino}'),
        centerTitle: true,
      ),
      body: Column(
        children: [
          // Header con información de búsqueda
          Container(
            padding: const EdgeInsets.all(16.0),
            color: Colors.grey[100],
            child: Column(
              children: [
                Row(
                  children: [
                    Icon(
                      Icons.calendar_today,
                      color: Colors.grey[600],
                      size: 16,
                    ),
                    const SizedBox(width: 8),
                    Text(
                      '${widget.fechaViaje.day}/${widget.fechaViaje.month}/${widget.fechaViaje.year}',
                      style: TextStyle(color: Colors.grey[600]),
                    ),
                    const Spacer(),
                    Icon(Icons.people, color: Colors.grey[600], size: 16),
                    const SizedBox(width: 8),
                    Text(
                      '${widget.cantidadPasajeros} pasajero${widget.cantidadPasajeros > 1 ? 's' : ''}',
                      style: TextStyle(color: Colors.grey[600]),
                    ),
                  ],
                ),
                if (widget.esIdaYVuelta) ...[
                  const SizedBox(height: 8),
                  Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 12,
                      vertical: 4,
                    ),
                    decoration: BoxDecoration(
                      color: AppTheme.accentColor.withOpacity(0.1),
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: const Text(
                      'Viaje de ida y vuelta',
                      style: TextStyle(
                        color: AppTheme.accentColor,
                        fontSize: 12,
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                  ),
                ],
              ],
            ),
          ),

          // Filtros rápidos
          Container(
            height: 60,
            padding: const EdgeInsets.symmetric(horizontal: 16.0),
            child: Row(
              children: [
                Expanded(
                  child: SingleChildScrollView(
                    scrollDirection: Axis.horizontal,
                    child: Row(
                      children: [
                        _buildFilterChip('Precio', Icons.monetization_on),
                        const SizedBox(width: 8),
                        _buildFilterChip('Horario', Icons.access_time),
                        const SizedBox(width: 8),
                        _buildFilterChip('Empresa', Icons.business),
                        const SizedBox(width: 8),
                        _buildFilterChip(
                          'Tipo',
                          Icons.airline_seat_recline_normal,
                        ),
                      ],
                    ),
                  ),
                ),
              ],
            ),
          ),

          // Lista de viajes
          Expanded(
            child: ListView.builder(
              padding: const EdgeInsets.all(16.0),
              itemCount: _viajesFiltrados.length,
              itemBuilder: (context, index) {
                final viaje = _viajesFiltrados[index];
                return _ViajeCard(
                  viaje: viaje,
                  cantidadPasajeros: widget.cantidadPasajeros,
                  duracion: _formatDuration(
                    viaje.fechaSalida,
                    viaje.fechaLlegada,
                  ),
                  onTap: () {
                    Navigator.of(context).push(
                      MaterialPageRoute(
                        builder: (_) => PassengerDetailsScreen(
                          viaje: viaje,
                          cantidadPasajeros: widget.cantidadPasajeros,
                        ),
                      ),
                    );
                  },
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}

class _ViajeCard extends StatelessWidget {
  final Viaje viaje;
  final int cantidadPasajeros;
  final String duracion;
  final VoidCallback onTap;

  const _ViajeCard({
    required this.viaje,
    required this.cantidadPasajeros,
    required this.duracion,
    required this.onTap,
  });

  String _formatTime(DateTime dateTime) {
    return '${dateTime.hour.toString().padLeft(2, '0')}:${dateTime.minute.toString().padLeft(2, '0')}';
  }

  @override
  Widget build(BuildContext context) {
    final precioTotal = viaje.precio * cantidadPasajeros;

    return Card(
      margin: const EdgeInsets.only(bottom: 12),
      elevation: 2,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(12),
        child: Padding(
          padding: const EdgeInsets.all(16.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Header con empresa
              Row(
                children: [
                  Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 8,
                      vertical: 4,
                    ),
                    decoration: BoxDecoration(
                      color: AppTheme.primaryColor,
                      borderRadius: BorderRadius.circular(8),
                    ),
                    child: Text(
                      viaje.empresa,
                      style: const TextStyle(
                        color: Colors.white,
                        fontSize: 12,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                  const Spacer(),
                  Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 8,
                      vertical: 4,
                    ),
                    decoration: BoxDecoration(
                      color: Colors.grey[200],
                      borderRadius: BorderRadius.circular(8),
                    ),
                    child: Text(
                      viaje.tipoAutobus,
                      style: TextStyle(color: Colors.grey[700], fontSize: 12),
                    ),
                  ),
                ],
              ),

              const SizedBox(height: 16),

              // Horarios y ruta
              Row(
                children: [
                  // Salida
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          _formatTime(viaje.fechaSalida),
                          style: const TextStyle(
                            fontSize: 20,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        const SizedBox(height: 4),
                        Text(
                          viaje.origen,
                          style: TextStyle(
                            color: Colors.grey[600],
                            fontSize: 14,
                          ),
                        ),
                      ],
                    ),
                  ),

                  // Duración e ícono
                  Expanded(
                    child: Column(
                      children: [
                        Icon(Icons.arrow_forward, color: Colors.grey[400]),
                        const SizedBox(height: 4),
                        Text(
                          duracion,
                          style: TextStyle(
                            color: Colors.grey[600],
                            fontSize: 12,
                          ),
                          textAlign: TextAlign.center,
                        ),
                      ],
                    ),
                  ),

                  // Llegada
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.end,
                      children: [
                        Text(
                          _formatTime(viaje.fechaLlegada),
                          style: const TextStyle(
                            fontSize: 20,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        const SizedBox(height: 4),
                        Text(
                          viaje.destino,
                          style: TextStyle(
                            color: Colors.grey[600],
                            fontSize: 14,
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),

              const SizedBox(height: 16),

              // Footer con precio y asientos
              Row(
                children: [
                  Icon(Icons.event_seat, color: Colors.grey[600], size: 16),
                  const SizedBox(width: 4),
                  Text(
                    '${viaje.asientosDisponibles} asientos disponibles',
                    style: TextStyle(color: Colors.grey[600], fontSize: 12),
                  ),
                  const Spacer(),
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.end,
                    children: [
                      if (cantidadPasajeros > 1) ...[
                        Text(
                          'Bs. ${viaje.precio.toStringAsFixed(0)} x $cantidadPasajeros',
                          style: TextStyle(
                            color: Colors.grey[600],
                            fontSize: 12,
                          ),
                        ),
                        const SizedBox(height: 2),
                      ],
                      Text(
                        'Bs. ${precioTotal.toStringAsFixed(0)}',
                        style: const TextStyle(
                          fontSize: 18,
                          fontWeight: FontWeight.bold,
                          color: AppTheme.primaryColor,
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}
