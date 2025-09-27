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
        content: RichText(
          text: TextSpan(
            text: 'to your app for bluetooth devices control',
            style: TextStyle(color: Colors.black),
          )
        ),
        isLastPage: false,
        onNext: () => _pageController.nextPage(
          duration: const Duration(milliseconds: 300),
          curve: Curves.easeIn,
        ),
      ),
      Page(
        title: 'Second step',
        content: RichText(
          text: TextSpan(
            text: 'Open the ',
            style: TextStyle(color: Colors.black),
            children: [
              TextSpan(text: 'Bluetooth configuration',style: TextStyle(fontWeight: FontWeight.bold)),
              WidgetSpan(child: Icon(Icons.bluetooth))
            ]
          )
        ),
        isLastPage: false,
        onNext: () => _pageController.nextPage(
          duration: const Duration(milliseconds: 300),
          curve: Curves.easeIn,
        ),
      ),
      Page(
        title: 'Second step',
        content: RichText(
          textAlign: TextAlign.center,
          text: TextSpan(
            text: 'Turn on the device to pair ',
            style: TextStyle(color: Colors.black),
            children: [
              TextSpan(
                text: '\nusually called HC-05',
                style: TextStyle(backgroundColor: const Color.fromARGB(255, 209, 209, 209))
              )
            ]
          )
        ),
        isLastPage: false,
        onNext: () => _pageController.nextPage(
          duration: const Duration(milliseconds: 300),
          curve: Curves.easeIn,
        ),
      ),
      Page(
        title: 'Third step ',
        content: RichText(
          textAlign: TextAlign.center,
          text: TextSpan(
            text: 'Select the HC-05 device, and enter the password ',
            style: TextStyle(color: Colors.black),
            children: [
              TextSpan(text: '0000', style: TextStyle(fontWeight: FontWeight.bold)),
              TextSpan(text: ' or '),
              TextSpan(text: '1234', style: TextStyle(fontWeight: FontWeight.bold)),
            ]
          )
        ),
        isLastPage: false,
        onNext: () => _pageController.nextPage(
          duration: const Duration(milliseconds: 300),
          curve: Curves.easeIn,
        ),
      ),
      Page(
        title: 'Fourth step',
        content: RichText(
          textAlign: TextAlign.center,
          text: TextSpan(
            text: 'Get in the app and begin to use your new device',
            style: TextStyle(color: Colors.black),
          )
        ),
        isLastPage: false,
        onNext: () => _pageController.nextPage(
          duration: const Duration(milliseconds: 300),
          curve: Curves.easeIn,
        ),
      ),
      Page(
        title: 'Thanks for your atention',
        content: RichText(
          text: TextSpan(
            text: 'Begin to use your device',
            style: TextStyle(color: Colors.black),
          )
        ),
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
  final RichText content;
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
            content,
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