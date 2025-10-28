# 🚌 Cocha Buss - Aplicación de Boletos de Viaje

Una aplicación móvil desarrollada en Flutter para la compra de boletos de viaje entre departamentos de Bolivia.

## 📱 Características Implementadas

### ✅ Módulo 1: Autenticación
- **Login**: Pantalla de inicio de sesión con validaciones
  - Campo de correo electrónico con validación de formato
  - Campo de contraseña con visibilidad toggle
  - Validaciones en tiempo real
  - Botón de "¿Olvidaste tu contraseña?" (preparado para implementar)

- **Registro**: Pantalla de registro de usuarios
  - Nombre completo (mínimo 2, máximo 50 caracteres)
  - Correo electrónico con validación de formato
  - Contraseña (mínimo 6, máximo 20 caracteres)
  - Confirmación de contraseña
  - Checkbox de términos y condiciones
  - Validaciones completas

### ✅ Módulo 2: Pantalla Principal (Home)
- **Búsqueda de viajes**:
  - Selector de origen (9 departamentos de Bolivia)
  - Selector de destino
  - Selector de fecha
  - Botón de búsqueda con validaciones
  
- **Viajes populares**: Listado con viajes de ejemplo
- **Navegación por pestañas**: Home, Mis Boletos, Perfil
- **Perfil de usuario**: Opciones básicas implementadas

## 🏗️ Arquitectura del Proyecto

```
lib/
├── main.dart                 # Punto de entrada de la aplicación
├── models/                   # Modelos de datos
│   ├── user.dart            # Modelo de usuario
│   └── viaje.dart           # Modelos de viaje y boleto
├── screens/                  # Pantallas principales
│   ├── login_screen.dart    # Pantalla de login
│   ├── register_screen.dart # Pantalla de registro
│   └── home_screen.dart     # Pantalla principal
├── widgets/                  # Widgets reutilizables (por implementar)
├── services/                 # Servicios de API (por implementar)
├── utils/                    # Utilidades
│   ├── constants.dart       # Constantes de la aplicación
│   └── validators.dart      # Funciones de validación
└── theme/                    # Tema de la aplicación
    └── app_theme.dart       # Definición del tema
```

## 🎨 Diseño y UI/UX

### Colores del Tema
- **Color primario**: Verde oscuro (#2E7D32) - Representa confianza y naturaleza
- **Color secundario**: Verde claro (#4CAF50) - Para elementos de éxito
- **Color de acento**: Naranja (#FF9800) - Para llamadas a la acción
- **Color de error**: Rojo (#D32F2F) - Para errores y validaciones

### Características de Diseño
- Diseño Material 3 moderno
- Campos de entrada con esquinas redondeadas
- Iconos intuitivos para cada función
- Tema de colores coherente en toda la aplicación
- Tipografía legible y profesional

## 📋 Funcionalidades por Implementar

### 🔄 Próximas Características (Sugerencias)

#### 1. **Búsqueda y Selección de Viajes**
```dart
// Pantalla de resultados de búsqueda
class SearchResultsScreen extends StatelessWidget {
  // Lista de viajes filtrados por origen, destino y fecha
  // Ordenamiento por precio, horario, duración
  // Filtros por empresa, tipo de autobús
}
```

#### 2. **Selección de Asientos**
```dart
// Widget de mapa de asientos
class SeatMapWidget extends StatefulWidget {
  // Representación visual del autobús
  // Asientos disponibles, ocupados, seleccionados
  // Diferentes precios por ubicación (ventana, pasillo)
}
```

#### 3. **Proceso de Pago**
```dart
// Integración con pasarelas de pago
class PaymentScreen extends StatelessWidget {
  // QR de pago (Tigo Money, BCP, etc.)
  // Tarjetas de crédito/débito
  // Resumen de compra
}
```

#### 4. **Gestión de Boletos**
```dart
// Mis boletos con códigos QR
class TicketDetailScreen extends StatelessWidget {
  // Código QR para validación
  // Información completa del viaje
  // Cancelación de boletos
  // Historial de viajes
}
```

#### 5. **Características Adicionales**
- **Notificaciones push**: Recordatorios de viaje, ofertas
- **Mapa de rutas**: Visualización de la ruta del viaje
- **Chat de soporte**: Asistencia al cliente
- **Programa de lealtad**: Puntos y descuentos
- **Compartir viaje**: Enviar detalles por WhatsApp/email

## 🔧 Backend y Servicios (Sugerencias)

### API Endpoints Sugeridos
```
POST /auth/login          # Autenticación
POST /auth/register       # Registro de usuarios
GET  /viajes/buscar       # Búsqueda de viajes
POST /boletos/comprar     # Compra de boletos
GET  /boletos/usuario     # Boletos del usuario
POST /pagos/procesar      # Procesamiento de pagos
```

### Base de Datos Sugerida
```sql
-- Tabla de usuarios
CREATE TABLE usuarios (
  id VARCHAR PRIMARY KEY,
  nombre VARCHAR(100),
  correo VARCHAR(100) UNIQUE,
  password_hash VARCHAR(255),
  telefono VARCHAR(15),
  fecha_registro TIMESTAMP
);

-- Tabla de viajes
CREATE TABLE viajes (
  id VARCHAR PRIMARY KEY,
  origen VARCHAR(50),
  destino VARCHAR(50),
  fecha_salida TIMESTAMP,
  fecha_llegada TIMESTAMP,
  precio DECIMAL(10,2),
  asientos_totales INTEGER,
  asientos_disponibles INTEGER,
  empresa VARCHAR(100),
  tipo_autobus VARCHAR(50)
);

-- Tabla de boletos
CREATE TABLE boletos (
  id VARCHAR PRIMARY KEY,
  usuario_id VARCHAR REFERENCES usuarios(id),
  viaje_id VARCHAR REFERENCES viajes(id),
  numero_asiento INTEGER,
  precio_total DECIMAL(10,2),
  fecha_compra TIMESTAMP,
  estado VARCHAR(20),
  codigo_qr VARCHAR(255)
);
```

## 🚀 Cómo Ejecutar el Proyecto

1. **Instalar Flutter**:
   ```bash
   # Verificar instalación
   flutter --version
   ```

2. **Clonar y configurar**:
   ```bash
   cd "d:\\apk buss\\terminal_buses"
   flutter pub get
   ```

3. **Ejecutar**:
   ```bash
   flutter run
   # Seleccionar dispositivo (Windows, Android, iOS)
   ```

## 📱 Plataformas Soportadas
- ✅ **Android**: Configuración completa
- ✅ **iOS**: Configuración completa  
- ✅ **Windows**: Configuración completa
- ✅ **Web**: Configuración completa
- ✅ **macOS**: Configuración completa
- ✅ **Linux**: Configuración completa

## 🎯 Flujo de Usuario Completo (Sugerencia)

### 1. **Onboarding**
- Splash screen con logo de Cocha Buss
- Introducción con slides sobre las características

### 2. **Autenticación**
- Login/Registro ✅ (Implementado)
- Recuperación de contraseña
- Verificación de email

### 3. **Búsqueda de Viajes**
- Pantalla principal ✅ (Implementado)
- Filtros avanzados
- Resultados ordenables

### 4. **Reserva**
- Selección de asientos
- Información del pasajero
- Resumen de compra

### 5. **Pago**
- Múltiples métodos de pago
- Confirmación segura
- Recibo digital

### 6. **Gestión**
- Mis boletos con QR
- Notificaciones
- Soporte al cliente

## 🛠️ Tecnologías Utilizadas
- **Flutter 3.35.5**: Framework principal
- **Dart 3.9.2**: Lenguaje de programación
- **Material Design 3**: Sistema de diseño
- **Cupertino Icons**: Iconografía

## 📞 Próximos Pasos Sugeridos

### Corto Plazo (1-2 semanas)
1. Implementar navegación completa entre pantallas
2. Crear pantalla de resultados de búsqueda
3. Diseñar y implementar selección de asientos
4. Configurar base de datos local (SQLite)

### Mediano Plazo (1 mes)
1. Integrar API backend
2. Implementar sistema de pagos
3. Agregar notificaciones push
4. Crear sistema de códigos QR

### Largo Plazo (2-3 meses)
1. Optimización de performance
2. Testing automatizado
3. Publicación en stores
4. Analytics y métricas

---

**¡Tu aplicación Cocha Buss está lista para ser el próximo éxito en el transporte boliviano! 🇧🇴**
