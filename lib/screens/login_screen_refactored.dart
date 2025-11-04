import 'package:flutter/material.dart';
import '../theme/app_theme.dart';
import '../theme/text_styles.dart';
import '../utils/constants.dart';
import '../utils/ui_constants.dart';
import '../utils/validators.dart';
import '../services/auth_service.dart';
import '../widgets/custom_button.dart';
import '../widgets/custom_text_field.dart';
import 'register_screen.dart';
import 'home_screen.dart';

/// Pantalla de Login - REFACTORIZADA con buenas prácticas
/// - Estilos separados en archivos dedicados
/// - Widgets reutilizables
/// - Constantes de UI
/// - Código limpio y mantenible
class LoginScreenRefactored extends StatefulWidget {
  const LoginScreenRefactored({super.key});

  @override
  State<LoginScreenRefactored> createState() => _LoginScreenRefactoredState();
}

class _LoginScreenRefactoredState extends State<LoginScreenRefactored> {
  final _formKey = GlobalKey<FormState>();
  final _emailController = TextEditingController();
  final _passwordController = TextEditingController();
  bool _isLoading = false;

  @override
  void dispose() {
    _emailController.dispose();
    _passwordController.dispose();
    super.dispose();
  }

  Future<void> _login() async {
    if (!_formKey.currentState!.validate()) return;

    setState(() => _isLoading = true);

    try {
      final user = await AuthService.loginUser(
        correo: _emailController.text.trim(),
        password: _passwordController.text,
      );

      if (mounted) {
        setState(() => _isLoading = false);

        if (user != null) {
          Navigator.of(context).pushReplacement(
            MaterialPageRoute(builder: (_) => const HomeScreen()),
          );
          _showSuccessMessage(AppConstants.exitoLogin);
        } else {
          _showErrorMessage(
            'Credenciales incorrectas. Verifica tu email y contraseña.',
          );
        }
      }
    } catch (e) {
      if (mounted) {
        setState(() => _isLoading = false);
        _showErrorMessage('Error al iniciar sesión. Intenta nuevamente.');
      }
    }
  }

  void _showSuccessMessage(String message) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(message),
        backgroundColor: AppTheme.secondaryColor,
      ),
    );
  }

  void _showErrorMessage(String message) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(message),
        backgroundColor: AppTheme.errorColor,
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: SingleChildScrollView(
          padding: UIConstants.screenPadding,
          child: Form(
            key: _formKey,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                UIConstants.verticalSpace4XL,
                UIConstants.verticalSpaceMD,
                _buildHeader(),
                UIConstants.verticalSpace4XL,
                _buildLoginForm(),
                UIConstants.verticalSpaceLG,
                _buildLoginButton(),
                UIConstants.verticalSpaceMD,
                _buildRegisterLink(),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildHeader() {
    return Column(
      children: [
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
        UIConstants.verticalSpaceXS,
        Text(
          'Tu viaje comienza aquí',
          textAlign: TextAlign.center,
          style: AppTextStyles.subtitle,
        ),
      ],
    );
  }

  Widget _buildLoginForm() {
    return Column(
      children: [
        CustomIconTextField(
          labelText: 'Correo electrónico',
          icon: Icons.email_outlined,
          hintText: 'ejemplo@correo.com',
          controller: _emailController,
          validator: ValidationUtils.validateEmail,
          keyboardType: TextInputType.emailAddress,
        ),
        UIConstants.verticalSpaceMD,
        PasswordTextField(
          controller: _passwordController,
          validator: ValidationUtils.validatePassword,
        ),
      ],
    );
  }

  Widget _buildLoginButton() {
    return CustomButton(
      text: 'Iniciar Sesión',
      onPressed: _login,
      isLoading: _isLoading,
      isFullWidth: true,
      icon: Icons.login,
    );
  }

  Widget _buildRegisterLink() {
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        Text(
          '¿No tienes cuenta? ',
          style: AppTextStyles.bodyMedium,
        ),
        CustomButton(
          text: 'Regístrate',
          type: ButtonType.text,
          onPressed: () {
            Navigator.of(context).push(
              MaterialPageRoute(builder: (_) => const RegisterScreen()),
            );
          },
        ),
      ],
    );
  }
}
