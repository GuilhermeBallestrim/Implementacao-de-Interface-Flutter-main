import 'package:flutter/material.dart';
import '../widgets/custom_text_field.dart';
import '../widgets/primary_button.dart';
import '../widgets/social_button.dart';
import 'sign_in_password_screen.dart';
import 'create_account_screen.dart';

class SignInEmailScreen extends StatelessWidget {
  const SignInEmailScreen({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(24.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const SizedBox(height: 40),
              const Text(
                'Sign in',
                style: TextStyle(fontSize: 32, fontWeight: FontWeight.bold),
              ),
              const SizedBox(height: 32),
              const CustomTextField(hintText: 'Email Address'),
              const SizedBox(height: 16),
              PrimaryButton(
                text: 'Continue',
                onPressed: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(builder: (_) => const SignInPasswordScreen()),
                  );
                },
              ),
              const SizedBox(height: 16),
              GestureDetector(
                onTap: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(builder: (_) => const CreateAccountScreen()),
                  );
                },
                child: RichText(
                  text: const TextSpan(
                    text: 'Dont have an Account ? ',
                    style: TextStyle(color: Colors.black54, fontSize: 12),
                    children: [
                      TextSpan(
                        text: 'Create One',
                        style: TextStyle(color: Colors.black, fontWeight: FontWeight.bold),
                      ),
                    ],
                  ),
                ),
              ),
              const Spacer(),
              SocialButton(
                text: 'Continue With Apple',
                icon: Icons.apple,
                onPressed: () {},
              ),
              SocialButton(
                text: 'Continue With Google',
                icon: Icons.g_mobiledata,
                iconColor: Colors.red,
                onPressed: () {},
              ),
              SocialButton(
                text: 'Continue With Facebook',
                icon: Icons.facebook,
                iconColor: Colors.blue,
                onPressed: () {},
              ),
              const SizedBox(height: 20),
            ],
          ),
        ),
      ),
    );
  }
}