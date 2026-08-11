import 'package:flutter/material.dart';
import '../widgets/primary_button.dart';

class EmailSentScreen extends StatelessWidget {
  const EmailSentScreen({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(24.0),
          child: Center(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                // Placeholder para a ilustração do email
                const Icon(
                  Icons.mark_email_unread_outlined,
                  size: 100,
                  color: Colors.orange,
                ),
                const SizedBox(height: 32),
                const Text(
                  'We Sent you an Email to reset\nyour password.',
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    fontSize: 20,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const SizedBox(height: 32),
                PrimaryButton(
                  width: 200, // Botão não ocupa a tela toda nesta view
                  text: 'Return to Login',
                  onPressed: () {
                    // Retorna à primeira tela
                    Navigator.of(context).popUntil((route) => route.isFirst);
                  },
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}