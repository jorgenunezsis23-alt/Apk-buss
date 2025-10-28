class Viaje {
  final String id;
  final String origen;
  final String destino;
  final DateTime fechaSalida;
  final DateTime fechaLlegada;
  final double precio;
  final int asientosDisponibles;
  final String empresa;
  final String tipoAutobus;

  Viaje({
    required this.id,
    required this.origen,
    required this.destino,
    required this.fechaSalida,
    required this.fechaLlegada,
    required this.precio,
    required this.asientosDisponibles,
    required this.empresa,
    required this.tipoAutobus,
  });

  factory Viaje.fromJson(Map<String, dynamic> json) {
    return Viaje(
      id: json['id'],
      origen: json['origen'],
      destino: json['destino'],
      fechaSalida: DateTime.parse(json['fechaSalida']),
      fechaLlegada: DateTime.parse(json['fechaLlegada']),
      precio: json['precio'].toDouble(),
      asientosDisponibles: json['asientosDisponibles'],
      empresa: json['empresa'],
      tipoAutobus: json['tipoAutobus'],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'origen': origen,
      'destino': destino,
      'fechaSalida': fechaSalida.toIso8601String(),
      'fechaLlegada': fechaLlegada.toIso8601String(),
      'precio': precio,
      'asientosDisponibles': asientosDisponibles,
      'empresa': empresa,
      'tipoAutobus': tipoAutobus,
    };
  }
}

class Boleto {
  final String id;
  final String viajeId;
  final String usuarioId;
  final int numeroAsiento;
  final double precioTotal;
  final DateTime fechaCompra;
  final EstadoBoleto estado;
  final String codigoQR;

  Boleto({
    required this.id,
    required this.viajeId,
    required this.usuarioId,
    required this.numeroAsiento,
    required this.precioTotal,
    required this.fechaCompra,
    required this.estado,
    required this.codigoQR,
  });

  factory Boleto.fromJson(Map<String, dynamic> json) {
    return Boleto(
      id: json['id'],
      viajeId: json['viajeId'],
      usuarioId: json['usuarioId'],
      numeroAsiento: json['numeroAsiento'],
      precioTotal: json['precioTotal'].toDouble(),
      fechaCompra: DateTime.parse(json['fechaCompra']),
      estado: EstadoBoleto.values.firstWhere(
        (e) => e.toString() == 'EstadoBoleto.${json['estado']}',
      ),
      codigoQR: json['codigoQR'],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'viajeId': viajeId,
      'usuarioId': usuarioId,
      'numeroAsiento': numeroAsiento,
      'precioTotal': precioTotal,
      'fechaCompra': fechaCompra.toIso8601String(),
      'estado': estado.toString().split('.').last,
      'codigoQR': codigoQR,
    };
  }
}

enum EstadoBoleto { activo, usado, cancelado, expirado }
