import 'package:flutter/material.dart';
import 'package:foodapp/config/constant/color.dart';
import 'package:foodapp/widgets/build_label.dart';
import 'package:foodapp/widgets/build_text_field.dart';
import 'package:foodapp/widgets/date_picker.dart';

class MyProfile extends StatefulWidget {
  const MyProfile({super.key});

  @override
  State<MyProfile> createState() => _MyProfileState();
}

class _MyProfileState extends State<MyProfile> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      resizeToAvoidBottomInset: true,
      body: Container(
        color: FColor.secondary,
        child: Column(
          children: [
            Container(
              padding: const EdgeInsets.only(
                right: 20,
                left: 20,
                top: 60,
                bottom: 30,
              ),
              child: Row(
                children: [
                  IconButton(
                    icon: Icon(
                      Icons.arrow_back_ios_new,
                      color: FColor.primary,
                      size: 25,
                    ),
                    onPressed: () {
                      Navigator.pop(context);
                    },
                  ),
                  Padding(
                    padding: EdgeInsets.symmetric(horizontal: 40),
                    child: Text(
                      "My Profile",
                      style: TextStyle(
                        color: FColor.fontColorLite,
                        fontSize: 25,
                        fontWeight: FontWeight.w900,
                        letterSpacing: 1,
                      ),
                    ),
                  ),
                ],
              ),
            ),
            Expanded(
              child: Container(
                padding: EdgeInsets.symmetric(horizontal: 50, vertical: 20),
                width: double.infinity,
                decoration: BoxDecoration(
                  color: FColor.fontColorLite,
                  borderRadius: BorderRadius.vertical(top: Radius.circular(35)),
                ),
                child: SingleChildScrollView(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Container(
                        alignment: Alignment.center,
                        child: Stack(
                          clipBehavior: Clip.none,
                          children: [
                            Image(
                              image: AssetImage("assets/images/profile2.png"),
                            ),
                            Positioned(
                              right: -10,
                              bottom: -10,
                              child: Container(
                                padding: EdgeInsets.all(6),
                                decoration: BoxDecoration(
                                  color: FColor.primary,
                                  borderRadius: BorderRadius.circular(8),
                                ),
                                child: Image(
                                  image: AssetImage("assets/images/Cam.png"),
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),
                      SizedBox(height: 20),
                      BuildLabel(text: "Fullname"),
                      BuildTextField(hint: "Abishek S",readOnly: false,),
                      SizedBox(height: 20),

                      BuildLabel(text: "Email or Mobile Number"),
                      BuildTextField(hint: "example@example.com",readOnly: false,),
                      SizedBox(height: 20),

                      BuildLabel(text: "Date Of Birth"),
                      
                      DatePicker(),


                      SizedBox(height: 20),
                      BuildLabel(text: "Mobile Number"),
                      BuildTextField(hint: "+91 9876543210",readOnly: false,),
                      
                      SizedBox(height: 20),

                      GestureDetector(
                        onTap: () {
                          ScaffoldMessenger.of(context).showSnackBar(
                            SnackBar(
                              content: Row(
                                children: const [
                                  Icon(Icons.check_circle, color: Colors.white),
                                  SizedBox(width: 10),
                                  Text(
                                    "Success! Your Profile has been Updated.",
                                   ),
                                ],
                              ),
                              backgroundColor: FColor.primary,
                              behavior: SnackBarBehavior.floating,
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(10),
                              ),
                              duration: const Duration(seconds: 3),
                            ),
                          );
                        },
                        child: Container(
                          margin: EdgeInsets.symmetric(horizontal: 50),
                          alignment: Alignment.center,
                          decoration: BoxDecoration(
                            color: FColor.primary,
                            borderRadius: BorderRadius.circular(30),
                          ),
                          padding: EdgeInsets.symmetric(
                            horizontal: 0,
                            vertical: 8,
                          ),
                          child: Text(
                            "Update Profile",
                            style: TextStyle(
                              fontSize: 18,
                              color: FColor.fontColorLite,
                              fontWeight: FontWeight.w600,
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
}
