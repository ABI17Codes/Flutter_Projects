import 'package:ecommerce/congfig/app_color.dart';
import 'package:ecommerce/views/login_screen.dart';
import 'package:flutter/material.dart';
import 'package:introduction_screen/introduction_screen.dart';

class OnboardingScreen extends StatefulWidget {
  const OnboardingScreen({super.key});

  @override
  State<OnboardingScreen> createState() => _OnboardingScreenState();
}

class _OnboardingScreenState extends State<OnboardingScreen> {
  @override
  Widget build(BuildContext context) {
    const pageDecoration = PageDecoration(
      titleTextStyle: TextStyle(fontSize: 28.0, fontWeight: FontWeight.w700),
      bodyTextStyle: TextStyle(fontSize: 16.0, color: Colors.grey),
      bodyPadding: EdgeInsets.symmetric(horizontal: 5),
      pageColor: Colors.white,
      imagePadding: EdgeInsets.zero,
      pageMargin: EdgeInsets.only(top: 100),
      titlePadding: EdgeInsets.only(top: 10, bottom: 10),
      safeArea: 0,
    );

    return Scaffold(
      body: Stack(
        children: [
          IntroductionScreen(
            pages: [
              PageViewModel(
                title: "Choose Products",
                body:
                    "Amet minim mollit non deserunt ullamco est sit aliqua dolor do amet sint. Velit officia consequat duis enim velit mollit.",
                image: Image.asset("assets/images/ob.jpg"),
                decoration: pageDecoration,
              ),
              PageViewModel(
                title: "Make Payment",
                body:
                    "Amet minim mollit non deserunt ullamco est sit aliqua dolor do amet sint. Velit officia consequat duis enim velit mollit.",
                image: Image.asset("assets/images/ob1.jpg"),
                decoration: pageDecoration,
              ),
              PageViewModel(
                title: "Get Started",
                body:
                    "Amet minim mollit non deserunt ullamco est sit aliqua dolor do amet sint. Velit officia consequat duis enim velit mollit.",
                image: Image.asset("assets/images/ob2.jpg"),
                decoration: pageDecoration,
              ),
            ],
      
            globalBackgroundColor: Colors.white,
            controlsMargin: EdgeInsets.symmetric(horizontal: 0, vertical: 10),
            showBackButton: true,
            back: Text(
              "Prev",
              style: TextStyle(
                fontWeight: FontWeight.w500,
                color: Colors.grey,
                fontSize: 17,
              ),
            ),
            next: const Text(
              "Next",
              style: TextStyle(
                fontWeight: FontWeight.w600,
                color: AppColor.primary,
                fontSize: 17,
              ),
            ),
            done: const Text(
              "Get Started",
              style: TextStyle(
                fontWeight: FontWeight.w500,
                color: AppColor.primary,
                fontSize: 17,
              ),
            ),
            dotsDecorator: const DotsDecorator(
              activeColor: Colors.black,
              size: Size(8.0, 8.0),
              activeSize: Size(40, 8.0),
              activeShape: RoundedRectangleBorder(
                borderRadius: BorderRadius.all(Radius.circular(25.0)),
              ),
            ),
      
            onDone: () {
              Navigator.push(
                context,
                PageRouteBuilder(
                  transitionDuration: const Duration(milliseconds: 500),
                  pageBuilder: (context, animation, secondaryAnimation) =>
                      const LoginScreen(),
      
                  transitionsBuilder:
                      (context, animation, secondaryAnimation, child) {
                        return Align(
                          alignment: Alignment.center,
                          child: SizeTransition(
                            sizeFactor: animation,
                            child: child,
                          ),
                        );
                      },
                ),
              );
            },
          ),
          Positioned(
            top: 50,
            right: 16,
            child: GestureDetector(
              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (context) => LoginScreen()),
                );
              },
              child: Text(
                "Skip",
                style: TextStyle(
                  color: Colors.black,
                  fontWeight: FontWeight.bold,
                  fontSize: 20,
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
