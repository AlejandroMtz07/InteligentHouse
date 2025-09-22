import 'package:flutter/material.dart';

class Home extends StatelessWidget {
  const Home({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        toolbarHeight: 100,
        backgroundColor: Colors.white,
        centerTitle: true,
        title: Text(
          'Inteligent greenhouse',
          style: TextStyle(
            color: Colors.black
          ),
        ),
        actions: [
          
        ],
      ),
    );
  }
}