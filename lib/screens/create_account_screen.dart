import 'package:flutter/material.dart';
import '../widgets/custom_text_field.dart';
import '../widgets/primary_button.dart';

class CreateAccountScreen extends StatelessWidget {
  const CreateAccountScreen({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        leading: Padding(
          padding: const EdgeInsets.all(8.0),
          child: CircleAvatar(
            backgroundColor: const Color(0xFFF4F4F4),
            child: IconButton(
              icon: const Icon(Icons.arrow_back_ios_new, color: Colors.black, size: 16),
              onPressed: () => Navigator.pop(context),
            ),
          ),
        ),
      ),
      body: SafeArea(
        child: SingleChildScrollView( // Para evitar overflow com o teclado
          padding: const EdgeInsets.all(24.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Text(
                'Create Account',
                style: TextStyle(fontSize: 32, fontWeight: FontWeight.bold),
              ),
              const SizedBox(height: 32),
              const CustomTextField(hintText: 'Firstname'),
              const SizedBox(height: 16),
              const CustomTextField(hintText: 'Lastname'),
              const SizedBox(height: 16),
              const CustomTextField(hintText: 'Email Address'),
              const SizedBox(height: 16),
              const CustomTextField(hintText: 'Password', obscureText: true),
              const SizedBox(height: 24),
              PrimaryButton(
                text: 'Continue',
                onPressed: () {},
              ),
              const SizedBox(height: 16),
              RichText(
                text: const TextSpan(
                  text: 'Forgot Password ? ', // Mantendo fiel ao placeholder da imagem
                  style: TextStyle(color: Colors.black54, fontSize: 12),
                  children: [
                    TextSpan(
                      text: 'Reset',
                      style: TextStyle(color: Colors.black, fontWeight: FontWeight.bold),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}