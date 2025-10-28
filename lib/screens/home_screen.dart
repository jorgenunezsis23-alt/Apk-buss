import 'package:flutter/material.dart';
import '../theme/app_theme.dart';
import '../utils/constants.dart';
import '../services/auth_service.dart';
import 'search_results_screen.dart';
import 'ticket_summary_screen.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  int _currentIndex = 0;
  String? _origenSeleccionado;
  String? _destinoSeleccionado;
  DateTime? _fechaViaje;
  int _cantidadPasajeros = 1;
  bool _esIdaYVuelta = false;

  final PageController _pageController = PageController();

  @override
  void dispose() {
    _pageController.dispose();
    super.dispose();
  }

  void _onTabTapped(int index) {
    setState(() => _currentIndex = index);
    _pageController.animateToPage(
      index,
      duration: const Duration(milliseconds: 300),
      curve: Curves.easeInOut,
    );
  }

  void _buscarViajes() {
    if (_origenSeleccionado == null || _destinoSeleccionado == null) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Por favor selecciona origen y destino'),
          backgroundColor: AppTheme.errorColor,
        ),
      );
      return;
    }

    if (_origenSeleccionado == _destinoSeleccionado) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('El origen y destino no pueden ser iguales'),
          backgroundColor: AppTheme.errorColor,
        ),
      );
      return;
    }

    if (_fechaViaje == null) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Por favor selecciona una fecha'),
          backgroundColor: AppTheme.errorColor,
        ),
      );
      return;
    }

    // Navegar a pantalla de resultados
    Navigator.of(context).push(
      MaterialPageRoute(
        builder: (_) => SearchResultsScreen(
          origen: _origenSeleccionado!,
          destino: _destinoSeleccionado!,
          fechaViaje: _fechaViaje!,
          cantidadPasajeros: _cantidadPasajeros,
          esIdaYVuelta: _esIdaYVuelta,
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text(AppConstants.appName),
        automaticallyImplyLeading: false,
      ),
      body: PageView(
        controller: _pageController,
        onPageChanged: (index) => setState(() => _currentIndex = index),
        children: [_buildHomeTab(), _buildTicketsTab(), _buildProfileTab()],
      ),
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: _currentIndex,
        onTap: _onTabTapped,
        type: BottomNavigationBarType.fixed,
        selectedItemColor: AppTheme.primaryColor,
        unselectedItemColor: Colors.grey,
        items: const [
          BottomNavigationBarItem(
            icon: Icon(Icons.home_outlined),
            activeIcon: Icon(Icons.home),
            label: 'Inicio',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.confirmation_number_outlined),
            activeIcon: Icon(Icons.confirmation_number),
            label: 'Mis Boletos',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.person_outline),
            activeIcon: Icon(Icons.person),
            label: 'Perfil',
          ),
        ],
      ),
    );
  }

  Widget _buildHomeTab() {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(16.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Tarjeta de búsqueda principal
          Card(
            elevation: 4,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(16),
            ),
            child: Padding(
              padding: const EdgeInsets.all(20.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'Buscar viajes',
                    style: Theme.of(context).textTheme.headlineSmall?.copyWith(
                      fontWeight: FontWeight.bold,
                      color: AppTheme.primaryColor,
                    ),
                  ),
                  const SizedBox(height: 20),

                  // Selector de origen
                  DropdownButtonFormField<String>(
                    value: _origenSeleccionado,
                    decoration: const InputDecoration(
                      labelText: 'Origen',
                      prefixIcon: Icon(Icons.location_on_outlined),
                    ),
                    items: AppConstants.departamentos.map((ciudad) {
                      return DropdownMenuItem(
                        value: ciudad,
                        child: Text(ciudad),
                      );
                    }).toList(),
                    onChanged: (value) =>
                        setState(() => _origenSeleccionado = value),
                  ),

                  const SizedBox(height: 8),

                  // Botón de intercambio
                  Center(
                    child: IconButton(
                      onPressed: () {
                        setState(() {
                          final temp = _origenSeleccionado;
                          _origenSeleccionado = _destinoSeleccionado;
                          _destinoSeleccionado = temp;
                        });
                      },
                      icon: const Icon(
                        Icons.swap_vert,
                        color: AppTheme.primaryColor,
                      ),
                      tooltip: 'Intercambiar origen y destino',
                    ),
                  ),

                  const SizedBox(height: 8),

                  // Selector de destino
                  DropdownButtonFormField<String>(
                    value: _destinoSeleccionado,
                    decoration: const InputDecoration(
                      labelText: 'Destino',
                      prefixIcon: Icon(Icons.location_on),
                    ),
                    items: AppConstants.departamentos.map((ciudad) {
                      return DropdownMenuItem(
                        value: ciudad,
                        child: Text(ciudad),
                      );
                    }).toList(),
                    onChanged: (value) =>
                        setState(() => _destinoSeleccionado = value),
                  ),

                  const SizedBox(height: 16),

                  // Selector de fecha
                  InkWell(
                    onTap: () async {
                      final fecha = await showDatePicker(
                        context: context,
                        initialDate: DateTime.now(),
                        firstDate: DateTime.now(),
                        lastDate: DateTime.now().add(const Duration(days: 90)),
                      );
                      if (fecha != null) {
                        setState(() => _fechaViaje = fecha);
                      }
                    },
                    child: InputDecorator(
                      decoration: const InputDecoration(
                        labelText: 'Fecha de viaje',
                        prefixIcon: Icon(Icons.calendar_today_outlined),
                      ),
                      child: Text(
                        _fechaViaje?.toString().split(' ')[0] ??
                            'Seleccionar fecha',
                        style: _fechaViaje == null
                            ? TextStyle(color: Colors.grey[600])
                            : null,
                      ),
                    ),
                  ),

                  const SizedBox(height: 16),

                  // Cantidad de pasajeros
                  Row(
                    children: [
                      Expanded(
                        child: InputDecorator(
                          decoration: const InputDecoration(
                            labelText: 'Pasajeros',
                            prefixIcon: Icon(Icons.people_outline),
                          ),
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              Text(
                                '$_cantidadPasajeros pasajero${_cantidadPasajeros > 1 ? 's' : ''}',
                              ),
                              Row(
                                mainAxisSize: MainAxisSize.min,
                                children: [
                                  IconButton(
                                    onPressed: _cantidadPasajeros > 1
                                        ? () => setState(
                                            () => _cantidadPasajeros--,
                                          )
                                        : null,
                                    icon: const Icon(
                                      Icons.remove_circle_outline,
                                    ),
                                    iconSize: 20,
                                  ),
                                  IconButton(
                                    onPressed: _cantidadPasajeros < 40
                                        ? () => setState(
                                            () => _cantidadPasajeros++,
                                          )
                                        : null,
                                    icon: const Icon(Icons.add_circle_outline),
                                    iconSize: 20,
                                  ),
                                ],
                              ),
                            ],
                          ),
                        ),
                      ),
                    ],
                  ),

                  const SizedBox(height: 16),

                  // Checkbox ida y vuelta
                  CheckboxListTile(
                    title: const Text('Viaje de ida y vuelta'),
                    subtitle: const Text('Incluir fecha de regreso'),
                    value: _esIdaYVuelta,
                    onChanged: (value) =>
                        setState(() => _esIdaYVuelta = value ?? false),
                    activeColor: AppTheme.primaryColor,
                    contentPadding: EdgeInsets.zero,
                  ),

                  const SizedBox(height: 16),

                  // Botón de búsqueda
                  SizedBox(
                    width: double.infinity,
                    child: ElevatedButton(
                      onPressed: _buscarViajes,
                      child: const Text('Buscar Boletos'),
                    ),
                  ),
                ],
              ),
            ),
          ),

          const SizedBox(height: 24),

          // Sección de rutas populares (solo después de 3 compras)
          FutureBuilder<List<String>>(
            future: AuthService.getPopularRoutes(),
            builder: (context, snapshot) {
              final popularRoutes = snapshot.data ?? [];

              if (popularRoutes.isEmpty) {
                return const SizedBox.shrink(); // No mostrar nada
              }

              return Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'Tus rutas frecuentes',
                    style: Theme.of(context).textTheme.titleLarge?.copyWith(
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const SizedBox(height: 12),
                  ...popularRoutes.map(
                    (route) => _buildPopularRouteCard(route),
                  ),
                ],
              );
            },
          ),
        ],
      ),
    );
  }

  Widget _buildTicketsTab() {
    return FutureBuilder<List<Map<String, dynamic>>>(
      future: AuthService.getUserTickets(),
      builder: (context, snapshot) {
        if (snapshot.connectionState == ConnectionState.waiting) {
          return const Center(child: CircularProgressIndicator());
        }

        final tickets = snapshot.data ?? [];

        if (tickets.isEmpty) {
          return const Center(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Icon(
                  Icons.confirmation_number_outlined,
                  size: 64,
                  color: Colors.grey,
                ),
                SizedBox(height: 16),
                Text(
                  'No tienes boletos',
                  style: TextStyle(fontSize: 18, color: Colors.grey),
                ),
                SizedBox(height: 8),
                Text(
                  'Compra tu primer boleto para verlo aquí',
                  style: TextStyle(color: Colors.grey),
                ),
              ],
            ),
          );
        }

        return ListView.builder(
          padding: const EdgeInsets.all(16),
          itemCount: tickets.length,
          itemBuilder: (context, index) {
            final ticket = tickets[index];
            return Card(
              margin: const EdgeInsets.only(bottom: 12),
              child: ListTile(
                leading: Container(
                  width: 50,
                  height: 50,
                  decoration: BoxDecoration(
                    color: AppTheme.primaryColor,
                    borderRadius: BorderRadius.circular(8),
                  ),
                  child: const Icon(
                    Icons.confirmation_number,
                    color: Colors.white,
                  ),
                ),
                title: Text(
                  '${ticket['origen']} → ${ticket['destino']}',
                  style: const TextStyle(fontWeight: FontWeight.bold),
                ),
                subtitle: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text('Fecha: ${ticket['fechaViaje']}'),
                    Text('Empresa: ${ticket['empresa']}'),
                    Text('Precio: Bs. ${ticket['precio']}'),
                  ],
                ),
                trailing: Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 8,
                    vertical: 4,
                  ),
                  decoration: BoxDecoration(
                    color: AppTheme.secondaryColor,
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: const Text(
                    'Activo',
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 12,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
                onTap: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (context) => TicketSummaryScreen(ticket: ticket),
                    ),
                  );
                },
              ),
            );
          },
        );
      },
    );
  }

  Widget _buildPopularRouteCard(String route) {
    // El route viene en formato "origen-destino"
    final parts = route.split('-');
    if (parts.length != 2) return const SizedBox.shrink();

    final origen = parts[0];
    final destino = parts[1];

    return Card(
      margin: const EdgeInsets.symmetric(vertical: 6),
      child: ListTile(
        leading: Container(
          width: 40,
          height: 40,
          decoration: BoxDecoration(
            color: AppTheme.primaryColor,
            borderRadius: BorderRadius.circular(8),
          ),
          child: const Icon(Icons.route, color: Colors.white, size: 20),
        ),
        title: Text(
          '$origen → $destino',
          style: const TextStyle(fontWeight: FontWeight.bold),
        ),
        subtitle: const Text('Ruta frecuente'),
        trailing: ElevatedButton(
          onPressed: () {
            // Llenar automáticamente el formulario de búsqueda
            setState(() {
              _origenSeleccionado = origen;
              _destinoSeleccionado = destino;
              _currentIndex = 0; // Ir al tab de inicio
            });
            _pageController.animateToPage(
              0,
              duration: const Duration(milliseconds: 300),
              curve: Curves.easeInOut,
            );
          },
          style: ElevatedButton.styleFrom(
            backgroundColor: AppTheme.secondaryColor,
            foregroundColor: Colors.white,
            padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
          ),
          child: const Text('Buscar'),
        ),
      ),
    );
  }

  Widget _buildProfileTab() {
    return FutureBuilder<Map<String, dynamic>?>(
      future: AuthService.getCurrentUser(),
      builder: (context, snapshot) {
        final user = snapshot.data;

        return SingleChildScrollView(
          padding: const EdgeInsets.all(16.0),
          child: Column(
            children: [
              const SizedBox(height: 20),

              // Avatar del usuario
              const CircleAvatar(
                radius: 50,
                backgroundColor: AppTheme.primaryColor,
                child: Icon(Icons.person, size: 60, color: Colors.white),
              ),

              const SizedBox(height: 16),

              Text(
                user?['nombre'] ?? 'Usuario',
                style: const TextStyle(
                  fontSize: 24,
                  fontWeight: FontWeight.bold,
                ),
              ),

              const SizedBox(height: 8),

              Text(
                user?['correo'] ?? 'correo@ejemplo.com',
                style: TextStyle(fontSize: 16, color: Colors.grey[600]),
              ),

              const SizedBox(height: 32),

              // Opciones del perfil
              _buildProfileOption(
                icon: Icons.edit_outlined,
                title: 'Editar perfil',
                onTap: () {
                  ScaffoldMessenger.of(context).showSnackBar(
                    const SnackBar(
                      content: Text('Función disponible próximamente'),
                      backgroundColor: AppTheme.primaryColor,
                    ),
                  );
                },
              ),

              _buildProfileOption(
                icon: Icons.history,
                title: 'Historial de viajes',
                onTap: () {
                  setState(() => _currentIndex = 1); // Ir al tab de boletos
                  _pageController.animateToPage(
                    1,
                    duration: const Duration(milliseconds: 300),
                    curve: Curves.easeInOut,
                  );
                },
              ),

              _buildProfileOption(
                icon: Icons.notifications_outlined,
                title: 'Notificaciones',
                onTap: () => _showNotificationSettings(context),
              ),

              _buildProfileOption(
                icon: Icons.logout,
                title: 'Cerrar sesión',
                onTap: () => _showLogoutDialog(context),
                isDestructive: true,
              ),
            ],
          ),
        );
      },
    );
  }

  void _showNotificationSettings(BuildContext context) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Configurar Notificaciones'),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            const Text('Recibir notificaciones para:'),
            const SizedBox(height: 16),
            CheckboxListTile(
              title: const Text('Recordatorio del día de viaje (00:00)'),
              subtitle: const Text(
                'Se enviará a las 00:00 del día de tu viaje',
              ),
              value: true,
              onChanged: (value) {},
              activeColor: AppTheme.primaryColor,
            ),
            CheckboxListTile(
              title: const Text('Recordatorio 1 hora antes'),
              subtitle: const Text('Se enviará 1 hora antes de tu viaje'),
              value: true,
              onChanged: (value) {},
              activeColor: AppTheme.primaryColor,
            ),
          ],
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Cancelar'),
          ),
          ElevatedButton(
            onPressed: () {
              Navigator.pop(context);
              ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(
                  content: Text('Notificaciones configuradas correctamente'),
                  backgroundColor: AppTheme.secondaryColor,
                ),
              );
            },
            child: const Text('Guardar'),
          ),
        ],
      ),
    );
  }

  void _showLogoutDialog(BuildContext context) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Cerrar Sesión'),
        content: const Text('¿Estás seguro de que quieres cerrar sesión?'),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Cancelar'),
          ),
          ElevatedButton(
            style: ElevatedButton.styleFrom(
              backgroundColor: AppTheme.errorColor,
            ),
            onPressed: () async {
              Navigator.pop(context);
              // Aquí podrías limpiar datos de sesión si es necesario
              Navigator.of(context).pushReplacementNamed('/login');
            },
            child: const Text('Cerrar Sesión'),
          ),
        ],
      ),
    );
  }

  Widget _buildProfileOption({
    required IconData icon,
    required String title,
    required VoidCallback onTap,
    bool isDestructive = false,
  }) {
    return Card(
      margin: const EdgeInsets.symmetric(vertical: 4),
      child: ListTile(
        leading: Icon(
          icon,
          color: isDestructive ? AppTheme.errorColor : AppTheme.primaryColor,
        ),
        title: Text(
          title,
          style: TextStyle(color: isDestructive ? AppTheme.errorColor : null),
        ),
        trailing: const Icon(Icons.chevron_right),
        onTap: onTap,
      ),
    );
  }
}
