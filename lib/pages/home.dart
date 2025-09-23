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
          'Inteligent \n   greenhouse',
          style: TextStyle(color: Colors.white, fontSize: 25),
        ),
        leading: IconButton(
          color: Colors.black,
          onPressed: () {
            Navigator.pushReplacementNamed(context, '/login');
          },
          icon: Icon(Icons.arrow_back),
        ),
      ),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Container(
              color: Colors.transparent,
              constraints: BoxConstraints(minHeight: 30, minWidth: 200),
              child: ElevatedButton(
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.grey,
                  padding: EdgeInsets.all(15),
                  shape: BeveledRectangleBorder(
                    borderRadius: BorderRadiusGeometry.circular(10),
                  ),
                ),
                onPressed: () {
                  Navigator.pushNamed(context, '/devices');
                },
                child: Text(
                  'Devices',
                  style: TextStyle(fontSize: 20, letterSpacing: 5, color: Colors.white),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
