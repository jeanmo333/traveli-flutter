import 'package:flutter/material.dart';
import '../../widgets/app_header.dart';
import '../../widgets/welcome_image.dart';
import '../../widgets/welcome_content.dart';
import '../../widgets/action_buttons.dart';
import '../../config/app_theme.dart';
import 'login_screen.dart';
import 'register_screen.dart';

class WelcomeScreen extends StatelessWidget {
  const WelcomeScreen({super.key});

  void _onSignUp(BuildContext context) {
    Navigator.push(
      context,
      MaterialPageRoute(builder: (context) => const RegisterScreen()),
    );
  }

  void _onSignIn(BuildContext context) {
    Navigator.push(
      context,
      MaterialPageRoute(builder: (context) => const LoginScreen()),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppTheme.backgroundColor,
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 24),
          child: Column(
            children: [
              // Header con selector de idioma y título
              const AppHeader(),

              const SizedBox(height: 40),

              // Ilustración del mundo 3D
              const WelcomeImage(),

              // Contenido de bienvenida (título y subtítulo)
              const WelcomeContent(),

              const Spacer(),

              // Botones de acción
              ActionButtons(
                onSignUp: () => _onSignUp(context),
                onSignIn: () => _onSignIn(context),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
