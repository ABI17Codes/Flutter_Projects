import 'package:flutter/material.dart';
import 'package:hrapp/congfig/app_color.dart';

class ProfileScreen extends StatefulWidget {
  const ProfileScreen({super.key});

  @override
  State<ProfileScreen> createState() => _ProfileScreenState();
}

class _ProfileScreenState extends State<ProfileScreen> {
  @override
  Widget build(BuildContext context) {
    double screenWidth = MediaQuery.of(context).size.width;

    return Scaffold(
      backgroundColor: AppColor.primary,
      body: SafeArea(
        minimum: EdgeInsets.only(top: 50, right: 20, left: 20, bottom: 30), 
        child: SingleChildScrollView(
          child: Container(
            child: Column(
              children: [
                Row(children: [
                  Container(
                    color: Colors.white,
                    child: Icon(Icons.arrow_back),
                  ),
                  Text("My Profile")]),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
