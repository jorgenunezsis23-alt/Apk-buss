import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import '../theme/app_theme.dart';
import '../models/viaje.dart';
import '../utils/validators.dart';
import '../services/auth_service.dart';
import 'payment_screen.dart';

class PassengerDetailsScreen extends StatefulWidget {
  final Viaje viaje;
  final int cantidadPasajeros;

  const PassengerDetailsScreen({
    super.key,
    required this.viaje,
    required this.cantidadPasajeros,
  });

  @override
  State<PassengerDetailsScreen> createState() => _PassengerDetailsScreenState();
}

class _PassengerDetailsScreenState extends State<PassengerDetailsScreen> {
  final _formKey = GlobalKey<FormState>();
  final List<Map<String, TextEditingController>> _pasajeros = [];
  bool _isLoading = false;

  @override
  void initState() {
    super.initState();
    _initializePasajeros();
  }

  Future<void> _initializePasajeros() async {
    // Obtener datos del usuario actual
    final user = await AuthService.getCurrentUser();
    final userName = user?['nombre'] ?? '';

    // Crear controladores para cada pasajero
    for (int i = 0; i < widget.cantidadPasajeros; i++) {
      _pasajeros.add({
        'nombre': TextEditingController(
          text: i == 0
              ? userName
              : '', // Pre-llenar primer pasajero con nombre real
        ),
        'ci': TextEditingController(),
        'fechaNacimiento': TextEditingController(),
        'contactoEmergencia': TextEditingController(),
      });
    }
    setState(() {}); // Actualizar la UI
  }

  @override
  void dispose() {
    for (var pasajero in _pasajeros) {
      pasajero.values.forEach((controller) => controller.dispose());
    }
    super.dispose();
  }

  Future<void> _seleccionarFechaNacimiento(int index) async {
    final fechaActual = DateTime.now();
    final fechaMinima = fechaActual.subtract(
      const Duration(days: 365 * 80),
    ); // 80 años atrás
    final fechaMaxima = fechaActual.subtract(
      const Duration(days: 365 * 18),
    ); // 18 años atrás (mayor de edad)

    final fecha = await showDatePicker(
      context: context,
      initialDate: fechaMaxima,
      firstDate: fechaMinima,
      lastDate: fechaMaxima,
      helpText: 'Seleccionar fecha de nacimiento',
      cancelText: 'Cancelar',
      confirmText: 'Confirmar',
    );

    if (fecha != null) {
      _pasajeros[index]['fechaNacimiento']!.text =
          '${fecha.day.toString().padLeft(2, '0')}/${fecha.month.toString().padLeft(2, '0')}/${fecha.year}';
    }
  }

  int _calcularEdad(String fechaNacimientoStr) {
    if (fechaNacimientoStr.isEmpty) return 0;

    try {
      final partes = fechaNacimientoStr.split('/');
      if (partes.length != 3) return 0;

      final fechaNacimiento = DateTime(
        int.parse(partes[2]), // año
        int.parse(partes[1]), // mes
        int.parse(partes[0]), // día
      );

      final hoy = DateTime.now();
      int edad = hoy.year - fechaNacimiento.year;

      if (hoy.month < fechaNacimiento.month ||
          (hoy.month == fechaNacimiento.month &&
              hoy.day < fechaNacimiento.day)) {
        edad--;
      }

      return edad;
    } catch (e) {
      return 0;
    }
  }

  String? _validarFechaNacimiento(String? value) {
    if (value == null || value.isEmpty) {
      return 'La fecha de nacimiento es requerida';
    }

    final edad = _calcularEdad(value);
    if (edad < 18) {
      return 'Debe ser mayor de 18 años (edad actual: $edad)';
    }

    return null;
  }

  Future<void> _procesarCompra() async {
    if (!_formKey.currentState!.validate()) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Por favor completa todos los campos correctamente'),
          backgroundColor: AppTheme.errorColor,
        ),
      );
      return;
    }

    setState(() => _isLoading = true);

    // Simular procesamiento
    await Future.delayed(const Duration(seconds: 1));

    if (mounted) {
      setState(() => _isLoading = false);

      // Calcular precio total
      final precioTotal = widget.viaje.precio * widget.cantidadPasajeros;

      // Navegar a pantalla de pago
      Navigator.of(context).push(
        MaterialPageRoute(
          builder: (_) => PaymentScreen(
            viaje: widget.viaje,
            cantidadPasajeros: widget.cantidadPasajeros,
            precioTotal: precioTotal,
            pasajeros: _pasajeros
                .map(
                  (p) => {
                    'nombre': p['nombre']!.text,
                    'ci': p['ci']!.text,
                    'fechaNacimiento': p['fechaNacimiento']!.text,
                    'contactoEmergencia': p['contactoEmergencia']!.text,
                  },
                )
                .toList(),
          ),
        ),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    final precioTotal = widget.viaje.precio * widget.cantidadPasajeros;

    return Scaffold(
      appBar: AppBar(
        title: const Text('Detalles de Pasajeros'),
        centerTitle: true,
      ),
      body: Column(
        children: [
          // Header con información del viaje
          Container(
            padding: const EdgeInsets.all(16.0),
            color: Colors.grey[100],
            child: Column(
              children: [
                Row(
                  children: [
                    Expanded(
                      child: Text(
                        '${widget.viaje.origen} → ${widget.viaje.destino}',
                        style: const TextStyle(
                          fontSize: 18,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),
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
                const SizedBox(height: 8),
                Row(
                  children: [
                    Text(
                      '${widget.viaje.empresa} - ${widget.viaje.tipoAutobus}',
                      style: TextStyle(color: Colors.grey[600]),
                    ),
                    const Spacer(),
                    Text(
                      '${widget.cantidadPasajeros} pasajero${widget.cantidadPasajeros > 1 ? 's' : ''}',
                      style: TextStyle(color: Colors.grey[600]),
                    ),
                  ],
                ),
              ],
            ),
          ),

          // Formulario de pasajeros
          Expanded(
            child: Form(
              key: _formKey,
              child: ListView.builder(
                padding: const EdgeInsets.all(16.0),
                itemCount: widget.cantidadPasajeros,
                itemBuilder: (context, index) {
                  return Card(
                    margin: const EdgeInsets.only(bottom: 16),
                    child: Padding(
                      padding: const EdgeInsets.all(16.0),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            'Pasajero ${index + 1}',
                            style: const TextStyle(
                              fontSize: 16,
                              fontWeight: FontWeight.bold,
                              color: AppTheme.primaryColor,
                            ),
                          ),
                          const SizedBox(height: 16),

                          // Nombre
                          TextFormField(
                            controller: _pasajeros[index]['nombre'],
                            validator: ValidationUtils.validateName,
                            maxLength: 35,
                            inputFormatters: [
                              FilteringTextInputFormatter.allow(
                                RegExp(r'[a-zA-ZÀ-ſ\s]'),
                              ),
                            ],
                            decoration: const InputDecoration(
                              labelText: 'Nombre completo',
                              prefixIcon: Icon(Icons.person_outline),
                              counterText: '',
                            ),
                          ),

                          const SizedBox(height: 16),

                          // CI
                          TextFormField(
                            controller: _pasajeros[index]['ci'],
                            keyboardType: TextInputType.number,
                            maxLength: 11,
                            inputFormatters: [
                              FilteringTextInputFormatter.digitsOnly,
                            ],
                            validator: ValidationUtils.validateCI,
                            decoration: const InputDecoration(
                              labelText: 'Cédula de Identidad (CI)',
                              prefixIcon: Icon(Icons.badge_outlined),
                              hintText: '1234567',
                              counterText: '',
                            ),
                          ),

                          const SizedBox(height: 16),

                          // Fecha de nacimiento
                          TextFormField(
                            controller: _pasajeros[index]['fechaNacimiento'],
                            readOnly: true,
                            validator: _validarFechaNacimiento,
                            onTap: () => _seleccionarFechaNacimiento(index),
                            decoration: InputDecoration(
                              labelText: 'Fecha de nacimiento',
                              prefixIcon: const Icon(Icons.cake_outlined),
                              hintText: 'DD/MM/AAAA',
                              suffixText:
                                  _pasajeros[index]['fechaNacimiento']!
                                      .text
                                      .isNotEmpty
                                  ? '${_calcularEdad(_pasajeros[index]['fechaNacimiento']!.text)} años'
                                  : null,
                            ),
                          ),

                          const SizedBox(height: 16),

                          // Contacto de emergencia
                          TextFormField(
                            controller: _pasajeros[index]['contactoEmergencia'],
                            keyboardType: TextInputType.number,
                            maxLength: 8,
                            inputFormatters: [
                              FilteringTextInputFormatter.digitsOnly,
                            ],
                            validator: ValidationUtils.validateEmergencyContact,
                            decoration: const InputDecoration(
                              labelText: 'Contacto de emergencia',
                              prefixIcon: Icon(Icons.emergency_outlined),
                              hintText: '70123456',
                              counterText: '',
                            ),
                          ),
                        ],
                      ),
                    ),
                  );
                },
              ),
            ),
          ),
        ],
      ),
      bottomNavigationBar: Container(
        padding: const EdgeInsets.all(16.0),
        decoration: BoxDecoration(
          color: Colors.white,
          boxShadow: [
            BoxShadow(
              color: Colors.grey.withOpacity(0.2),
              spreadRadius: 1,
              blurRadius: 5,
              offset: const Offset(0, -3),
            ),
          ],
        ),
        child: SafeArea(
          child: ElevatedButton(
            onPressed: _isLoading ? null : _procesarCompra,
            style: ElevatedButton.styleFrom(
              padding: const EdgeInsets.symmetric(vertical: 16),
            ),
            child: _isLoading
                ? const SizedBox(
                    height: 20,
                    width: 20,
                    child: CircularProgressIndicator(
                      color: Colors.white,
                      strokeWidth: 2,
                    ),
                  )
                : Text(
                    'Continuar al Pago - Bs. ${precioTotal.toStringAsFixed(0)}',
                    style: const TextStyle(fontSize: 16),
                  ),
          ),
        ),
      ),
    );
  }
}
