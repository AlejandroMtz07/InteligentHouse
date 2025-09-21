import 'package:flutter/material.dart';

class Home extends StatelessWidget {
  const Home({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        toolbarHeight: 100,
        backgroundColor: Colors.green,
        centerTitle: true,
        title: Text(
          'Inteligent greenhouse',
          style: TextStyle(
            color: Colors.white
          ),
        ),
        actions: [
          
        ],
      ),
    );
  }
}