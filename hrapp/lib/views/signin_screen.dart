import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:hrapp/congfig/app_color.dart';
import 'package:hrapp/congfig/bottom_navigation.dart'; 
import 'package:hrapp/views/signup_screen.dart';
import 'package:hrapp/wigets/gradient_button.dart';
import 'package:hrapp/wigets/outlined_button.dart';

class SigninScreen extends StatefulWidget {
  const SigninScreen({super.key});

  @override
  State<SigninScreen> createState() => _SigninScreenState();
}

class _SigninScreenState extends State<SigninScreen> {
  bool isVisible = false;
  bool isLoading = false;
  bool isChecked = false;

  final TextEditingController emailController = TextEditingController();
  final TextEditingController passwordController = TextEditingController();
  @override
  void dispose() {
    emailController.dispose();
    passwordController.dispose();
    super.dispose();
  }

  bool isValidEmail(String email) {
    final emailRegex = RegExp(r'^[\w-\.]+@([\w-]+\.)+[\w-]{2,4}$');
    return emailRegex.hasMatch(email);
  }

  Future<void> loginAccount() async {
    final usernameemail = emailController.text.trim();
    final password = passwordController.text.trim();

    if (usernameemail.isEmpty || password.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Row(
            children: [
              Icon(Icons.highlight_off, color: Colors.white),
              Text("All fields are required"),
            ],
          ),
          backgroundColor: Colors.red,
          behavior: SnackBarBehavior.floating,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(10),
          ),
          duration: const Duration(seconds: 3),
        ),
      );
      return;
    }
    if (!isValidEmail(usernameemail)) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Row(
            children: [
              Icon(Icons.highlight_off, color: Colors.white),
              Text("Please enter a valid email address"),
            ],
          ),
          backgroundColor: Colors.red,
          behavior: SnackBarBehavior.floating,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(10),
          ),
          duration: const Duration(seconds: 3),
        ),
      );
      return;
    }

    setState(() => isLoading = true);

    await Future.delayed(const Duration(seconds: 2));

    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Row(
          children: [
            Icon(Icons.check_circle, color: Colors.white),
            Text("Account Login successfully! 🎉"),
          ],
        ),
        backgroundColor: Colors.green,
        behavior: SnackBarBehavior.floating,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
        duration: const Duration(seconds: 3),
      ),
    );
    setState(() => isLoading = false);

    Get.to(() => BottomNavigation());
  }

  @override
  Widget build(BuildContext context) {
    double screenWidth = MediaQuery.of(context).size.width;
    // double screenHeight = MediaQuery.of(context).size.height;

    return Scaffold(
      resizeToAvoidBottomInset: true,
      body: SafeArea(
        minimum: EdgeInsets.only(top: 60, right: 30, left: 30),
        child: SingleChildScrollView(
          child: Column(
            spacing: 20,
            children: [
              Container(
                alignment: Alignment.center,
                child: Column(
                  spacing: 5,
                  children: [
                    Text(
                      "Sign In",
                      style: TextStyle(fontSize: 25, fontWeight: FontWeight.w500),
                    ),
                    Text(
                      "Sign in to my account",
                      style: TextStyle(fontSize: 15, fontWeight: FontWeight.w500),
                    ),
                  ],
                ),
              ),
              Column(
                spacing: 5,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    "Email",
                    style: TextStyle(
                      color: AppColor.primary,
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                  TextField(
                    controller: emailController,
                    decoration: InputDecoration(
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.all(Radius.circular(8)),
                        borderSide: BorderSide(width: 0),
                      ),
                      prefixIconColor: AppColor.primary,
                      prefixIcon: Icon(Icons.mail_outline),
                      hintText: "Email",
                    ),
                  ),
                ],
              ),
              Column(
                spacing: 5,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    "Password",
                    style: TextStyle(
                      color: AppColor.primary,
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                  TextField(
                    controller: passwordController,
                    decoration: InputDecoration(
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.all(Radius.circular(8)),
                        borderSide: BorderSide(width: 0),
                      ),
                      prefixIconColor: AppColor.primary,
                      suffixIconColor: AppColor.primary,
                      prefixIcon: Icon(Icons.lock),
                      suffixIcon: GestureDetector(
                        onTap: () {
                          setState(() {
                            isVisible = !isVisible;
                          });
                        },
                        child: Icon(
                          isVisible ? Icons.visibility : Icons.visibility_off,
                        ),
                      ),
                      hintText: "Password",
                    ),
                    obscureText: !isVisible,
                  ),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Row(
                        children: [
                          Checkbox(
                            value: isChecked, 
                            activeColor: AppColor.primary, // color when checked
                            onChanged: (bool? value) {
                              setState(() {
                                isChecked = value ?? false;
                              });
                            },
                          ),
                          Text('Remember Me'),
                        ],
                      ),
                      Text(
                        "Forget Password?",
                        style: TextStyle(color: AppColor.primary),
                      ),
                    ],
                  ),
                ],
              ),
          
              GestureDetector(
                onTap: isLoading ? null : loginAccount,
                child: GradientButton(
                  text: "Sign In",
                  isLoading: isLoading,
                  colors: AppColor.buttonGradient,
                  width: screenWidth * 0.9,
                ),
              ),
              const SizedBox(height: 3),
              Row(
                spacing: 20,
                mainAxisAlignment: MainAxisAlignment.center,
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  Container(
                    width: screenWidth * 0.35,
                    decoration: BoxDecoration(
                      color: Colors.grey,
                      border: Border.all(width: 0.5, color: Colors.grey),
                    ),
                  ),
                  Text("OR", style: TextStyle(color: Colors.grey)),
                  Container(
                    width: screenWidth * 0.35,
                    decoration: BoxDecoration(
                      color: Colors.grey,
                      border: Border.all(width: 0.5, color: Colors.grey),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 3),
              CustomOutlinedButton(
                icon: Icons.badge,
                text: "Sign in With Employee ID",
                borderColor: AppColor.primary,
                textColor: AppColor.primary,
                borderRadius: 100,
                width: screenWidth * 0.9,
              ),
              CustomOutlinedButton(
                icon: Icons.phone,
                text: "Sign in With Phone",
                borderColor: AppColor.primary,
                textColor: AppColor.primary,
                borderRadius: 100,
                width: screenWidth * 0.9,
              ),
              const SizedBox(height: 3),
              RichText(
                text: TextSpan(
                  style: TextStyle(
                    color: Colors.grey,
                    fontWeight: FontWeight.w400,
                    fontSize: 13,
                  ),
                  children: <InlineSpan>[
                    TextSpan(text: "Don't have an account? "),
                    TextSpan(
                      text: "Sign Up Here",
                      style: TextStyle(
                        fontWeight: FontWeight.bold,
                        color: AppColor.primary,
                      ),
                      recognizer: TapGestureRecognizer()
                        ..onTap = () {
                          Get.off(() => SignupScreen());
                        },
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
