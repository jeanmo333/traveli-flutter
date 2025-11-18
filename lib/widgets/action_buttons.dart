import 'package:flutter/material.dart';

class ActionButtons extends StatelessWidget {
  final VoidCallback? onSignUp;
  final VoidCallback? onSignIn;

  const ActionButtons({super.key, this.onSignUp, this.onSignIn});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        // Botón Sign up
        SizedBox(
          width: double.infinity,
          height: 56,
          child: ElevatedButton(
            onPressed:
                onSignUp ??
                () {
                  ScaffoldMessenger.of(context).showSnackBar(
                    const SnackBar(content: Text('Sign up pressed')),
                  );
                },
            style: ElevatedButton.styleFrom(
              backgroundColor: Colors.blue[600],
              foregroundColor: Colors.white,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(12),
              ),
              elevation: 0,
            ),
            child: const Text(
              'Sign up',
              style: TextStyle(fontSize: 16, fontWeight: FontWeight.w600),
            ),
          ),
        ),

        const SizedBox(height: 16),

        // Botón Sign in
        SizedBox(
          width: double.infinity,
          height: 56,
          child: OutlinedButton(
            onPressed:
                onSignIn ??
                () {
                  ScaffoldMessenger.of(context).showSnackBar(
                    const SnackBar(content: Text('Sign in pressed')),
                  );
                },
            style: OutlinedButton.styleFrom(
              foregroundColor: Colors.black87,
              side: BorderSide(color: Colors.grey[300]!),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(12),
              ),
            ),
            child: const Text(
              'Sign in',
              style: TextStyle(fontSize: 16, fontWeight: FontWeight.w600),
            ),
          ),
        ),

        const SizedBox(height: 40),
      ],
    );
  }
}
