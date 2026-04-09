import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';

import '../theme/app_theme.dart';
import '../widgets/app_background.dart';
import '../widgets/pill_text_field.dart';
import '../widgets/wrytte_logo.dart';
import 'how_to_setup_kface_screen.dart';

class SignUpScreen extends StatelessWidget {
  const SignUpScreen({super.key});

  static const route = '/';

  @override
  Widget build(BuildContext context) {
    final w = MediaQuery.sizeOf(context).width;
    final horizontal = (w * 0.1).clamp(22, 44).toDouble();

    return AppBackground(
      child: Scaffold(
        body: SafeArea(
          child: Padding(
            padding: EdgeInsets.symmetric(horizontal: horizontal),
            child: Column(
              children: [
                const Spacer(flex: 8),
                const WrytteLogo(size: 120),
                const SizedBox(height: 18),
                const Text(
                  'Sign Up',
                  style: TextStyle(
                    fontSize: 40,
                    fontWeight: FontWeight.w400,
                    color: AppTheme.textPrimary,
                  ),
                ),
                const SizedBox(height: 28),
                const PillTextField(
                  hintText: 'Wrytte ID number',
                  keyboardType: TextInputType.number,
                  textInputAction: TextInputAction.next,
                ),
                const SizedBox(height: 18),
                const PillTextField(
                  hintText: 'Phone number',
                  keyboardType: TextInputType.phone,
                  textInputAction: TextInputAction.done,
                ),
                const SizedBox(height: 28),
                Text.rich(
                  TextSpan(
                    text: 'Already have an account? ',
                    style: const TextStyle(
                      color: AppTheme.textSecondary,
                      fontSize: 20,
                      fontWeight: FontWeight.w400,
                    ),
                    children: [
                      TextSpan(
                        text: 'Log In',
                        style: const TextStyle(
                          color: AppTheme.accent,
                          fontSize: 20,
                          fontWeight: FontWeight.w500,
                        ),
                        recognizer: TapGestureRecognizer()
                          ..onTap = () {
                            // Demo navigation: jump into the onboarding flow.
                            Navigator.of(context)
                                .pushNamed(HowToSetupKfaceScreen.route);
                          },
                      ),
                    ],
                  ),
                ),
                const Spacer(flex: 12),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

