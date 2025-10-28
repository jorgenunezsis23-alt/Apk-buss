import 'package:flutter/material.dart';
import '../theme/app_theme.dart';

class TicketSummaryScreen extends StatelessWidget {
  final Map<String, dynamic> ticket;

  const TicketSummaryScreen({super.key, required this.ticket});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Detalle del Boleto'),
        centerTitle: true,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Header del boleto
            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(20),
              decoration: BoxDecoration(
                gradient: const LinearGradient(
                  colors: [AppTheme.primaryColor, AppTheme.secondaryColor],
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                ),
                borderRadius: BorderRadius.circular(16),
              ),
              child: Column(
                children: [
                  const Icon(
                    Icons.confirmation_number,
                    color: Colors.white,
                    size: 48,
                  ),
                  const SizedBox(height: 12),
                  Text(
                    ticket['id'] ?? '',
                    style: const TextStyle(
                      color: Colors.white,
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const SizedBox(height: 8),
                  const Text(
                    'BOLETO VÁLIDO',
                    style: TextStyle(
                      color: Colors.white70,
                      fontSize: 12,
                      letterSpacing: 1.2,
                    ),
                  ),
                ],
              ),
            ),

            const SizedBox(height: 24),

            // Información del viaje
            _buildInfoCard('Información del Viaje', [
              _buildInfoRow('Origen', ticket['origen'] ?? ''),
              _buildInfoRow('Destino', ticket['destino'] ?? ''),
              _buildInfoRow('Fecha', _formatDate(ticket['fechaViaje'] ?? '')),
              _buildInfoRow('Empresa', ticket['empresa'] ?? ''),
            ]),

            const SizedBox(height: 16),

            // Información del pasajero
            _buildInfoCard('Información del Pasajero', [
              _buildInfoRow('Pasajeros', '${ticket['cantidadPasajeros'] ?? 1}'),
              if (ticket['pasajeros'] != null && ticket['pasajeros'].isNotEmpty)
                ...List.generate((ticket['pasajeros'] as List).length, (index) {
                  final pasajero = ticket['pasajeros'][index];
                  return _buildInfoRow(
                    'Pasajero ${index + 1}',
                    pasajero['nombre'] ?? '',
                  );
                }),
            ]),

            const SizedBox(height: 16),

            // Información del pago
            _buildInfoCard('Información del Pago', [
              _buildInfoRow('Precio Total', 'Bs. ${ticket['precio'] ?? 0}'),
              _buildInfoRow(
                'Fecha de Compra',
                _formatDate(ticket['fechaCompra'] ?? ''),
              ),
              _buildInfoRow('Estado', 'PAGADO'),
            ]),

            const SizedBox(height: 24),

            // Código QR simulado
            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(20),
              decoration: BoxDecoration(
                color: Colors.grey[100],
                borderRadius: BorderRadius.circular(16),
                border: Border.all(color: Colors.grey[300]!),
              ),
              child: Column(
                children: [
                  Container(
                    width: 120,
                    height: 120,
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(8),
                      border: Border.all(color: Colors.grey[400]!),
                    ),
                    child: const Icon(
                      Icons.qr_code,
                      size: 80,
                      color: Colors.grey,
                    ),
                  ),
                  const SizedBox(height: 12),
                  const Text(
                    'Código QR del Boleto',
                    style: TextStyle(fontSize: 14, color: Colors.grey),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildInfoCard(String title, List<Widget> children) {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              title,
              style: const TextStyle(
                fontSize: 16,
                fontWeight: FontWeight.bold,
                color: AppTheme.primaryColor,
              ),
            ),
            const SizedBox(height: 12),
            ...children,
          ],
        ),
      ),
    );
  }

  Widget _buildInfoRow(String label, String value) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 4),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Expanded(
            flex: 2,
            child: Text(
              '$label:',
              style: TextStyle(
                color: Colors.grey[600],
                fontWeight: FontWeight.w500,
              ),
            ),
          ),
          Expanded(
            flex: 3,
            child: Text(
              value,
              style: const TextStyle(fontWeight: FontWeight.w500),
            ),
          ),
        ],
      ),
    );
  }

  String _formatDate(String dateString) {
    if (dateString.isEmpty) return '';

    try {
      final date = DateTime.parse(dateString);
      return '${date.day.toString().padLeft(2, '0')}/${date.month.toString().padLeft(2, '0')}/${date.year}';
    } catch (e) {
      return dateString;
    }
  }
}
