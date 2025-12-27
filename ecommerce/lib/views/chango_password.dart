import 'package:ecommerce/congfig/app_color.dart';
import 'package:ecommerce/congfig/bottom_navigation.dart'; 
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';

class ChangoPassword extends StatefulWidget {
  const ChangoPassword({super.key});

  @override
  State<ChangoPassword> createState() => _ChangoPasswordState();
}

class _ChangoPasswordState extends State<ChangoPassword> {
  bool isVisible = false;
  bool isLoading = false;
 
  final TextEditingController passwordController = TextEditingController();
  final TextEditingController confirmPasswordController =
      TextEditingController();
  @override
  void dispose() { 
    passwordController.dispose();
    confirmPasswordController.dispose();
    super.dispose();
  }


  Future<void> createAccount() async { 
    final password = passwordController.text.trim();
    final confirmPassword = confirmPasswordController.text.trim();

    if ( password.isEmpty || confirmPassword.isEmpty) {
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
            Text("Account Pssword Changed successfully! 🎉"),
          ],
        ),
        backgroundColor: Colors.green,
        behavior: SnackBarBehavior.floating,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
        duration: const Duration(seconds: 3),
      ),
    );
    setState(() => isLoading = false);
    Navigator.push(
      context,
      MaterialPageRoute(builder: (context) => BottomNavigation(initialIndex: 4,)),
    );
  }

  @override
  Widget build(BuildContext context) {
    double screenWidth = MediaQuery.of(context).size.width;
    double screenHeight = MediaQuery.of(context).size.height;
    return Scaffold(
      body: SafeArea(
        minimum: EdgeInsets.all(40),
        child: SingleChildScrollView(
          child: Column(
            children: [
              Padding(
                padding: const EdgeInsets.only(top: 20),
                child: Text(
                  "Change Password",
                  style: TextStyle(fontSize: 45, fontWeight: FontWeight.bold),
                ),
              ), 
              SizedBox(height: 30),
              TextField(
                controller: passwordController,
                decoration: InputDecoration(
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.all(Radius.circular(8.0)),
                  ),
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
              SizedBox(height: 30),
              TextField(
                controller: confirmPasswordController,
                decoration: InputDecoration(
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.all(Radius.circular(8.0)),
                  ),
                  fillColor: Colors.grey,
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
              SizedBox(height: 40),
              GestureDetector(
                onTap: isLoading ? null : createAccount,
                child: Container(
                  height: screenWidth * 0.15,
                  width: screenHeight * 0.35,
                  alignment: Alignment.center,
                  decoration: BoxDecoration(
                    color: AppColor.primary,
                    borderRadius: BorderRadius.circular(5),
                  ),
                  child: isLoading
                      ? SizedBox(
                          child: CircularProgressIndicator(
                            color: Colors.white,
                            strokeWidth: 3,
                          ),
                        )
                      : Text(
                          "Change Password",
                          style: TextStyle(
                            color: Colors.white,
                            fontWeight: FontWeight.bold,
                            fontSize: 20,
                          ),
                          textAlign: TextAlign.center,
                        ),
                ),
              ), 
            ],
          ),
        ),
      ),
    );
  }
}