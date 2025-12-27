import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart'; 
import 'package:get/get.dart';
import 'package:hrapp/congfig/app_color.dart';
import 'package:hrapp/views/home_screeen.dart';
import 'package:hrapp/views/signin_screen.dart';
import 'package:hrapp/wigets/gradient_button.dart'; 

class SignupScreen extends StatefulWidget {
  const SignupScreen({super.key});

  @override
  State<SignupScreen> createState() => _SignupScreenState();
}

class _SignupScreenState extends State<SignupScreen> {
  bool isVisible = false;
  bool isLoading = false;
  bool isChecked = false;

  final TextEditingController emailController = TextEditingController();
  final TextEditingController phonenumberController = TextEditingController();
  final TextEditingController companyidController = TextEditingController();
  final TextEditingController passwordController = TextEditingController();
  final TextEditingController confirmPasswordController =
      TextEditingController();
  @override
  void dispose() {
    emailController.dispose();
    phonenumberController.dispose();
    companyidController.dispose();
    passwordController.dispose();
    confirmPasswordController.dispose();
    super.dispose();
  }

  bool isValidEmail(String email) {
    final emailRegex = RegExp(r'^[\w-\.]+@([\w-]+\.)+[\w-]{2,4}$');
    return emailRegex.hasMatch(email);
  }

  Future<void> createAccount() async {
    final usernameemail = emailController.text.trim();
    final phonenumber = phonenumberController.text.trim();
    final companyid = companyidController.text.trim();
    final password = passwordController.text.trim();
    final confirmPassword = confirmPasswordController.text.trim();

    if (usernameemail.isEmpty ||
        password.isEmpty ||
        confirmPassword.isEmpty ||
        companyid.isEmpty ||
        phonenumber.isEmpty) {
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

    if (password != confirmPassword) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Row(
            children: [
              Icon(Icons.highlight_off, color: Colors.white),
              Text("Passwords do not match"),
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
            Text("Account SignUp successfully! 🎉"),
          ],
        ),
        backgroundColor: Colors.green,
        behavior: SnackBarBehavior.floating,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
        duration: const Duration(seconds: 3),
      ),
    );
    setState(() => isLoading = false);

    Get.to(() => HomeScreeen());
  }

  @override
  Widget build(BuildContext context) {
    double screenWidth = MediaQuery.of(context).size.width;
    // double screenHeight = MediaQuery.of(context).size.height;

    return Scaffold(
      // resizeToAvoidBottomInset: true,
      body: SafeArea(
        minimum: EdgeInsets.only(top: 60, right: 30, left: 30, bottom: 30),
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
                      "Work Mate",
                      style: TextStyle(
                        fontSize: 25,
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                    Text(
                      "Register Using Your Credentials",
                      style: TextStyle(
                        fontSize: 15,
                        fontWeight: FontWeight.w500,
                      ),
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
                    "Phone Number",
                    style: TextStyle(
                      color: AppColor.primary,
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                  TextField(
                    controller: phonenumberController,
                    decoration: InputDecoration(
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.all(Radius.circular(8)),
                        borderSide: BorderSide(width: 0),
                      ),
                      prefixIcon: Padding(
                        padding: EdgeInsets.only(left: 15,right: 10),
                        child: Text(
                          "+91",
                          style: TextStyle(
                            fontSize: 18,
                            color: Colors.black, 
                          ),
                        ),
                      ),
                      prefixIconConstraints: BoxConstraints(
                        minWidth: 0,
                        minHeight: 0,
                      ),
                      hintText: "Enter Phone Number",
                    ),
                    keyboardType: TextInputType.phone,
                  ),
                ],
              ),
              Column(
                spacing: 5,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    "Company ID",
                    style: TextStyle(
                      color: AppColor.primary,
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                  TextField(
                    controller: companyidController,
                    decoration: InputDecoration(
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.all(Radius.circular(8)),
                        borderSide: BorderSide(width: 0),
                      ),
                      prefixIconColor: AppColor.primary,
                      prefixIcon: Icon(Icons.card_travel),
                      hintText: "Enter Company ID",
                    ),
                    keyboardType: TextInputType.phone,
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
                ],
              ),
              Column(
                spacing: 5,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    "Conform Password",
                    style: TextStyle(
                      color: AppColor.primary,
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                  TextField(
                    controller: confirmPasswordController,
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
                      hintText: "Conform Password",
                    ),
                    obscureText: !isVisible,
                  ),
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
                      RichText(
                        text: TextSpan(
                          style: TextStyle(
                            fontWeight: FontWeight.w400,
                            color: Colors.black,
                            fontSize: 13,
                          ),
                          children: <InlineSpan>[
                            TextSpan(text: "I agree with "),
                            TextSpan(
                              text: "terms & conditions ",
                              style: TextStyle(
                                fontWeight: FontWeight.bold,
                                color: AppColor.primary,
                              ),
                              // recognizer: TapGestureRecognizer()
                              //   ..onTap = () {
                              //     Get.off(() => SigninScreen());
                              //   },
                            ),
                            TextSpan(text: " and "),
                            TextSpan(
                              text: "privacy policy ",
                              style: TextStyle(
                                fontWeight: FontWeight.bold,
                                color: AppColor.primary,
                              ),
                              // recognizer: TapGestureRecognizer()
                              //   ..onTap = () {
                              //     Get.off(() => SigninScreen());
                              //   },
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ],
              ),

              GestureDetector(
                onTap: isLoading ? null : createAccount,
                child: GradientButton(
                  text: "Sign In",
                  isLoading: isLoading,
                  colors: AppColor.buttonGradient,
                  width: screenWidth * 0.9,
                ),
              ),
              const SizedBox(height: 3),
              // Row(
              //   spacing: 20,
              //   mainAxisAlignment: MainAxisAlignment.center,
              //   crossAxisAlignment: CrossAxisAlignment.center,
              //   children: [
              //     Container(
              //       width: screenWidth * 0.35,
              //       decoration: BoxDecoration(
              //         color: Colors.grey,
              //         border: Border.all(width: 0.5, color: Colors.grey),
              //       ),
              //     ),
              //     Text("OR", style: TextStyle(color: Colors.grey)),
              //     Container(
              //       width: screenWidth * 0.35,
              //       decoration: BoxDecoration(
              //         color: Colors.grey,
              //         border: Border.all(width: 0.5, color: Colors.grey),
              //       ),
              //     ),
              //   ],
              // ),
              // const SizedBox(height: 3),
              // CustomOutlinedButton(
              //   icon: Icons.badge,
              //   text: "Sign in With Employee ID",
              //   borderColor: AppColor.primary,
              //   textColor: AppColor.primary,
              //   borderRadius: 100,
              //   width: screenWidth * 0.9,
              // ),
              // CustomOutlinedButton(
              //   icon: Icons.phone,
              //   text: "Sign in With Phone",
              //   borderColor: AppColor.primary,
              //   textColor: AppColor.primary,
              //   borderRadius: 100,
              //   width: screenWidth * 0.9,
              // ),
              const SizedBox(height: 3),
              RichText(
                text: TextSpan(
                  style: TextStyle(
                    color: Colors.grey,
                    fontWeight: FontWeight.w400, 
                    fontSize: 13,
                  ),
                  children: <InlineSpan>[
                    TextSpan(text: "Aready have an account? "),
                    TextSpan(
                      text: "Sign In Here",
                      style: TextStyle(
                        fontWeight: FontWeight.bold,
                        color: AppColor.primary,
                      ),
                      recognizer: TapGestureRecognizer()
                        ..onTap = () {
                          Get.off(() => SigninScreen());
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
