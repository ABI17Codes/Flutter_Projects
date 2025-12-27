import 'package:flutter/material.dart';
import 'package:foodapp/config/constant/color.dart';
import 'package:foodapp/config/router/router.dart';
import 'package:foodapp/widgets/build_label.dart';
import 'package:foodapp/widgets/build_text_field.dart';
import 'package:foodapp/widgets/date_picker.dart';

class RegisterScreen extends StatefulWidget {
  const RegisterScreen({super.key});

  @override
  State<RegisterScreen> createState() => _RegisterScreenState();
}

class _RegisterScreenState extends State<RegisterScreen> {
  bool _isObscurePassword = true;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      resizeToAvoidBottomInset: true,
      body: Container(
        color: const Color(0xFFF5CB58),
        child: Column(
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Padding(
                  padding: const EdgeInsets.only(
                    top: 80,
                    right: 60,
                    left: 60,
                    bottom: 30,
                  ),
                  child: Text(
                    "New Account",
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 35,
                      fontWeight: FontWeight.w800,
                    ),
                  ),
                ),
              ],
            ),

            Expanded(
              child: Container(
                padding: const EdgeInsets.symmetric(
                  horizontal: 30,
                  vertical: 20,
                ),
                decoration: const BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.only(
                    topLeft: Radius.circular(50),
                    topRight: Radius.circular(50),
                  ),
                ),
                width: double.infinity,

                child: SingleChildScrollView(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      BuildLabel(text: "Fullname"),
                      BuildTextField(hint: "Abishek S", readOnly: false),

                      BuildLabel(text: "Email or Mobile Number"),
                      BuildTextField(
                        hint: "example@example.com",
                        readOnly: false,
                      ),

                      BuildLabel(text: "Password"),
                      _buildPasswordField(
                        "*************",
                        obscure: _isObscurePassword,
                        toggle: () {
                          setState(() {
                            _isObscurePassword = !_isObscurePassword;
                          });
                        },
                      ),

                      BuildLabel(text: "Date Of Birth"),
                      DatePicker(),

                      BuildLabel(text: "Mobile Number"),
                      BuildTextField(hint: "+91 9876543210", readOnly: false),

                      const SizedBox(height: 20),
                      Padding(
                        padding: const EdgeInsets.symmetric(horizontal: 85),
                        child: RichText(
                          textAlign: TextAlign.center,
                          text: TextSpan(
                            style: TextStyle(
                              fontSize: 12,
                              fontWeight: FontWeight.w500,
                              color: Colors.black,
                            ),
                            children: [
                              TextSpan(text: "By continuing, you agree to"),
                              TextSpan(
                                text: " Terms of Use",
                                style: TextStyle(color: FColor.primary),
                              ),
                              TextSpan(text: " and "),
                              TextSpan(
                                text: " Privacy Policy.",
                                style: TextStyle(color: FColor.primary),
                              ),
                            ],
                          ),
                        ),
                      ),

                      const SizedBox(height: 10),
                      GestureDetector(
                        onTap: () {
                          Navigator.pushNamed(context, AppRouter.home);
                        },
                        child: Container(
                          margin: const EdgeInsets.symmetric(horizontal: 60),
                          alignment: Alignment.center,
                          decoration: BoxDecoration(
                            color: FColor.primary,
                            borderRadius: BorderRadius.circular(30),
                          ),
                          padding: const EdgeInsets.symmetric(
                            horizontal: 70,
                            vertical: 10,
                          ),
                          child: Text(
                            "Sign Up",
                            style: TextStyle(
                              fontSize: 22,
                              color: FColor.fontColorLite,
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                        ),
                      ),
                      const SizedBox(height: 5),
                      Center(
                        child: Text(
                          "or sign up with",
                          style: TextStyle(
                            fontSize: 12,
                            fontWeight: FontWeight.w500,
                          ),
                        ),
                      ),
                      const SizedBox(height: 5),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Container(
                            padding: EdgeInsets.all(5),
                            decoration: BoxDecoration(
                              color: FColor.primaryLite,
                              borderRadius: BorderRadius.circular(10),
                            ),
                            child: Image(
                              image: AssetImage("assets/images/Gmail.png"),
                              color: FColor.primary,
                            ),
                          ),
                          const SizedBox(width: 20),
                          Container(
                            padding: EdgeInsets.all(5),
                            decoration: BoxDecoration(
                              color: FColor.primaryLite,
                              borderRadius: BorderRadius.circular(10),
                            ),
                            child: Image(
                              image: AssetImage("assets/images/Facebook.png"),
                              color: FColor.primary,
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 10),
                      GestureDetector(
                        onTap: () {
                          Navigator.pushNamed(context, AppRouter.login);
                        },
                        child: Padding(
                          padding: const EdgeInsets.symmetric(horizontal: 70),
                          child: RichText(
                            textAlign: TextAlign.center,
                            text: TextSpan(
                              style: TextStyle(
                                fontSize: 14,
                                fontWeight: FontWeight.w500,
                                color: Colors.black,
                              ),
                              children: [
                                TextSpan(text: "Already have an account? "),
                                TextSpan(
                                  text: " Log In",
                                  style: TextStyle(color: FColor.primary),
                                ),
                              ],
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildPasswordField(
    String hint, {
    required bool obscure,
    required VoidCallback toggle,
  }) {
    return TextField(
      style: const TextStyle(fontSize: 18),
      obscureText: obscure,
      decoration: InputDecoration(
        hintText: hint,
        isDense: true,
        contentPadding: const EdgeInsets.symmetric(
          vertical: 13,
          horizontal: 15,
        ),
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(10),
          borderSide: BorderSide.none,
        ),
        filled: true,
        fillColor: FColor.secondaryLite,
        suffixIcon: IconButton(
          onPressed: toggle,
          icon: Icon(obscure ? Icons.visibility_off : Icons.remove_red_eye),
        ),
      ),
    );
  }
}
