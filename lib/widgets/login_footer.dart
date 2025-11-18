import 'package:flutter/material.dart';

class LoginFooter extends StatelessWidget {
  final VoidCallback? onSignUp;

  const LoginFooter({super.key, this.onSignUp});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Text(
          "Don't have an account?",
          style: TextStyle(color: Colors.grey[600], fontSize: 14),
        ),
        const SizedBox(height: 8),
        TextButton(
          onPressed: onSignUp,
          child: const Text(
            'Sign up',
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
