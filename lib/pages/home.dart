import 'package:flutter/material.dart';
import 'package:uni_application/pages/login.dart';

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
          color: Colors.white,
          onPressed: (){
            Navigator.of(context).push(MaterialPageRoute(builder: (context)=>const Login()));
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
