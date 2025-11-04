# 🚌 Terminal Buses - Cocha Buss

Sistema de reserva y compra de boletos de autobús para terminales terrestres de Bolivia.

## 📋 Descripción

Aplicación móvil Flutter para la gestión de viajes en autobús entre diferentes ciudades de Bolivia. Permite a los usuarios buscar rutas, comparar precios, reservar asientos y comprar boletos de manera digital.

## 🏗️ Arquitectura del Proyecto

### Estructura de Carpetas

```
lib/
├── main.dart                    # Punto de entrada de la aplicación
├── data/                        # Repositorios y fuentes de datos
│   ├── empresas_repository.dart
│   └── tiempos_viaje_repository.dart
├── models/                      # Modelos de datos
│   ├── user.dart
│   └── viaje.dart
├── screens/                     # Pantallas de la aplicación
│   ├── home_screen.dart
│   ├── login_screen.dart
│   ├── login_screen_refactored.dart  # ✅ Versión mejorada con buenas prácticas
│   ├── register_screen.dart
│   ├── search_results_screen.dart
│   ├── passenger_details_screen.dart
│   ├── payment_screen.dart
│   ├── ticket_detail_screen.dart
│   └── ticket_summary_screen.dart
├── services/                    # Servicios y lógica de negocio
│   └── auth_service.dart
├── theme/                       # 🎨 Estilos y temas (SEPARACIÓN CSS)
│   ├── app_theme.dart          # Tema principal de la app
│   ├── text_styles.dart        # ✅ NUEVO: Estilos de texto centralizados
│   └── app_decorations.dart    # ✅ NUEVO: Decoraciones reutilizables
├── utils/                       # Utilidades
│   ├── constants.dart          # Constantes de la aplicación
│   ├── ui_constants.dart       # ✅ NUEVO: Constantes de UI (espaciados, tamaños)
│   └── validators.dart         # Validadores de formularios
└── widgets/                     # 🧩 Widgets reutilizables
    ├── custom_button.dart      # ✅ NUEVO: Botón personalizado
    ├── custom_text_field.dart  # ✅ NUEVO: TextField personalizado
    ├── custom_card.dart        # ✅ NUEVO: Cards reutilizables
    └── common_widgets.dart     # ✅ NUEVO: Widgets comunes (Loading, Empty, Error)
```

## ✨ Mejores Prácticas Implementadas

### 1. 🎨 Separación de Estilos (Similar a CSS)

**Antes (❌ Malo):**
\`\`\`dart
Text(
  'Título',
  style: TextStyle(
    fontSize: 24,
    fontWeight: FontWeight.bold,
    color: Color(0xFF2E7D32),
  ),
)
\`\`\`

**Después (✅ Bueno):**
\`\`\`dart
Text('Título', style: AppTextStyles.heading2)
\`\`\`

### 2. 🧩 Widgets Reutilizables

**Antes (❌ Malo):**
\`\`\`dart
ElevatedButton(
  onPressed: _login,
  style: ElevatedButton.styleFrom(
    backgroundColor: primaryColor,
    padding: EdgeInsets.symmetric(horizontal: 32, vertical: 16),
    // ... más configuración
  ),
  child: Text('Login'),
)
\`\`\`

**Después (✅ Bueno):**
\`\`\`dart
CustomButton(
  text: 'Login',
  onPressed: _login,
  isFullWidth: true,
  icon: Icons.login,
)
\`\`\`

### 3. 📏 Constantes de UI

**Antes (❌ Malo):**
\`\`\`dart
Padding(
  padding: EdgeInsets.all(16.0),
  child: SizedBox(height: 24),
)
\`\`\`

**Después (✅ Bueno):**
\`\`\`dart
Padding(
  padding: UIConstants.paddingMD,
  child: UIConstants.verticalSpaceXL,
)
\`\`\`

### 4. 🗂️ Separación de Datos

**Antes (❌ Malo):**
\`\`\`dart
// Datos hardcodeados en la pantalla
final empresas = {
  'Trans Copacabana': {
    'rutas': 'La Paz-Cochabamba',
    // ...
  }
};
\`\`\`

**Después (✅ Bueno):**
\`\`\`dart
// En data/empresas_repository.dart
final empresa = EmpresasRepository.getEmpresa('Trans Copacabana');
\`\`\`

## 🎯 Convenciones de Código

### Nomenclatura

- **Archivos**: `snake_case` (ej: `login_screen.dart`)
- **Clases**: `PascalCase` (ej: `LoginScreen`)
- **Variables**: `camelCase` (ej: `emailController`)
- **Constantes**: `camelCase` con `static const` (ej: `static const primaryColor`)
- **Privados**: Prefijo `_` (ej: `_login()`, `_isLoading`)

### Organización de Imports

\`\`\`dart
// 1. Paquetes de Dart/Flutter
import 'package:flutter/material.dart';

// 2. Paquetes de terceros
import 'package:shared_preferences/shared_preferences.dart';

// 3. Archivos locales (agrupados por tipo)
import '../theme/app_theme.dart';
import '../theme/text_styles.dart';
import '../widgets/custom_button.dart';
import '../services/auth_service.dart';
\`\`\`

### Widgets

- **StatelessWidget**: Para UI que no cambia
- **StatefulWidget**: Para UI con estado mutable
- Extraer sub-widgets a métodos privados (`_buildHeader()`)
- Crear widgets reutilizables en `lib/widgets/`

## 🚀 Cómo Usar los Nuevos Componentes

### CustomButton

\`\`\`dart
// Botón primario
CustomButton(
  text: 'Iniciar Sesión',
  onPressed: () {},
  isFullWidth: true,
  icon: Icons.login,
)

// Botón con loading
CustomButton(
  text: 'Guardar',
  onPressed: () {},
  isLoading: true,
)

// Botón secundario
CustomButton(
  text: 'Cancelar',
  type: ButtonType.secondary,
  onPressed: () {},
)

// Botón outlined
CustomButton(
  text: 'Ver más',
  type: ButtonType.outlined,
  onPressed: () {},
)
\`\`\`

### CustomTextField

\`\`\`dart
// TextField con icono
CustomIconTextField(
  labelText: 'Correo electrónico',
  icon: Icons.email_outlined,
  controller: _emailController,
  validator: ValidationUtils.validateEmail,
)

// TextField de contraseña
PasswordTextField(
  controller: _passwordController,
  validator: ValidationUtils.validatePassword,
)
\`\`\`

### CustomCard

\`\`\`dart
// Card básico
CustomCard(
  child: Text('Contenido'),
  padding: UIConstants.paddingMD,
)

// Card con elevación
ElevatedCard(
  child: Column(children: [...]),
  onTap: () {},
)

// Card con gradiente
GradientCard(
  child: Text('Card con gradiente'),
)
\`\`\`

### Estilos de Texto

\`\`\`dart
Text('Título Principal', style: AppTextStyles.heading1)
Text('Título Secundario', style: AppTextStyles.heading2)
Text('Texto normal', style: AppTextStyles.bodyMedium)
Text('Precio', style: AppTextStyles.price)
Text('Subtítulo', style: AppTextStyles.subtitle)
Text('Caption', style: AppTextStyles.caption)
\`\`\`

### Decoraciones

\`\`\`dart
// InputDecoration
TextField(
  decoration: AppDecorations.inputWithIcon(
    labelText: 'Email',
    icon: Icons.email,
  ),
)

// BoxDecoration
Container(
  decoration: AppDecorations.cardDecoration(),
  child: ...,
)

// Gradiente
Container(
  decoration: AppDecorations.primaryGradient(),
  child: ...,
)
\`\`\`

### Constantes de UI

\`\`\`dart
// Espaciados
Padding(padding: UIConstants.paddingMD)
SizedBox(height: UIConstants.spacingLG)
UIConstants.verticalSpaceXL  // SizedBox vertical pre-construido

// Radios
BorderRadius.circular(UIConstants.radiusMD)

// Iconos
Icon(Icons.star, size: UIConstants.iconLG)

// Elevación
elevation: UIConstants.elevationMD
\`\`\`

## 📦 Dependencias

\`\`\`yaml
dependencies:
  flutter:
    sdk: flutter
  cupertino_icons: ^1.0.8
  shared_preferences: ^2.3.2  # Almacenamiento local

dev_dependencies:
  flutter_test:
    sdk: flutter
  flutter_lints: ^5.0.0
\`\`\`

## 🔧 Instalación y Ejecución

1. **Instalar Flutter SDK** (ver instrucciones principales)

2. **Clonar el repositorio**
   \`\`\`bash
   git clone <repository-url>
   cd terminal_buses
   \`\`\`

3. **Instalar dependencias**
   \`\`\`bash
   flutter pub get
   \`\`\`

4. **Ejecutar la aplicación**
   \`\`\`bash
   flutter run
   \`\`\`

5. **Compilar APK**
   \`\`\`bash
   flutter build apk --release
   \`\`\`

## 📱 Funcionalidades

- ✅ Autenticación de usuarios (Login/Registro)
- ✅ Búsqueda de viajes entre ciudades
- ✅ Filtrado y ordenamiento de resultados
- ✅ Información de empresas de transporte
- ✅ Selección de pasajeros
- ✅ Sistema de pago simulado
- ✅ Gestión de boletos
- ✅ Perfil de usuario

## 🎨 Tema y Diseño

- **Colores principales**: Verde (#2E7D32, #4CAF50)
- **Color de acento**: Naranja (#FF9800)
- **Material Design 3**: Componentes modernos
- **Responsive**: Adaptable a diferentes tamaños de pantalla

## 🛠️ Próximas Mejoras

- [ ] Implementar gestión de estado (Provider/Riverpod/Bloc)
- [ ] Integración con API REST
- [ ] Pasarela de pago real
- [ ] Notificaciones push
- [ ] Modo oscuro
- [ ] Internacionalización (i18n)
- [ ] Testing unitario y de integración
- [ ] CI/CD con GitHub Actions

## 📄 Licencia

Este proyecto es privado y no está disponible para distribución pública.

## 👥 Autor

Desarrollado por el equipo de Cocha Buss

---

**Versión**: 1.0.0  
**Última actualización**: Noviembre 2025
