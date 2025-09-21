import 'package:flutter/material.dart';

class Login extends StatelessWidget {
  const Login({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        decoration: BoxDecoration(
          gradient: LinearGradient(
            colors: [Colors.blueGrey,Colors.white],
            begin: Alignment.topRight,
            end: Alignment.bottomLeft
          )
        ),
        child: Center(
          child: Text('Text for login'),
        ),
      ),
    );
  }
}