import 'package:flutter/material.dart';
import '../../widgets/register_header.dart';
import '../../widgets/register_form.dart';
import '../../widgets/register_footer.dart';
import '../../config/app_theme.dart';
import '../../services/auth_service.dart';
import '../../services/storage_service.dart';
import '../private/home_screen.dart';
import 'login_screen.dart';

class RegisterScreen extends StatelessWidget {
  const RegisterScreen({super.key});

  Future<void> _onRegister(
    BuildContext context,
    String name,
    String email,
    String password,
  ) async {
    try {
      // Split name into firstname and lastname
      final nameParts = name.split(' ');
      final firstName = nameParts.first;
      final lastName = nameParts.length > 1 ? nameParts.skip(1).join(' ') : '';

      // Call register API
      final response = await AuthService.register(
        firstName,
        lastName,
        email,
        password,
      );

      // Save token and user info
      await StorageService.saveToken(response.token);
      await StorageService.saveUserInfo(
        userId: response.user.id,
        email: response.user.email,
        name: '${response.user.firstname} ${response.user.lastname}',
      );

      // Show success and navigate to home
      if (context.mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text(
              '¡Cuenta creada exitosamente! Bienvenido ${response.user.firstname}',
            ),
            backgroundColor: Colors.green,
            duration: const Duration(seconds: 2),
          ),
        );

        // Navigate to home screen and clear navigation stack
        Navigator.pushAndRemoveUntil(
          context,
          MaterialPageRoute(builder: (context) => const HomeScreen()),
          (route) => false,
        );
      }
    } catch (e) {
      if (context.mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text(
              'Error: ${e.toString().replaceAll('Exception: ', '')}',
            ),
            backgroundColor: Colors.red,
          ),
        );
      }
    }
  }

  void _onSignIn(BuildContext context) {
    Navigator.pushReplacement(
      context,
      MaterialPageRoute(builder: (context) => const LoginScreen()),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppTheme.backgroundColor,
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.symmetric(horizontal: 24),
          child: ConstrainedBox(
            constraints: BoxConstraints(
              minHeight:
                  MediaQuery.of(context).size.height -
                  MediaQuery.of(context).padding.top -
                  MediaQuery.of(context).padding.bottom,
            ),
            child: IntrinsicHeight(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  const SizedBox(height: 20),

                  // Header con flecha de regreso, progreso y título
                  const RegisterHeader(),

                  const SizedBox(height: 40),

                  // Título principal
                  const Text(
                    "Let's Get Started",
                    style: TextStyle(
                      fontSize: 32,
                      fontWeight: FontWeight.bold,
                      color: Colors.black87,
                    ),
                  ),

                  const SizedBox(height: 16),

                  // Descripción
                  Text(
                    'Sign up and explore the world, powered by AI.',
                    style: TextStyle(
                      fontSize: 16,
                      color: Colors.grey[600],
                      height: 1.5,
                    ),
                  ),

                  const SizedBox(height: 40),

                  // Formulario de registro
                  RegisterForm(
                    onRegister: (name, email, password) =>
                        _onRegister(context, name, email, password),
                  ),

                  const Spacer(),

                  // Footer con link a sign in
                  RegisterFooter(onSignIn: () => _onSignIn(context)),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
