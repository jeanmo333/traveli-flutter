import 'package:flutter/material.dart';
import '../../widgets/login_header.dart';
import '../../widgets/login_form.dart';
import '../../widgets/login_footer.dart';
import '../../config/app_theme.dart';
import '../../services/auth_service.dart';
import '../../services/storage_service.dart';
import '../private/home_screen.dart';

class LoginScreen extends StatelessWidget {
  const LoginScreen({super.key});

  Future<void> _onSignIn(
    BuildContext context,
    String email,
    String password,
  ) async {
    try {
      // Call API
      final loginResponse = await AuthService.login(email, password);

      // Save token and user info
      await StorageService.saveToken(loginResponse.token);
      await StorageService.saveUserInfo(
        userId: loginResponse.user.id,
        email: loginResponse.user.email,
        name: '${loginResponse.user.firstname} ${loginResponse.user.lastname}',
      );

      // Navigate to home screen
      if (context.mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text('¡Bienvenido ${loginResponse.user.firstname}!'),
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

  void _onSignUp(BuildContext context) {
    Navigator.pop(context);
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(
        content: Text('Navegando a registro...'),
        backgroundColor: AppTheme.primaryBlue,
      ),
    );
    // TODO: Navegar a pantalla de registro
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

                  // Header con flecha de regreso y título
                  const LoginHeader(),

                  const SizedBox(height: 40),

                  // Título principal
                  const Text(
                    'Hey, Welcome Back',
                    style: TextStyle(
                      fontSize: 32,
                      fontWeight: FontWeight.bold,
                      color: Colors.black87,
                    ),
                  ),

                  const SizedBox(height: 16),

                  // Descripción
                  Text(
                    'Sign in and let AI turn your travel dreams into\nreality.',
                    style: TextStyle(
                      fontSize: 16,
                      color: Colors.grey[600],
                      height: 1.5,
                    ),
                  ),

                  const SizedBox(height: 40),

                  // Formulario de login
                  LoginForm(
                    onSignIn: (email, password) =>
                        _onSignIn(context, email, password),
                    onForgotPassword: () {
                      // TODO: Implementar forgot password
                    },
                  ),

                  const Spacer(),

                  // Footer con link a registro
                  LoginFooter(onSignUp: () => _onSignUp(context)),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
