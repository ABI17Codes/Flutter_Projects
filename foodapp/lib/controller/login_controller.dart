import 'package:flutter/material.dart';
import 'package:foodapp/config/router/router.dart';
import 'package:foodapp/model/user_model.dart';

class LoginController {
  final UserModel defaultUser = UserModel(
    email: "email@gmail.com",
    password: "123456",
  );

  void login(BuildContext context, String email, String password) {
    if (email == defaultUser.email && password == defaultUser.password) {
      Navigator.pushNamed(context, AppRouter.home);
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text("Login SuccessFully!"),
          backgroundColor: Colors.green,
          elevation: 10,
          behavior: SnackBarBehavior.floating,
          margin: EdgeInsets.all(5),
        ),
      );
    } else {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text("Invalid Email or Password"),
          backgroundColor: Colors.red,
          elevation: 10,
          behavior: SnackBarBehavior.floating,
          margin: EdgeInsets.all(5),
        ),
      );
    }
  }
}
