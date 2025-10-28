import 'package:flutter/material.dart';
import 'dart:math';
import '../theme/app_theme.dart';
import '../models/viaje.dart';
import '../services/auth_service.dart';
import 'ticket_detail_screen.dart';

class PaymentScreen extends StatefulWidget {
  final Viaje viaje;
  final int cantidadPasajeros;
  final double precioTotal;
  final List<Map<String, String>> pasajeros;

  const PaymentScreen({
    super.key,
    required this.viaje,
    required this.cantidadPasajeros,
    required this.precioTotal,
    required this.pasajeros,
  });

  @override
  State<PaymentScreen> createState() => _PaymentScreenState();
}

class _PaymentScreenState extends State<PaymentScreen> {
  bool _isProcessing = false;
  bool _paymentConfirmed = false;

  // Generar código QR simulado (en la realidad sería un QR real)
  String get _qrCode =>
      'QR_COCHA_BUSS_${widget.precioTotal.toStringAsFixed(0)}_${DateTime.now().millisecondsSinceEpoch}';

  Future<void> _confirmarPago() async {
    setState(() => _isProcessing = true);

    // Simular procesamiento de pago
    await Future.delayed(const Duration(seconds: 3));

    if (mounted) {
      setState(() {
        _isProcessing = false;
        _paymentConfirmed = true;
      });

      // Generar boleto y navegar
      _generarBoleto();
    }
  }

  void _generarBoleto() async {
    // Generar ID único del boleto
    final boletoId =
        'CB${DateTime.now().millisecondsSinceEpoch}${Random().nextInt(1000)}';

    // Guardar boleto en el sistema
    final ticketData = {
      'id': boletoId,
      'origen': widget.viaje.origen,
      'destino': widget.viaje.destino,
      'fechaViaje': widget.viaje.fechaSalida.toIso8601String(),
      'empresa': widget.viaje.empresa,
      'precio': widget.precioTotal,
      'cantidadPasajeros': widget.cantidadPasajeros,
      'pasajeros': widget.pasajeros,
      'fechaCompra': DateTime.now().toIso8601String(),
    };

    // Guardar en AuthService
    await AuthService.saveTicket(ticketData);

    // Navegar a pantalla de boleto
    if (mounted) {
      Navigator.of(context).pushReplacement(
        MaterialPageRoute(
          builder: (_) => TicketDetailScreen(
            boletoId: boletoId,
            viaje: widget.viaje,
            cantidadPasajeros: widget.cantidadPasajeros,
            precioTotal: widget.precioTotal,
            pasajeros: widget.pasajeros,
            fechaCompra: DateTime.now(),
          ),
        ),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Pago'), centerTitle: true),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Resumen de compra
            Card(
              child: Padding(
                padding: const EdgeInsets.all(16.0),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Text(
                      'Resumen de Compra',
                      style: TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                        color: AppTheme.primaryColor,
                      ),
                    ),
                    const SizedBox(height: 16),

                    _ResumenRow(
                      'Ruta:',
                      '${widget.viaje.origen} → ${widget.viaje.destino}',
                    ),
                    _ResumenRow('Empresa:', widget.viaje.empresa),
                    _ResumenRow('Tipo:', widget.viaje.tipoAutobus),
                    _ResumenRow(
                      'Fecha:',
                      '${widget.viaje.fechaSalida.day}/${widget.viaje.fechaSalida.month}/${widget.viaje.fechaSalida.year}',
                    ),
                    _ResumenRow(
                      'Horario:',
                      '${widget.viaje.fechaSalida.hour.toString().padLeft(2, '0')}:${widget.viaje.fechaSalida.minute.toString().padLeft(2, '0')}',
                    ),
                    _ResumenRow('Pasajeros:', '${widget.cantidadPasajeros}'),
                    _ResumenRow(
                      'Precio unitario:',
                      'Bs. ${widget.viaje.precio.toStringAsFixed(0)}',
                    ),

                    const Divider(height: 24),

                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        const Text(
                          'Total a Pagar:',
                          style: TextStyle(
                            fontSize: 18,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        Text(
                          'Bs. ${widget.precioTotal.toStringAsFixed(0)}',
                          style: const TextStyle(
                            fontSize: 24,
                            fontWeight: FontWeight.bold,
                            color: AppTheme.primaryColor,
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ),

            const SizedBox(height: 24),

            // QR de Pago
            Card(
              child: Padding(
                padding: const EdgeInsets.all(24.0),
                child: Column(
                  children: [
                    const Text(
                      'Código QR para Pago',
                      style: TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                        color: AppTheme.primaryColor,
                      ),
                    ),
                    const SizedBox(height: 16),

                    const Text(
                      'Escanea este código con tu aplicación bancaria',
                      style: TextStyle(color: Colors.grey),
                      textAlign: TextAlign.center,
                    ),

                    const SizedBox(height: 24),

                    // Simulación de QR Code
                    Container(
                      width: 200,
                      height: 200,
                      decoration: BoxDecoration(
                        border: Border.all(color: Colors.grey[300]!),
                        borderRadius: BorderRadius.circular(12),
                      ),
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Icon(
                            Icons.qr_code,
                            size: 120,
                            color: Colors.grey[400],
                          ),
                          const SizedBox(height: 8),
                          Text(
                            'Bs. ${widget.precioTotal.toStringAsFixed(0)}',
                            style: const TextStyle(
                              fontWeight: FontWeight.bold,
                              fontSize: 16,
                            ),
                          ),
                        ],
                      ),
                    ),

                    const SizedBox(height: 16),

                    Text(
                      'Código: $_qrCode',
                      style: const TextStyle(
                        fontSize: 10,
                        color: Colors.grey,
                        fontFamily: 'monospace',
                      ),
                      textAlign: TextAlign.center,
                    ),

                    const SizedBox(height: 24),

                    // Métodos de pago disponibles
                    const Text(
                      'Métodos de pago aceptados:',
                      style: TextStyle(fontWeight: FontWeight.w500),
                    ),
                    const SizedBox(height: 8),

                    Wrap(
                      spacing: 8,
                      children: [
                        _PaymentMethodChip('Tigo Money', Icons.phone_android),
                        _PaymentMethodChip('BCP', Icons.account_balance),
                        _PaymentMethodChip(
                          'Banco Unión',
                          Icons.account_balance,
                        ),
                        _PaymentMethodChip('QR Simple', Icons.qr_code_scanner),
                      ],
                    ),
                  ],
                ),
              ),
            ),

            const SizedBox(height: 24),

            // Instrucciones
            Card(
              color: Colors.blue[50],
              child: Padding(
                padding: const EdgeInsets.all(16.0),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        Icon(Icons.info_outline, color: Colors.blue[700]),
                        const SizedBox(width: 8),
                        const Text(
                          'Instrucciones',
                          style: TextStyle(
                            fontWeight: FontWeight.bold,
                            color: Colors.blue,
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 12),

                    const Text(
                      '1. Escanea el código QR con tu app bancaria\n'
                      '2. Verifica el monto a pagar\n'
                      '3. Confirma la transacción\n'
                      '4. Presiona "Confirmar Pago" cuando hayas pagado',
                      style: TextStyle(color: Colors.blue),
                    ),
                  ],
                ),
              ),
            ),

            const SizedBox(height: 32),
          ],
        ),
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
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              if (_paymentConfirmed) ...[
                Container(
                  padding: const EdgeInsets.all(12),
                  decoration: BoxDecoration(
                    color: Colors.green[100],
                    borderRadius: BorderRadius.circular(8),
                  ),
                  child: Row(
                    children: [
                      Icon(Icons.check_circle, color: Colors.green[700]),
                      const SizedBox(width: 8),
                      const Text(
                        '¡Pago confirmado! Generando boleto...',
                        style: TextStyle(
                          color: Colors.green,
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 12),
              ],

              SizedBox(
                width: double.infinity,
                child: ElevatedButton(
                  onPressed: (_isProcessing || _paymentConfirmed)
                      ? null
                      : _confirmarPago,
                  style: ElevatedButton.styleFrom(
                    padding: const EdgeInsets.symmetric(vertical: 16),
                    backgroundColor: _paymentConfirmed ? Colors.green : null,
                  ),
                  child: _isProcessing
                      ? Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            const SizedBox(
                              height: 20,
                              width: 20,
                              child: CircularProgressIndicator(
                                color: Colors.white,
                                strokeWidth: 2,
                              ),
                            ),
                            const SizedBox(width: 12),
                            const Text('Verificando pago...'),
                          ],
                        )
                      : Text(
                          _paymentConfirmed
                              ? 'Pago Confirmado ✓'
                              : 'Confirmar Pago',
                          style: const TextStyle(fontSize: 16),
                        ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _ResumenRow(String label, String value) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 4.0),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(label, style: TextStyle(color: Colors.grey[600])),
          Text(value, style: const TextStyle(fontWeight: FontWeight.w500)),
        ],
      ),
    );
  }

  Widget _PaymentMethodChip(String label, IconData icon) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
      decoration: BoxDecoration(
        color: Colors.grey[100],
        borderRadius: BorderRadius.circular(12),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(icon, size: 16, color: Colors.grey[600]),
          const SizedBox(width: 4),
          Text(label, style: TextStyle(fontSize: 12, color: Colors.grey[600])),
        ],
      ),
    );
  }
}
