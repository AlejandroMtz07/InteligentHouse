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

    //Wizard pages list.
    final List<Widget> pages = [
      Page(
        title: 'Welcome',
        content: 'Control your devices with this app',
        isLastPage: false,
        onNext: () => _pageController.nextPage(
          duration: const Duration(milliseconds: 300),
          curve: Curves.easeIn,
        ),
      ),
      Page(
        title: 'First step',
        content: 'Turn on the device',
        isLastPage: false,
        onNext: () => _pageController.nextPage(
          duration: const Duration(milliseconds: 300),
          curve: Curves.easeIn,
        ),
      ),
      Page(
        title: 'Second step',
        content: 'Go to "bluetooth configuration"',
        isLastPage: false,
        onNext: () => _pageController.nextPage(
          duration: const Duration(milliseconds: 300),
          curve: Curves.easeIn,
        ),
      ),
      Page(
        title: 'Third step ',
        content: 'Select the device "HC-05" and pair',
        isLastPage: false,
        onNext: () => _pageController.nextPage(
          duration: const Duration(milliseconds: 300),
          curve: Curves.easeIn,
        ),
      ),
      Page(
        title: 'Fourth step',
        content: 'Enter the default password 1234 or 0000',
        isLastPage: false,
        onNext: () => _pageController.nextPage(
          duration: const Duration(milliseconds: 300),
          curve: Curves.easeIn,
        ),
      ),
      Page(
        title: 'Last step',
        content: 'Begin to use the device in the app',
        isLastPage: true,
        onNext: _completeOnboarding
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
                    icon: const Icon(Icons.check),
                    style: ElevatedButton.styleFrom(
                      elevation: 10,
                      shadowColor: Colors.blue,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadiusGeometry.circular(10)
                      ),
                      backgroundColor: Colors.amber
                    ),
                    onPressed: onNext,
                    label: const Text("Finish", style: TextStyle(color: Colors.white),),
                  )
                : ElevatedButton.icon(
                    icon: Icon(Icons.arrow_forward),
                    style: ElevatedButton.styleFrom(
                      elevation: 10,
                      shadowColor: Colors.blue,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadiusGeometry.circular(10)
                      ),
                      backgroundColor: Colors.white
                    ),
                    onPressed: onNext,
                    label: Text('Next'),
                  ),
          ],
        ),
      ),
    );
  }
}
