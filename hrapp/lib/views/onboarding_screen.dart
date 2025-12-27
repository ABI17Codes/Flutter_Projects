import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:hrapp/congfig/app_color.dart';
import 'package:hrapp/views/signin_screen.dart';
import 'package:hrapp/views/signup_screen.dart';
import 'package:hrapp/wigets/gradient_button.dart';
import 'package:hrapp/wigets/outlined_button.dart';

class OnboardingScreen extends StatefulWidget {
  const OnboardingScreen({super.key});

  @override
  _OnboardingScreenState createState() => _OnboardingScreenState();
}

class _OnboardingScreenState extends State<OnboardingScreen> {
  final int _numPages = 4;
  final PageController _pageController = PageController(initialPage: 0);
  int _currentPage = 0;

  // Build page indicator dots
  List<Widget> _buildPageIndicator() {
    List<Widget> list = [];
    for (int i = 0; i < _numPages; i++) {
      list.add(i == _currentPage ? _indicator(true) : _indicator(false));
    }
    return list;
  }

  // Custom indicator dot
  Widget _indicator(bool isActive) {
    return AnimatedContainer(
      duration: Duration(milliseconds: 150),
      margin: EdgeInsets.symmetric(horizontal: 4),
      height: 5.0,
      width: isActive ? 35 : 15,
      decoration: BoxDecoration(
        color: isActive ? AppColor.primary : Colors.grey[300],
        borderRadius: BorderRadius.all(Radius.circular(12)),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    double screenWidth = MediaQuery.of(context).size.width;
    // double screenHeight = MediaQuery.of(context).size.height;

    return Scaffold(
      body: Container(
        decoration: BoxDecoration(
          color: AppColor.primary,
          gradient: LinearGradient(
            tileMode: TileMode.decal,
            begin: Alignment.topCenter,
            end: Alignment.center,
            stops: [0.2, 0.3, 0.3, 0.2, 1],
            colors: [
              // AppColor.primary,
              AppColor.primary,
              AppColor.primary,
              AppColor.primary,
              AppColor.primary,
              Colors.white,
            ],
          ),
        ),
        child: Padding(
          padding: const EdgeInsets.only(bottom: 40, right: 20, left: 20),
          child: Column(
            children: [
              Expanded(
                flex: 1,
                child: PageView.builder(
                  physics: ClampingScrollPhysics(),
                  controller: _pageController,
                  onPageChanged: (int page) {
                    setState(() {
                      _currentPage = page;
                    });
                  },
                  itemCount: _numPages,
                  itemBuilder: (context, position) {
                    return _buildOnboardingPage(position);
                  },
                ),
              ),
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: _buildPageIndicator(),
              ),
              const SizedBox(height: 30.0),
              _currentPage != _numPages - 1
                  ? Column(
                      spacing: 10,
                      children: [
                        GestureDetector(
                          onTap: () {
                            _pageController.nextPage(
                              duration: Duration(milliseconds: 300),
                              curve: Curves.ease,
                            );
                          },
                          child: GradientButton(
                            text: "Next",
                            colors: AppColor.buttonGradient,
                            width: screenWidth * 0.9,
                          ),
                        ),

                        GestureDetector(
                          onTap: () {
                            _pageController.jumpToPage(3);
                          },
                          child: CustomOutlinedButton(
                            text: "Skip",
                            width: screenWidth * 0.9,
                            borderColor: AppColor.primary,
                            textColor: AppColor.primary,
                            borderRadius: 200,
                          ),
                        ),
                      ],
                    )
                  : Column(
                      spacing: 10,
                      children: [
                        GestureDetector(
                          onTap: () {
                            Get.to(() => SigninScreen());
                          },
                          child: GradientButton(
                            text: "Sign In",
                            colors: AppColor.buttonGradient,
                            width: screenWidth * 0.9,
                          ),
                        ),
                        GestureDetector(
                          onTap: () {
                            Get.to(() => SignupScreen());
                          },
                          child: CustomOutlinedButton(
                            text: "Sign Up",
                            width: screenWidth * 0.9,
                            borderColor: AppColor.primary,
                            textColor: AppColor.primary,
                            borderRadius: 200,
                          ),
                        ),
                      ],
                    ),
            ],
          ),
        ),
      ),
    );
  }

  // Function to build each onboarding page dynamically
  Widget _buildOnboardingPage(int index) {
    String imagePath;
    String title;
    String description;

    switch (index) {
      case 0:
        imagePath = 'assets/images/ob1.png';
        title = 'Welcome to Workmate!';
        description =
            'Make Smart Decisions! Set clear timelines for projects and celebrate your achievements!';
        break;
      case 1:
        imagePath = 'assets/images/ob2.png';
        title = 'Manage Stress Effectively';
        description =
            'Stay Balanced! Track your workload and maintain a healthy stress level with ease.';
        break;
      case 2:
        imagePath = 'assets/images/ob3.png';
        title = 'Plan for Success';
        description =
            'Your Journey Starts Here! Earn achievement badges as you conquer your tasks. Let"s get started!';

        break;
      case 3:
        imagePath = 'assets/images/ob4.png';
        title = 'Navigate Your Work Journey Efficient & Easy';
        description =
            'Increase your work management & career development radically';
        break;
      default:
        imagePath = '';
        title = '';
        description = '';
    }

    return Container(
      margin: EdgeInsets.only(bottom: 30),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.end,
        children: [
          Image.asset(imagePath, fit: BoxFit.contain),
          const SizedBox(height: 40),
          Text(
            title,
            style: TextStyle(
              fontSize: 24.0,
              fontWeight: FontWeight.bold,
              color: Colors.black,
            ),
            textAlign: TextAlign.center,
          ),
          const SizedBox(height: 10.0),
          Text(
            description,
            style: TextStyle(fontSize: 15),
            textAlign: TextAlign.center,
          ),
        ],
      ),
    );
  }
}
