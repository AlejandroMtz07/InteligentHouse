import 'package:flutter/material.dart';
import 'package:uni_application/data/devices.dart';
import 'package:uni_application/pages/home.dart';
import 'package:uni_application/pages/login.dart';
import 'package:uni_application/pages/register.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      theme: ThemeData(fontFamily: 'Poppins', scaffoldBackgroundColor: Colors.blueGrey),
      routes: {
        '/register': (context) => const Register(),
        '/login': (context) => const Login(),
        '/home': (context) => const Home(),
        '/devices': (context) => const BluetoothDevicesPage()
      },
      home: Login()
    );
  }
}


