import 'dart:convert';
import 'package:shared_preferences/shared_preferences.dart';

class AuthService {
  static const String _usersKey = 'registered_users';
  static const String _currentUserKey = 'current_user';
  static const String _ticketsKey = 'user_tickets';
  static const String _routeCountKey = 'route_count';

  // Registrar usuario
  static Future<bool> registerUser({
    required String nombre,
    required String correo,
    required String password,
  }) async {
    try {
      final prefs = await SharedPreferences.getInstance();

      // Obtener usuarios existentes
      final usersJson = prefs.getString(_usersKey) ?? '[]';
      final List<dynamic> users = json.decode(usersJson);

      // Verificar si el correo ya existe
      for (var user in users) {
        if (user['correo'] == correo) {
          return false; // Usuario ya existe
        }
      }

      // Agregar nuevo usuario
      users.add({
        'id': DateTime.now().millisecondsSinceEpoch.toString(),
        'nombre': nombre,
        'correo': correo,
        'password': password,
        'fechaRegistro': DateTime.now().toIso8601String(),
      });

      // Guardar usuarios actualizados
      await prefs.setString(_usersKey, json.encode(users));
      return true;
    } catch (e) {
      return false;
    }
  }

  // Login usuario
  static Future<Map<String, dynamic>?> loginUser({
    required String correo,
    required String password,
  }) async {
    try {
      final prefs = await SharedPreferences.getInstance();

      // Obtener usuarios registrados
      final usersJson = prefs.getString(_usersKey) ?? '[]';
      final List<dynamic> users = json.decode(usersJson);

      // Buscar usuario con credenciales correctas
      for (var user in users) {
        if (user['correo'] == correo && user['password'] == password) {
          // Guardar usuario actual
          await prefs.setString(_currentUserKey, json.encode(user));
          return Map<String, dynamic>.from(user);
        }
      }

      return null; // Credenciales incorrectas
    } catch (e) {
      return null;
    }
  }

  // Obtener usuario actual
  static Future<Map<String, dynamic>?> getCurrentUser() async {
    try {
      final prefs = await SharedPreferences.getInstance();
      final userJson = prefs.getString(_currentUserKey);

      if (userJson != null) {
        return Map<String, dynamic>.from(json.decode(userJson));
      }

      return null;
    } catch (e) {
      return null;
    }
  }

  // Cerrar sesión
  static Future<void> logout() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.remove(_currentUserKey);
  }

  // Guardar boleto
  static Future<void> saveTicket(Map<String, dynamic> ticket) async {
    try {
      final prefs = await SharedPreferences.getInstance();
      final user = await getCurrentUser();

      if (user != null) {
        final ticketsKey = '${_ticketsKey}_${user['id']}';
        final ticketsJson = prefs.getString(ticketsKey) ?? '[]';
        final List<dynamic> tickets = json.decode(ticketsJson);

        tickets.add(ticket);
        await prefs.setString(ticketsKey, json.encode(tickets));

        // Incrementar contador de ruta
        await _incrementRouteCount('${ticket['origen']}-${ticket['destino']}');
      }
    } catch (e) {
      print('Error guardando boleto: $e');
    }
  }

  // Obtener boletos del usuario
  static Future<List<Map<String, dynamic>>> getUserTickets() async {
    try {
      final prefs = await SharedPreferences.getInstance();
      final user = await getCurrentUser();

      if (user != null) {
        final ticketsKey = '${_ticketsKey}_${user['id']}';
        final ticketsJson = prefs.getString(ticketsKey) ?? '[]';
        final List<dynamic> tickets = json.decode(ticketsJson);

        return tickets.map((t) => Map<String, dynamic>.from(t)).toList();
      }

      return [];
    } catch (e) {
      return [];
    }
  }

  // Incrementar contador de ruta
  static Future<void> _incrementRouteCount(String ruta) async {
    try {
      final prefs = await SharedPreferences.getInstance();
      final user = await getCurrentUser();

      if (user != null) {
        final countKey = '${_routeCountKey}_${user['id']}_$ruta';
        final currentCount = prefs.getInt(countKey) ?? 0;
        await prefs.setInt(countKey, currentCount + 1);
      }
    } catch (e) {
      print('Error incrementando contador: $e');
    }
  }

  // Obtener contador de ruta
  static Future<int> getRouteCount(String ruta) async {
    try {
      final prefs = await SharedPreferences.getInstance();
      final user = await getCurrentUser();

      if (user != null) {
        final countKey = '${_routeCountKey}_${user['id']}_$ruta';
        return prefs.getInt(countKey) ?? 0;
      }

      return 0;
    } catch (e) {
      return 0;
    }
  }

  // Obtener rutas populares (con 3 o más viajes)
  static Future<List<String>> getPopularRoutes() async {
    try {
      final prefs = await SharedPreferences.getInstance();
      final user = await getCurrentUser();

      if (user == null) return [];

      final allKeys = prefs.getKeys();
      final popularRoutes = <String>[];

      for (String key in allKeys) {
        if (key.startsWith('${_routeCountKey}_${user['id']}_')) {
          final count = prefs.getInt(key) ?? 0;
          if (count >= 3) {
            final route = key.split('_').last;
            popularRoutes.add(route);
          }
        }
      }

      return popularRoutes;
    } catch (e) {
      return [];
    }
  }
}
