class User {
  final String id;
  final String nombre;
  final String correo;
  final String? telefono;
  final DateTime fechaRegistro;

  User({
    required this.id,
    required this.nombre,
    required this.correo,
    this.telefono,
    required this.fechaRegistro,
  });

  factory User.fromJson(Map<String, dynamic> json) {
    return User(
      id: json['id'],
      nombre: json['nombre'],
      correo: json['correo'],
      telefono: json['telefono'],
      fechaRegistro: DateTime.parse(json['fechaRegistro']),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'nombre': nombre,
      'correo': correo,
      'telefono': telefono,
      'fechaRegistro': fechaRegistro.toIso8601String(),
    };
  }
}
