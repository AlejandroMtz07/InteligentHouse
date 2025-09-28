import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:uni_application/data/devices.dart';
import 'package:uni_application/pages/home.dart';
import 'package:uni_application/pages/login.dart';
import 'package:uni_application/pages/register.dart';
import 'package:uni_application/pages/wizard.dart';

import 'package:firebase_core/firebase_core.dart';
import 'firebase_options.dart';

void main() async{
  WidgetsFlutterBinding.ensureInitialized();
  SystemChrome.setPreferredOrientations(
    [DeviceOrientation.portraitUp]
  );
  WidgetsFlutterBinding.ensureInitialized();
  await Firebase.initializeApp(
    options: DefaultFirebaseOptions.currentPlatform,
  );
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      theme: ThemeData(fontFamily: 'Poppins', scaffoldBackgroundColor: Colors.white),
      routes: {
        '/': (context) => CheckOnboardingPage(),
        '/register': (context) => const Register(),
        '/login': (context) => const Login(),
        '/home': (context) => const Home(),
        '/devices': (context) => const BluetoothDevicesPage(),
      },
      initialRoute: '/',
    );
  }
}
class CheckOnboardingPage extends StatelessWidget {
  const CheckOnboardingPage({super.key});

  Future<bool> _checkOnboardingStatus() async {
    final prefs = await SharedPreferences.getInstance();
    return prefs.getBool('onboarding_completed') ?? false;
  }

  @override
  Widget build(BuildContext context) {
    return FutureBuilder<bool>(
      future: _checkOnboardingStatus(),
      builder: (context, snapshot) {
        if (snapshot.connectionState == ConnectionState.waiting) {
          // Muestra un splash screen o un indicador de carga mientras verifica
          return const Scaffold(body: Center(child: CircularProgressIndicator()));
        }
        if (snapshot.hasData && snapshot.data == true) {
          // Si el wizard ya se completó, navega a la página principal
          return const Login();
        } else {
          // Si no, muestra el wizard
          return const Wizard();
        }
      },
    );
  }
}


