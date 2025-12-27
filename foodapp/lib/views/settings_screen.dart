import 'package:flutter/material.dart';
import 'package:foodapp/config/constant/color.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:foodapp/config/router/router.dart';
import 'package:foodapp/views/notification_settings_screen.dart';
import 'package:foodapp/views/password_settings_screen.dart';

class SettingsScreen extends StatefulWidget {
  const SettingsScreen({super.key});

  @override
  State<SettingsScreen> createState() => _SettingsScreenState();
}

class _SettingsScreenState extends State<SettingsScreen> {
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
                      "Settings",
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
                padding: EdgeInsets.symmetric(horizontal: 40, vertical: 40),
                width: double.infinity,
                decoration: BoxDecoration(
                  color: FColor.fontColorLite,
                  borderRadius: BorderRadius.vertical(top: Radius.circular(35)),
                ),
                child: SingleChildScrollView(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    // mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      ListTile(
                        contentPadding: EdgeInsets.zero,
                        // visualDensity: VisualDensity(horizontal: 4),
                        leading: SizedBox(
                          height: 35,
                          width: 35,
                          child: SvgPicture.asset(
                            'assets/icons/NotificationIcon.svg',
                            // alignment: Alignment.center,
                            // fit: BoxFit.fill,
                          ),
                        ),
                        title: Text(
                          "Notification Settings",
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
                            Navigator.push(
                              context,
                              MaterialPageRoute(
                                builder: (context) =>
                                    NotificationSettingsScreen(),
                              ),
                            );
                          },
                        ),
                      ),
                      ListTile(
                        contentPadding: EdgeInsets.all(0),
                        // dense: true,
                        // visualDensity: VisualDensity(horizontal: 4),
                        leading: SizedBox(
                          height: 35,
                          width: 35,
                          child: SvgPicture.asset('assets/icons/Key.svg'),
                        ),
                        title: Text(
                          "Password Settings",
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
                            Navigator.push(
                              context,
                              MaterialPageRoute(
                                builder: (context) => PasswordSettingsScreen(),
                              ),
                            );
                          },
                        ),
                      ),
                      ListTile(
                        contentPadding: EdgeInsets.all(0),
                        // visualDensity: VisualDensity(horizontal: 4),
                        leading: SizedBox(
                          width: 35,
                          height: 35,
                          child: SvgPicture.asset('assets/icons/UserIcon.svg'),
                        ),
                        title: Text(
                          "Delete Account",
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
                            showDialog(
                              context: context,
                              builder: (context) {
                                return Align(
                                  alignment: Alignment.bottomCenter,
                                  child: SizedBox(
                                    // width: double.infinity,
                                    height:
                                        MediaQuery.of(context).size.height *
                                        0.25,
                                    child: AlertDialog(
                                      shape: RoundedRectangleBorder(
                                        borderRadius: BorderRadius.circular(25),
                                      ),
                                      backgroundColor: FColor.fontColorLite,
                                      insetPadding: EdgeInsets.all(0),
                                      actionsAlignment:
                                          MainAxisAlignment.center,
                                      actionsPadding: EdgeInsets.only(
                                        bottom: 40,
                                        top: 10,
                                      ),
                                      titlePadding: EdgeInsets.symmetric(
                                        horizontal: 50,
                                        vertical: 25,
                                      ),
                                      title: Text(
                                        "Are you sure you want to Delete your Account?",
                                        style: TextStyle(
                                          fontSize: 25,
                                          fontWeight: FontWeight.w600,
                                        ),
                                        textAlign: TextAlign.center,
                                      ),

                                      actions: [
                                        ElevatedButton(
                                          style: ElevatedButton.styleFrom(
                                            backgroundColor: FColor.primaryLite,
                                            foregroundColor: FColor.primary,
                                            padding: EdgeInsets.symmetric(
                                              horizontal: 40,
                                              vertical: 5,
                                            ),
                                          ),
                                          onPressed: () {
                                            Navigator.of(context).pop();
                                          },
                                          child: Text(
                                            "Cancel",
                                            style: TextStyle(fontSize: 20),
                                          ),
                                        ),
                                        SizedBox(width: 2),
                                        ElevatedButton(
                                          style: ElevatedButton.styleFrom(
                                            backgroundColor: FColor.primary,
                                            foregroundColor:
                                                FColor.fontColorLite,
                                            padding: EdgeInsets.symmetric(
                                              horizontal: 35,
                                              vertical: 5,
                                            ),
                                          ),
                                          onPressed: () {
                                            Navigator.pushNamed(context, AppRouter.login);
                                          },
                                          child: Text(
                                            "Yes, Delete",
                                            style: TextStyle(fontSize: 20),
                                          ),
                                        ),
                                      ],
                                    ),
                                  ),
                                );
                              },
                            );
                          },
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
