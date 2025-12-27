// import 'dart:async';
import 'package:flutter/material.dart';
import 'package:foodapp/config/constant/color.dart';
import 'package:foodapp/config/router/router.dart';

// import 'package:foodapp/views/settings_screen.dart';

class WelcomeScreen extends StatefulWidget {
  const WelcomeScreen({super.key});

  @override
  State<WelcomeScreen> createState() => _WelcomeScreenState();
}

class _WelcomeScreenState extends State<WelcomeScreen> {
  // @override
  // void initState() {
  //   super.initState();
  //   Timer(
  //     Duration(seconds: 3),
  //     () => Navigator.pushReplacement(
  //       context,
  //       MaterialPageRoute(builder: (context) => LoginScreen()),
  //     ),
  //   );
  // }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        padding: EdgeInsets.symmetric(horizontal: 70),
        width: double.infinity,
        color: FColor.primary,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.center,
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Image.asset("assets/images/splash2.png"),
            Padding(
              padding: const EdgeInsets.symmetric(vertical: 30),
              child: Text(
                "Lorem ipsum dolor sit amet, consectetur adipiscing elit, sed do eiusmod.",
                style: TextStyle(color: FColor.fontColorLite),
                textAlign: TextAlign.center,
              ),
            ),
            GestureDetector(
              onTap: () {
                Navigator.pushNamed(context, AppRouter.login);
              },
              child: Container(
                decoration: BoxDecoration(
                  color: FColor.secondary,
                  borderRadius: BorderRadius.circular(30),
                ),
                padding: EdgeInsets.symmetric(horizontal: 70, vertical: 10),
                child: Text(
                  "Log In",
                  style: TextStyle(
                    fontSize: 22,
                    color: FColor.primary,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ),
            ),
            SizedBox(height: 5),
            GestureDetector(
              onTap: () {
                Navigator.pushNamed(context, AppRouter.register);
              },
              child: Container(
                decoration: BoxDecoration(
                  color: FColor.secondaryLite,
                  borderRadius: BorderRadius.circular(30),
                ),
                padding: EdgeInsets.symmetric(horizontal: 65, vertical: 10),
                child: Text(
                  "Sign Up",
                  style: TextStyle(
                    fontSize: 22,
                    color: FColor.primary,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
