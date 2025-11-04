# 🎨 Guía de Estilos - Cocha Buss

Esta guía documenta cómo usar los estilos, widgets y componentes reutilizables del proyecto.

## 📚 Tabla de Contenidos

- [Estilos de Texto](#estilos-de-texto)
- [Decoraciones](#decoraciones)
- [Constantes de UI](#constantes-de-ui)
- [Widgets Personalizados](#widgets-personalizados)
- [Ejemplos Prácticos](#ejemplos-prácticos)

## 🔤 Estilos de Texto

### Ubicación: `lib/theme/text_styles.dart`

Todos los estilos de texto están centralizados, similar a un archivo CSS.

### Headings (Títulos)

\`\`\`dart
AppTextStyles.heading1  // 32px, bold - Títulos principales
AppTextStyles.heading2  // 24px, bold - Títulos secundarios
AppTextStyles.heading3  // 20px, w600 - Subtítulos importantes
AppTextStyles.heading4  // 18px, w600 - Subtítulos menores
\`\`\`

### Body Text (Texto de cuerpo)

\`\`\`dart
AppTextStyles.bodyLarge   // 16px - Texto principal grande
AppTextStyles.bodyMedium  // 14px - Texto principal estándar
AppTextStyles.bodySmall   // 12px - Texto pequeño
\`\`\`

### Especializados

\`\`\`dart
AppTextStyles.price       // 24px, bold - Precios grandes
AppTextStyles.priceSmall  // 18px, bold - Precios pequeños
AppTextStyles.label       // 14px, w500 - Labels
AppTextStyles.subtitle    // 14px - Subtítulos
AppTextStyles.caption     // 12px - Textos auxiliares
AppTextStyles.error       // 12px, rojo - Mensajes de error
AppTextStyles.success     // 14px, verde - Mensajes de éxito
\`\`\`

### Helpers

\`\`\`dart
// Cambiar color
AppTextStyles.withColor(AppTextStyles.bodyMedium, Colors.blue)

// Cambiar peso
AppTextStyles.withWeight(AppTextStyles.bodyMedium, FontWeight.bold)

// Cambiar tamaño
AppTextStyles.withSize(AppTextStyles.bodyMedium, 18)
\`\`\`

## 🎨 Decoraciones

### Ubicación: `lib/theme/app_decorations.dart`

### Input Decorations

\`\`\`dart
// Decoración por defecto
AppDecorations.inputDefault(
  labelText: 'Email',
  hintText: 'ejemplo@correo.com',
  prefixIcon: Icon(Icons.email),
)

// Con icono
AppDecorations.inputWithIcon(
  labelText: 'Email',
  icon: Icons.email_outlined,
  hintText: 'ejemplo@correo.com',
)
\`\`\`

### Box Decorations

\`\`\`dart
// Card básico
AppDecorations.cardDecoration(
  color: Colors.white,
  borderRadius: 16,
  elevation: 2,
)

// Gradiente primario
AppDecorations.primaryGradient(borderRadius: 16)

// Gradiente de acento
AppDecorations.accentGradient(borderRadius: 16)

// Box con borde
AppDecorations.borderedBox(
  borderColor: AppTheme.primaryColor,
  borderWidth: 2,
  backgroundColor: Colors.white,
)
\`\`\`

### Sombras

\`\`\`dart
AppDecorations.lightShadow   // Sombra suave
AppDecorations.mediumShadow  // Sombra media
AppDecorations.heavyShadow   // Sombra pronunciada
\`\`\`

### Button Styles

\`\`\`dart
AppDecorations.primaryButtonStyle    // Botón primario
AppDecorations.secondaryButtonStyle  // Botón secundario
AppDecorations.outlinedButtonStyle   // Botón con borde
AppDecorations.textButtonStyle       // Botón de texto
\`\`\`

## 📏 Constantes de UI

### Ubicación: `lib/utils/ui_constants.dart`

### Espaciados

\`\`\`dart
UIConstants.spacingXXS  // 4px
UIConstants.spacingXS   // 8px
UIConstants.spacingSM   // 12px
UIConstants.spacingMD   // 16px (estándar)
UIConstants.spacingLG   // 20px
UIConstants.spacingXL   // 24px
UIConstants.spacingXXL  // 32px
UIConstants.spacing3XL  // 40px
UIConstants.spacing4XL  // 48px
\`\`\`

### Padding

\`\`\`dart
// Padding completo
UIConstants.paddingMD   // EdgeInsets.all(16)
UIConstants.paddingLG   // EdgeInsets.all(20)

// Padding horizontal
UIConstants.paddingHorizontalMD  // EdgeInsets.symmetric(horizontal: 16)

// Padding vertical
UIConstants.paddingVerticalMD    // EdgeInsets.symmetric(vertical: 16)

// Padding de pantalla
UIConstants.screenPadding        // EdgeInsets.all(20)
\`\`\`

### SizedBoxes (Pre-construidos)

\`\`\`dart
UIConstants.verticalSpaceXS   // SizedBox(height: 8)
UIConstants.verticalSpaceMD   // SizedBox(height: 16)
UIConstants.verticalSpaceXL   // SizedBox(height: 24)

UIConstants.horizontalSpaceMD // SizedBox(width: 16)
\`\`\`

### Border Radius

\`\`\`dart
UIConstants.radiusXS   // 4px
UIConstants.radiusSM   // 8px
UIConstants.radiusMD   // 12px (estándar)
UIConstants.radiusLG   // 16px
UIConstants.radiusXL   // 20px
\`\`\`

### Tamaños de Iconos

\`\`\`dart
UIConstants.iconXS    // 16px
UIConstants.iconSM    // 20px
UIConstants.iconMD    // 24px (estándar)
UIConstants.iconLG    // 32px
UIConstants.iconXL    // 48px
UIConstants.iconXXL   // 64px
UIConstants.icon3XL   // 80px
\`\`\`

### Elevación

\`\`\`dart
UIConstants.elevationNone  // 0
UIConstants.elevationXS    // 1
UIConstants.elevationSM    // 2 (estándar)
UIConstants.elevationMD    // 4
UIConstants.elevationLG    // 8
\`\`\`

### Duraciones (Animaciones)

\`\`\`dart
UIConstants.durationFast      // 150ms
UIConstants.durationNormal    // 300ms (estándar)
UIConstants.durationSlow      // 500ms
UIConstants.durationVerySlow  // 1000ms
\`\`\`

## 🧩 Widgets Personalizados

### CustomButton

\`\`\`dart
// Botón primario completo
CustomButton(
  text: 'Iniciar Sesión',
  onPressed: () {},
  isFullWidth: true,
  icon: Icons.login,
)

// Botón con loading
CustomButton(
  text: 'Procesando',
  onPressed: null,
  isLoading: true,
)

// Botones por tipo
CustomButton(text: 'Primario', type: ButtonType.primary, onPressed: () {})
CustomButton(text: 'Secundario', type: ButtonType.secondary, onPressed: () {})
CustomButton(text: 'Outlined', type: ButtonType.outlined, onPressed: () {})
CustomButton(text: 'Texto', type: ButtonType.text, onPressed: () {})
\`\`\`

### CustomTextField

\`\`\`dart
// TextField básico
CustomTextField(
  labelText: 'Nombre',
  controller: _nameController,
  validator: (value) => value?.isEmpty ?? true ? 'Requerido' : null,
)

// TextField con icono
CustomIconTextField(
  labelText: 'Email',
  icon: Icons.email_outlined,
  controller: _emailController,
  keyboardType: TextInputType.emailAddress,
)

// TextField de contraseña (con show/hide automático)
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

// Card con tap
CustomCard(
  child: Text('Clickeable'),
  onTap: () {},
)

// Card elevado
ElevatedCard(
  child: Column(children: [...]),
)

// Card con gradiente
GradientCard(
  child: Text('Texto blanco automático'),
)
\`\`\`

### Common Widgets

\`\`\`dart
// Loading
LoadingWidget(message: 'Cargando datos...')

// Empty state
EmptyStateWidget(
  icon: Icons.inbox_outlined,
  title: 'No hay resultados',
  subtitle: 'Intenta con otros criterios',
  action: CustomButton(text: 'Volver', onPressed: () {}),
)

// Error
ErrorWidget(
  message: 'No se pudo cargar los datos',
  onRetry: () {},
)
\`\`\`

## 💡 Ejemplos Prácticos

### Formulario Completo

\`\`\`dart
Form(
  key: _formKey,
  child: Column(
    children: [
      CustomIconTextField(
        labelText: 'Email',
        icon: Icons.email_outlined,
        controller: _emailController,
        validator: ValidationUtils.validateEmail,
      ),
      UIConstants.verticalSpaceMD,
      PasswordTextField(
        controller: _passwordController,
        validator: ValidationUtils.validatePassword,
      ),
      UIConstants.verticalSpaceXL,
      CustomButton(
        text: 'Iniciar Sesión',
        onPressed: _handleLogin,
        isFullWidth: true,
        isLoading: _isLoading,
      ),
    ],
  ),
)
\`\`\`

### Card de Información

\`\`\`dart
ElevatedCard(
  padding: UIConstants.paddingLG,
  child: Column(
    crossAxisAlignment: CrossAxisAlignment.start,
    children: [
      Text('Título del Card', style: AppTextStyles.heading3),
      UIConstants.verticalSpaceXS,
      Text('Descripción', style: AppTextStyles.bodyMedium),
      UIConstants.verticalSpaceMD,
      Row(
        children: [
          Icon(Icons.star, size: UIConstants.iconSM),
          UIConstants.horizontalSpaceXS,
          Text('4.5', style: AppTextStyles.label),
        ],
      ),
    ],
  ),
)
\`\`\`

### Lista con Estados

\`\`\`dart
Widget build(BuildContext context) {
  if (_isLoading) {
    return LoadingWidget(message: 'Cargando viajes...');
  }

  if (_error != null) {
    return ErrorWidget(
      message: _error!,
      onRetry: _loadData,
    );
  }

  if (_items.isEmpty) {
    return EmptyStateWidget(
      icon: Icons.search_off,
      title: 'No se encontraron viajes',
      subtitle: 'Intenta con otras fechas',
    );
  }

  return ListView.builder(
    itemCount: _items.length,
    itemBuilder: (context, index) => ...,
  );
}
\`\`\`

## ✅ Checklist de Buenas Prácticas

Al crear nuevas pantallas o widgets, verifica:

- [ ] ¿Usas `AppTextStyles` en lugar de `TextStyle` inline?
- [ ] ¿Usas `UIConstants` para espaciados y tamaños?
- [ ] ¿Usas `CustomButton` en lugar de `ElevatedButton`?
- [ ] ¿Usas `CustomTextField` en lugar de `TextFormField`?
- [ ] ¿Extraes decoraciones repetidas a `AppDecorations`?
- [ ] ¿Separas sub-widgets en métodos `_buildXxx()`?
- [ ] ¿Los widgets reutilizables están en `lib/widgets/`?
- [ ] ¿Los datos están en repositorios, no en la UI?

---

**Recuerda**: El código limpio es código que otros pueden entender fácilmente. ✨
