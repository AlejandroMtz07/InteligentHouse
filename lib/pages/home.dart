import 'package:flutter/material.dart';

class Home extends StatelessWidget {
  const Home({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        toolbarHeight: 100,
        backgroundColor: Colors.blueGrey,
        centerTitle: true,
        title: Text(
          'Inteligent greenhouse',
          style: TextStyle(color: Colors.white, fontSize: 25),
        ),
        leading: IconButton(
          color: Colors.black,
          onPressed: (){
            Navigator.pushReplacementNamed(context, '/login');
          }, 
          icon: Icon(Icons.arrow_back)
        ),
      ),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text('Text in the center', style: TextStyle(color: Colors.white)),
          ],
        ),
      ),
    );
  }
}
