class AppConstants {
  // Información de la aplicación
  static const String appName = 'Cocha Buss';
  static const String appVersion = '1.0.0';

  // Validaciones
  static const int minPasswordLength = 6;
  static const int maxPasswordLength = 20;
  static const int minNameLength = 2;
  static const int maxNameLength = 35;
  static const int minCiLength = 7;
  static const int maxCiLength = 11;
  static const int maxContactLength = 8;

  // Mensajes de error
  static const String errorEmailInvalido = 'Por favor ingrese un correo válido';
  static const String errorPasswordCorta =
      'La contraseña debe tener al menos 6 caracteres';
  static const String errorPasswordLarga =
      'La contraseña no puede tener más de 20 caracteres';
  static const String errorNombreCorto =
      'El nombre debe tener al menos 2 caracteres';
  static const String errorNombreLargo =
      'El nombre no puede tener más de 35 caracteres';
  static const String errorNombreInvalido =
      'El nombre solo puede contener letras y espacios';
  static const String errorCiInvalido = 'El CI debe tener entre 7 y 11 dígitos';
  static const String errorContactoInvalido =
      'El contacto debe tener máximo 8 dígitos';
  static const String errorCampoRequerido = 'Este campo es requerido';
  static const String errorPasswordNoCoinciden = 'Las contraseñas no coinciden';

  // Mensajes de éxito
  static const String exitoRegistro = 'Usuario registrado exitosamente';
  static const String exitoLogin = 'Bienvenido a Cocha Buss';
  static const String exitoCompra = 'Boleto comprado exitosamente';

  // Rutas de navegación
  static const String routeLogin = '/login';
  static const String routeRegister = '/register';
  static const String routeHome = '/home';
  static const String routeSearch = '/search';
  static const String routeBusSelection = '/bus-selection';
  static const String routeSeatSelection = '/seat-selection';
  static const String routePayment = '/payment';
  static const String routeTickets = '/tickets';
  static const String routeProfile = '/profile';

  // Ciudades/Departamentos de Bolivia
  static const List<String> departamentos = [
    'La Paz',
    'Santa Cruz',
    'Cochabamba',
    'Oruro',
    'Potosí',
    'Tarija',
    'Sucre',
    'Beni',
    'Pando',
  ];

  // Tipos de autobús
  static const List<String> tiposAutobus = [
    'Ejecutivo',
    'Semi Cama',
    'Cama',
    'Suite',
  ];

  // Empresas de transporte (ejemplos)
  static const List<String> empresas = [
    'Trans Copacabana',
    'Flota Yungas',
    'Expreso Mopar',
    'Trans Bolivia',
    'Ballivián',
  ];
}
