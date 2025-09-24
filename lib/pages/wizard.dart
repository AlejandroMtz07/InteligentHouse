import 'package:flutter/material.dart';

class Wizard extends StatefulWidget {
  const Wizard({super.key});

  @override
  State<Wizard> createState() => _WizardState();
}

class _WizardState extends State<Wizard> {

  final PageController _pageController = PageController();
  int _currentPage = 0;

  final List<Widget> _pages = [
    const Page(title: 'First step',content: 'First step')
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Stack(
        children: <Widget>[
        ],
      ),
    );
  }
}

class Page extends StatelessWidget {
  const Page({super.key, required title, required content});

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Padding(
        padding: EdgeInsets.all(40.0),
        child: Column(
          
        ),
      ),
    );
  }
}