import 'package:eduapp/config/colors/app_colors.dart';
import 'package:flutter/material.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Column(
        children: [
          Stack(
            // fit:StackFit.loose,
            clipBehavior: Clip.none,
            alignment: AlignmentGeometry.bottomCenter,
            children: [
              Container(
                padding: EdgeInsets.symmetric(horizontal: 20, vertical: 50),
                color: AppColors.primary,
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            "Hi, Kirstin",
                            style: TextStyle(
                              fontSize: 30,
                              color: Colors.white,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                          Text(
                            "Let's start learning",
                            style: TextStyle(
                              fontSize: 17,
                              color: Colors.white,
                              fontWeight: FontWeight.w400,
                            ),
                          ),
                        ],
                      ),
                    ),
                    Image(
                      image: AssetImage("assets/images/profile.png"),
                      width: 50,
                      fit: BoxFit.cover,
                    ),
                  ],
                ),
              ),
              Positioned(
                bottom: -50,
                top: 130,
                child: Container(
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(10),
                    
                  ),
                  width: MediaQuery.of(context).size.width * 0.8,
                  height: MediaQuery.of(context).size.width * 0.3,
                ),
              ),
            ],
          ),
          Container(
            margin: EdgeInsets.only(top: 80),
            child: Column(children: [Text("data")])),
        ],
      ),
    );
  }
}
