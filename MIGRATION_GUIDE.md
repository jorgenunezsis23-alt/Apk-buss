# 🔄 Guía de Migración - Actualizar Pantallas Existentes

Esta guía te ayudará a migrar las pantallas existentes para usar los nuevos componentes y estilos.

## 📋 Checklist de Migración

Para cada pantalla que migres, sigue estos pasos:

- [ ] Actualizar imports
- [ ] Reemplazar estilos inline con `AppTextStyles`
- [ ] Reemplazar valores hardcodeados con `UIConstants`
- [ ] Reemplazar widgets nativos con custom widgets
- [ ] Extraer datos hardcodeados a repositorios
- [ ] Probar la pantalla

---

## 1️⃣ Actualizar Imports

### Antes ❌
\`\`\`dart
import 'package:flutter/material.dart';
import '../theme/app_theme.dart';
\`\`\`

### Después ✅
\`\`\`dart
import 'package:flutter/material.dart';
import '../theme/theme.dart';        // Incluye todos los estilos
import '../utils/ui_constants.dart'; // Constantes de UI
import '../widgets/widgets.dart';    // Widgets reutilizables
\`\`\`

---

## 2️⃣ Migrar Estilos de Texto

### Buscar y Reemplazar

| Antes (Buscar) | Después (Reemplazar) |
|----------------|----------------------|
| \`TextStyle(fontSize: 32, fontWeight: FontWeight.bold)\` | \`AppTextStyles.heading1\` |
| \`TextStyle(fontSize: 24, fontWeight: FontWeight.bold)\` | \`AppTextStyles.heading2\` |
| \`TextStyle(fontSize: 20, fontWeight: FontWeight.w600)\` | \`AppTextStyles.heading3\` |
| \`TextStyle(fontSize: 18, fontWeight: FontWeight.w600)\` | \`AppTextStyles.heading4\` |
| \`TextStyle(fontSize: 16)\` | \`AppTextStyles.bodyLarge\` |
| \`TextStyle(fontSize: 14)\` | \`AppTextStyles.bodyMedium\` |
| \`TextStyle(fontSize: 12)\` | \`AppTextStyles.bodySmall\` |

### Ejemplo Práctico

**Antes:**
\`\`\`dart
Text(
  'Bienvenido a Cocha Buss',
  style: TextStyle(
    fontSize: 24,
    fontWeight: FontWeight.bold,
    color: Color(0xFF2E7D32),
  ),
)
\`\`\`

**Después:**
\`\`\`dart
Text(
  'Bienvenido a Cocha Buss',
  style: AppTextStyles.heading2,
)
\`\`\`

---

## 3️⃣ Migrar Espaciados y Padding

### Buscar y Reemplazar

| Antes (Buscar) | Después (Reemplazar) |
|----------------|----------------------|
| \`EdgeInsets.all(4.0)\` | \`EdgeInsets.all(UIConstants.spacingXXS)\` |
| \`EdgeInsets.all(8.0)\` | \`UIConstants.paddingXS\` |
| \`EdgeInsets.all(12.0)\` | \`UIConstants.paddingSM\` |
| \`EdgeInsets.all(16.0)\` | \`UIConstants.paddingMD\` |
| \`EdgeInsets.all(20.0)\` | \`UIConstants.paddingLG\` |
| \`EdgeInsets.all(24.0)\` | \`UIConstants.paddingXL\` |
| \`EdgeInsets.symmetric(horizontal: 16)\` | \`UIConstants.paddingHorizontalMD\` |
| \`EdgeInsets.symmetric(vertical: 16)\` | \`UIConstants.paddingVerticalMD\` |
| \`SizedBox(height: 8)\` | \`UIConstants.verticalSpaceXS\` |
| \`SizedBox(height: 16)\` | \`UIConstants.verticalSpaceMD\` |
| \`SizedBox(height: 24)\` | \`UIConstants.verticalSpaceXL\` |
| \`SizedBox(width: 8)\` | \`UIConstants.horizontalSpaceXS\` |
| \`SizedBox(width: 16)\` | \`UIConstants.horizontalSpaceMD\` |

### Ejemplo Práctico

**Antes:**
\`\`\`dart
Padding(
  padding: const EdgeInsets.all(24.0),
  child: Column(
    children: [
      Text('Título'),
      const SizedBox(height: 16),
      Text('Subtítulo'),
      const SizedBox(height: 24),
      ElevatedButton(...),
    ],
  ),
)
\`\`\`

**Después:**
\`\`\`dart
Padding(
  padding: UIConstants.paddingXL,
  child: Column(
    children: [
      Text('Título'),
      UIConstants.verticalSpaceMD,
      Text('Subtítulo'),
      UIConstants.verticalSpaceXL,
      CustomButton(...),
    ],
  ),
)
\`\`\`

---

## 4️⃣ Migrar Botones

### ElevatedButton → CustomButton

**Antes:**
\`\`\`dart
ElevatedButton(
  onPressed: _isLoading ? null : _handleLogin,
  style: ElevatedButton.styleFrom(
    backgroundColor: AppTheme.primaryColor,
    foregroundColor: Colors.white,
    padding: const EdgeInsets.symmetric(horizontal: 32, vertical: 16),
    shape: RoundedRectangleBorder(
      borderRadius: BorderRadius.circular(12),
    ),
  ),
  child: _isLoading
      ? const SizedBox(
          width: 20,
          height: 20,
          child: CircularProgressIndicator(
            strokeWidth: 2,
            valueColor: AlwaysStoppedAnimation<Color>(Colors.white),
          ),
        )
      : Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            const Icon(Icons.login),
            const SizedBox(width: 8),
            const Text('Iniciar Sesión'),
          ],
        ),
)
\`\`\`

**Después:**
\`\`\`dart
CustomButton(
  text: 'Iniciar Sesión',
  onPressed: _handleLogin,
  isLoading: _isLoading,
  icon: Icons.login,
  isFullWidth: true,
)
\`\`\`

### Tipos de Botones

\`\`\`dart
// Botón primario (verde oscuro)
CustomButton(
  text: 'Confirmar',
  type: ButtonType.primary,
  onPressed: () {},
)

// Botón secundario (verde claro)
CustomButton(
  text: 'Continuar',
  type: ButtonType.secondary,
  onPressed: () {},
)

// Botón outlined
CustomButton(
  text: 'Cancelar',
  type: ButtonType.outlined,
  onPressed: () {},
)

// Botón de texto
CustomButton(
  text: 'Ver más',
  type: ButtonType.text,
  onPressed: () {},
)
\`\`\`

---

## 5️⃣ Migrar TextFields

### TextFormField → CustomTextField

**Antes:**
\`\`\`dart
TextFormField(
  controller: _emailController,
  keyboardType: TextInputType.emailAddress,
  validator: ValidationUtils.validateEmail,
  decoration: const InputDecoration(
    labelText: 'Correo electrónico',
    prefixIcon: Icon(Icons.email_outlined),
    hintText: 'ejemplo@correo.com',
    filled: true,
    fillColor: Colors.grey[100],
    border: OutlineInputBorder(
      borderRadius: BorderRadius.circular(12),
      borderSide: BorderSide.none,
    ),
    // ... más configuración
  ),
)
\`\`\`

**Después:**
\`\`\`dart
CustomIconTextField(
  labelText: 'Correo electrónico',
  icon: Icons.email_outlined,
  hintText: 'ejemplo@correo.com',
  controller: _emailController,
  keyboardType: TextInputType.emailAddress,
  validator: ValidationUtils.validateEmail,
)
\`\`\`

### Campo de Contraseña

**Antes:**
\`\`\`dart
// Necesitas un StatefulWidget con bool _obscurePassword
TextFormField(
  controller: _passwordController,
  obscureText: _obscurePassword,
  validator: ValidationUtils.validatePassword,
  decoration: InputDecoration(
    labelText: 'Contraseña',
    prefixIcon: const Icon(Icons.lock_outline),
    suffixIcon: IconButton(
      icon: Icon(
        _obscurePassword ? Icons.visibility_outlined : Icons.visibility_off_outlined,
      ),
      onPressed: () => setState(() => _obscurePassword = !_obscurePassword),
    ),
    // ... más configuración
  ),
)
\`\`\`

**Después:**
\`\`\`dart
// No necesitas StatefulWidget ni manejar _obscurePassword
PasswordTextField(
  controller: _passwordController,
  validator: ValidationUtils.validatePassword,
)
\`\`\`

---

## 6️⃣ Migrar Cards

### Container → CustomCard

**Antes:**
\`\`\`dart
Container(
  decoration: BoxDecoration(
    color: Colors.white,
    borderRadius: BorderRadius.circular(16),
    boxShadow: [
      BoxShadow(
        color: Colors.black.withOpacity(0.1),
        blurRadius: 8,
        offset: const Offset(0, 4),
      ),
    ],
  ),
  padding: const EdgeInsets.all(16),
  child: Column(
    children: [
      Text('Título'),
      Text('Contenido'),
    ],
  ),
)
\`\`\`

**Después:**
\`\`\`dart
CustomCard(
  child: Column(
    children: [
      Text('Título'),
      Text('Contenido'),
    ],
  ),
)
\`\`\`

### Card Clickeable

**Antes:**
\`\`\`dart
InkWell(
  onTap: () {},
  child: Container(
    decoration: BoxDecoration(...),
    child: ...,
  ),
)
\`\`\`

**Después:**
\`\`\`dart
CustomCard(
  onTap: () {},
  child: ...,
)
\`\`\`

---

## 7️⃣ Migrar Estados de Carga

### Loading State

**Antes:**
\`\`\`dart
if (_isLoading) {
  return Center(
    child: Column(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        CircularProgressIndicator(
          valueColor: AlwaysStoppedAnimation<Color>(AppTheme.primaryColor),
        ),
        const SizedBox(height: 16),
        const Text('Cargando...'),
      ],
    ),
  );
}
\`\`\`

**Después:**
\`\`\`dart
if (_isLoading) {
  return LoadingWidget(message: 'Cargando...');
}
\`\`\`

### Empty State

**Antes:**
\`\`\`dart
if (_items.isEmpty) {
  return Center(
    child: Column(
      children: [
        Icon(Icons.inbox_outlined, size: 80, color: Colors.grey),
        const SizedBox(height: 16),
        const Text('No hay resultados'),
        // ...
      ],
    ),
  );
}
\`\`\`

**Después:**
\`\`\`dart
if (_items.isEmpty) {
  return EmptyStateWidget(
    icon: Icons.inbox_outlined,
    title: 'No hay resultados',
    subtitle: 'Intenta con otros criterios',
  );
}
\`\`\`

### Error State

**Antes:**
\`\`\`dart
if (_error != null) {
  return Center(
    child: Column(
      children: [
        Icon(Icons.error_outline, color: Colors.red, size: 80),
        Text('Error: $_error'),
        ElevatedButton(
          onPressed: _retry,
          child: Text('Reintentar'),
        ),
      ],
    ),
  );
}
\`\`\`

**Después:**
\`\`\`dart
if (_error != null) {
  return ErrorWidget(
    message: _error!,
    onRetry: _retry,
  );
}
\`\`\`

---

## 8️⃣ Migrar BorderRadius

### Buscar y Reemplazar

| Antes | Después |
|-------|---------|
| \`BorderRadius.circular(4)\` | \`BorderRadius.circular(UIConstants.radiusXS)\` |
| \`BorderRadius.circular(8)\` | \`BorderRadius.circular(UIConstants.radiusSM)\` |
| \`BorderRadius.circular(12)\` | \`BorderRadius.circular(UIConstants.radiusMD)\` |
| \`BorderRadius.circular(16)\` | \`BorderRadius.circular(UIConstants.radiusLG)\` |
| \`BorderRadius.circular(20)\` | \`BorderRadius.circular(UIConstants.radiusXL)\` |

---

## 9️⃣ Migrar Tamaños de Iconos

### Buscar y Reemplazar

| Antes | Después |
|-------|---------|
| \`Icon(..., size: 16)\` | \`Icon(..., size: UIConstants.iconXS)\` |
| \`Icon(..., size: 20)\` | \`Icon(..., size: UIConstants.iconSM)\` |
| \`Icon(..., size: 24)\` | \`Icon(..., size: UIConstants.iconMD)\` |
| \`Icon(..., size: 32)\` | \`Icon(..., size: UIConstants.iconLG)\` |
| \`Icon(..., size: 48)\` | \`Icon(..., size: UIConstants.iconXL)\` |
| \`Icon(..., size: 64)\` | \`Icon(..., size: UIConstants.iconXXL)\` |
| \`Icon(..., size: 80)\` | \`Icon(..., size: UIConstants.icon3XL)\` |

---

## 🎯 Ejemplo Completo: Migración de LoginScreen

### Archivo: login_screen.dart

#### Paso 1: Actualizar imports

\`\`\`dart
// ANTES
import 'package:flutter/material.dart';
import '../theme/app_theme.dart';
import '../utils/constants.dart';
import '../utils/validators.dart';

// DESPUÉS
import 'package:flutter/material.dart';
import '../theme/theme.dart';
import '../utils/constants.dart';
import '../utils/ui_constants.dart';
import '../utils/validators.dart';
import '../widgets/widgets.dart';
\`\`\`

#### Paso 2: Migrar el header

\`\`\`dart
// ANTES
Icon(
  Icons.directions_bus,
  size: 80,
  color: AppTheme.primaryColor,
),
const SizedBox(height: 16),
Text(
  AppConstants.appName,
  textAlign: TextAlign.center,
  style: Theme.of(context).textTheme.headlineLarge?.copyWith(
    color: AppTheme.primaryColor,
    fontWeight: FontWeight.bold,
  ),
),

// DESPUÉS
Icon(
  Icons.directions_bus,
  size: UIConstants.icon3XL,
  color: AppTheme.primaryColor,
),
UIConstants.verticalSpaceMD,
Text(
  AppConstants.appName,
  textAlign: TextAlign.center,
  style: AppTextStyles.heading1,
),
\`\`\`

#### Paso 3: Migrar campos de formulario

\`\`\`dart
// ANTES
TextFormField(
  controller: _emailController,
  keyboardType: TextInputType.emailAddress,
  validator: ValidationUtils.validateEmail,
  decoration: const InputDecoration(
    labelText: 'Correo electrónico',
    prefixIcon: Icon(Icons.email_outlined),
    hintText: 'ejemplo@correo.com',
  ),
),
const SizedBox(height: 16),
TextFormField(
  controller: _passwordController,
  obscureText: _obscurePassword,
  validator: ValidationUtils.validatePassword,
  decoration: InputDecoration(
    labelText: 'Contraseña',
    prefixIcon: const Icon(Icons.lock_outline),
    suffixIcon: IconButton(...),
  ),
),

// DESPUÉS
CustomIconTextField(
  labelText: 'Correo electrónico',
  icon: Icons.email_outlined,
  hintText: 'ejemplo@correo.com',
  controller: _emailController,
  keyboardType: TextInputType.emailAddress,
  validator: ValidationUtils.validateEmail,
),
UIConstants.verticalSpaceMD,
PasswordTextField(
  controller: _passwordController,
  validator: ValidationUtils.validatePassword,
),
\`\`\`

#### Paso 4: Migrar botón

\`\`\`dart
// ANTES (simplificado)
SizedBox(
  width: double.infinity,
  child: ElevatedButton(
    onPressed: _isLoading ? null : _login,
    child: _isLoading ? CircularProgressIndicator(...) : Text('Iniciar Sesión'),
  ),
)

// DESPUÉS
CustomButton(
  text: 'Iniciar Sesión',
  onPressed: _login,
  isLoading: _isLoading,
  isFullWidth: true,
  icon: Icons.login,
)
\`\`\`

---

## 📝 Template de Pantalla Nueva

Usa este template para crear nuevas pantallas:

\`\`\`dart
import 'package:flutter/material.dart';
import '../theme/theme.dart';
import '../utils/ui_constants.dart';
import '../widgets/widgets.dart';

class NewScreen extends StatefulWidget {
  const NewScreen({super.key});

  @override
  State<NewScreen> createState() => _NewScreenState();
}

class _NewScreenState extends State<NewScreen> {
  bool _isLoading = false;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Nueva Pantalla'),
      ),
      body: _isLoading
          ? const LoadingWidget(message: 'Cargando...')
          : _buildContent(),
    );
  }

  Widget _buildContent() {
    return SingleChildScrollView(
      padding: UIConstants.screenPadding,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Text('Título', style: AppTextStyles.heading2),
          UIConstants.verticalSpaceMD,
          CustomCard(
            child: Text('Contenido'),
          ),
          UIConstants.verticalSpaceLG,
          CustomButton(
            text: 'Acción',
            onPressed: () {},
            isFullWidth: true,
          ),
        ],
      ),
    );
  }
}
\`\`\`

---

## ✅ Checklist Final por Pantalla

Después de migrar cada pantalla, verifica:

- [ ] ✅ Todos los `TextStyle` inline reemplazados con `AppTextStyles`
- [ ] ✅ Todos los `EdgeInsets` reemplazados con `UIConstants`
- [ ] ✅ Todos los `SizedBox` reemplazados con constantes
- [ ] ✅ Todos los `ElevatedButton` reemplazados con `CustomButton`
- [ ] ✅ Todos los `TextFormField` reemplazados con widgets custom
- [ ] ✅ Todos los `Container` decorados reemplazados con `CustomCard`
- [ ] ✅ Estados de loading/error/empty usan widgets comunes
- [ ] ✅ Datos hardcodeados movidos a repositorios
- [ ] ✅ Imports organizados correctamente
- [ ] ✅ Sin errores de compilación
- [ ] ✅ UI se ve igual o mejor que antes

---

## 🎓 Recursos Adicionales

- **ARCHITECTURE.md** - Arquitectura completa del proyecto
- **STYLE_GUIDE.md** - Guía de estilos detallada
- **IMPROVEMENTS_SUMMARY.md** - Resumen de todas las mejoras
- **PROJECT_STRUCTURE.md** - Estructura visual del proyecto
- **login_screen_refactored.dart** - Ejemplo completo migrado

---

## 💡 Tips

1. **Migra una pantalla a la vez** para evitar problemas
2. **Compara con login_screen_refactored.dart** como referencia
3. **Prueba después de cada cambio** para detectar errores temprano
4. **Usa find & replace** con cuidado para no romper código
5. **Commitea frecuentemente** para poder revertir si es necesario

---

**¡Buena suerte con la migración! 🚀**
