import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

class Wizard extends StatefulWidget {
  const Wizard({super.key});

  @override
  State<Wizard> createState() => _WizardState();
}

class _WizardState extends State<Wizard> {
  final PageController _pageController = PageController();
  int _currentPage = 0;

  @override
  Widget build(BuildContext context) {
    final List<Widget> pages = [
      Page(
        title: 'Welcome',
        content: 'Welcome to the app',
        isLastPage: false,
        onNext: () => _pageController.nextPage(
          duration: const Duration(milliseconds: 300),
          curve: Curves.easeIn,
        ),
      ),
      Page(
        title: 'First step',
        content: 'This is the first step',
        isLastPage: false,
        onNext: () => _pageController.nextPage(
          duration: const Duration(milliseconds: 300),
          curve: Curves.easeIn,
        ),
      ),
      Page(
        title: 'Second step',
        content: 'This is the second step',
        isLastPage: true,
        onNext: _completeOnboarding,
      ),
    ];

    return Scaffold(
      body: Stack(
        children: <Widget>[
          PageView.builder(
            controller: _pageController,
            itemCount: pages.length,
            onPageChanged: (int page) {
              setState(() {
                _currentPage = page;
              });
            },
            itemBuilder: (context, index) {
              return pages[index];
            },
          ),
          Positioned(
            bottom: 20,
            left: 20,
            right: 20,
            child: Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: List<Widget>.generate(pages.length, (index) {
                return AnimatedContainer(
                  duration: const Duration(milliseconds: 300),
                  height: 10,
                  width: _currentPage == index ? 30 : 10,
                  margin: const EdgeInsets.symmetric(horizontal: 5),
                  decoration: BoxDecoration(
                    color: _currentPage == index ? Colors.blue : Colors.grey,
                    borderRadius: BorderRadius.circular(5),
                  ),
                );
              }),
            ),
          ),
        ],
      ),
    );
  }

  void _completeOnboarding() async {
    //Set the variable in the shared preferences
    final prefs = await SharedPreferences.getInstance();
    await prefs.setBool('onboarding_completed', true);

    if (!mounted) return;
    //Navigate when the wizard is done
    Navigator.of(context).pushReplacementNamed('/login');
  }
}

class Page extends StatelessWidget {
  final String title;
  final String content;
  final bool isLastPage;
  final VoidCallback onNext;

  const Page({
    super.key,
    required this.title,
    required this.content,
    required this.isLastPage,
    required this.onNext,
  });

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Padding(
        padding: const EdgeInsets.all(40.0),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: <Widget>[
            Text(
              title,
              style: const TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: 20.0),
            Text(
              content,
              style: const TextStyle(fontSize: 16.0),
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: 40.0),
            isLastPage
                ? ElevatedButton.icon(
                    onPressed: onNext,
                    icon: const Icon(Icons.check),
                    label: const Text("Finish"),
                  )
                : ElevatedButton.icon(
                    onPressed: onNext,
                    icon: const Icon(Icons.arrow_forward),
                    label: const Text("Next"),
                  ),
          ],
        ),
      ),
    );
  }
}
