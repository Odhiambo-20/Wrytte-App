import 'package:flutter/material.dart';

import 'screens/how_to_setup_kface_screen.dart';
import 'screens/look_at_camera_screen.dart';
import 'screens/sign_up_screen.dart';
import 'theme/app_theme.dart';

void main() {
  runApp(const App());
}

class App extends StatelessWidget {
  const App({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Signup UI',
      theme: AppTheme.dark(),
      initialRoute: SignUpScreen.route,
      routes: {
        SignUpScreen.route: (_) => const SignUpScreen(),
        HowToSetupKfaceScreen.route: (_) => const HowToSetupKfaceScreen(),
        LookAtCameraScreen.route: (_) => const LookAtCameraScreen(),
      },
    );
  }
}

