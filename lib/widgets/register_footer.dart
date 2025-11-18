import 'package:flutter/material.dart';

class RegisterFooter extends StatelessWidget {
  final VoidCallback? onSignIn;

  const RegisterFooter({super.key, this.onSignIn});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Text(
          'Already have an account?',
          style: TextStyle(color: Colors.grey[600], fontSize: 14),
        ),
        const SizedBox(height: 8),
        TextButton(
          onPressed: onSignIn,
          child: const Text(
            'Sign in',
            style: TextStyle(
              color: Colors.blue,
              fontSize: 16,
              fontWeight: FontWeight.w600,
            ),
          ),
        ),
        const SizedBox(height: 40),
      ],
    );
  }
}
