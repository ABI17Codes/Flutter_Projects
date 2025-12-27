import 'package:flutter/material.dart';
import 'package:foodapp/config/constant/color.dart';

class ContactusScreen extends StatefulWidget {
  const ContactusScreen({super.key});

  @override
  State<ContactusScreen> createState() => _ContactusScreenState();
}

class _ContactusScreenState extends State<ContactusScreen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        color: FColor.secondary,
        child: Column(
          children: [
            Container(
              padding: const EdgeInsets.only(
                right: 20,
                left: 20,
                top: 70,
                bottom: 0,
              ),
              child: ListTile(
                contentPadding: EdgeInsets.all(0),
                leading: IconButton(
                  icon: Icon(
                    Icons.arrow_back_ios_new,
                    color: FColor.primary,
                    size: 25,
                  ),
                  onPressed: () {
                    Navigator.pop(context);
                  },
                ),
                title: Padding(
                  padding: EdgeInsets.symmetric(horizontal: 45),
                  child: Text(
                    "Contact Us",
                    style: TextStyle(
                      color: FColor.fontColorLite,
                      fontSize: 28,
                      fontWeight: FontWeight.w900,
                      wordSpacing: 1,
                    ),
                  ),
                ),
                subtitle: Padding(
                  padding: EdgeInsets.symmetric(horizontal: 35),
                  child: Text(
                    "How Can We Help You?",
                    style: TextStyle(
                      color: FColor.primary,
                      fontSize: 15,
                      fontWeight: FontWeight.w700,
                      wordSpacing: 1,
                    ),
                  ),
                ),
              ),
            ),
            Expanded(
              child: Container(
                width: double.infinity,
                padding: EdgeInsets.symmetric(horizontal: 40, vertical: 20),
                decoration: BoxDecoration(
                  color: FColor.fontColorLite,
                  borderRadius: BorderRadius.vertical(top: Radius.circular(35)),
                ),
                child: Column(
                  spacing: 10,
                  children: [
                    ListTile(
                      contentPadding: EdgeInsets.all(0),
                      leading: Image(
                        image: AssetImage("assets/images/customerservice.png"),
                      ),
                      title: Text(
                        "Customer service",
                        style: TextStyle(
                          color: FColor.fontColor,
                          fontSize: 18,
                          fontWeight: FontWeight.w900,
                          wordSpacing: 1,
                        ),
                      ),
                      trailing: IconButton(
                        icon: Icon(
                          Icons.keyboard_arrow_down,
                          color: FColor.primary,
                          size: 25,
                        ),
                        onPressed: () {
                          Navigator.pop(context);
                        },
                      ),
                    ),
                    ListTile(
                      contentPadding: EdgeInsets.all(0),
                      leading: Image(
                        image: AssetImage("assets/images/website.png"),
                      ),
                      title: Text(
                        "Website",
                        style: TextStyle(
                          color: FColor.fontColor,
                          fontSize: 18,
                          fontWeight: FontWeight.w900,
                          wordSpacing: 1,
                        ),
                      ),
                      trailing: IconButton(
                        icon: Icon(
                          Icons.keyboard_arrow_down,
                          color: FColor.primary,
                          size: 25,
                        ),
                        onPressed: () {
                          Navigator.pop(context);
                        },
                      ),
                    ),
                    ListTile(
                      contentPadding: EdgeInsets.all(0),
                      leading: Image(
                        image: AssetImage("assets/images/WhatApp.png"),
                      ),
                      title: Text(
                        "Whatsapp",
                        style: TextStyle(
                          color: FColor.fontColor,
                          fontSize: 18,
                          fontWeight: FontWeight.w900,
                          wordSpacing: 1,
                        ),
                      ),
                      trailing: IconButton(
                        icon: Icon(
                          Icons.keyboard_arrow_down,
                          color: FColor.primary,
                          size: 25,
                        ),
                        onPressed: () {
                          Navigator.pop(context);
                        },
                      ),
                    ),
                    ListTile(
                      contentPadding: EdgeInsets.all(0),
                      leading: Image(
                        image: AssetImage("assets/images/Facebook2.png"),
                      ),
                      title: Text(
                        "Facebook",
                        style: TextStyle(
                          color: FColor.fontColor,
                          fontSize: 18,
                          fontWeight: FontWeight.w900,
                          wordSpacing: 1,
                        ),
                      ),
                      trailing: IconButton(
                        icon: Icon(
                          Icons.keyboard_arrow_down,
                          color: FColor.primary,
                          size: 25,
                        ),
                        onPressed: () {
                          Navigator.pop(context);
                        },
                      ),
                    ),
                    ListTile(
                      contentPadding: EdgeInsets.all(0),
                      leading: Image(
                        image: AssetImage("assets/images/Instagram.png"),
                      ),
                      title: Text(
                        "Instagram",
                        style: TextStyle(
                          color: FColor.fontColor,
                          fontSize: 18,
                          fontWeight: FontWeight.w900,
                          wordSpacing: 1,
                        ),
                      ),
                      trailing: IconButton(
                        icon: Icon(
                          Icons.keyboard_arrow_down,
                          color: FColor.primary,
                          size: 25,
                        ),
                        onPressed: () {
                          Navigator.pop(context);
                        },
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
