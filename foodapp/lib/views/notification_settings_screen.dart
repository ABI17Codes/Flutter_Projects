import 'package:flutter/material.dart';
import 'package:foodapp/config/constant/color.dart';

class NotificationSettingsScreen extends StatefulWidget {
  const NotificationSettingsScreen({super.key});

  @override
  State<NotificationSettingsScreen> createState() =>
      _NotificationSettingsScreenState();
}

class _NotificationSettingsScreenState
    extends State<NotificationSettingsScreen> {
  bool isSwitched = false;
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
                    padding: EdgeInsets.symmetric(horizontal: 20),
                    child: Text(
                      "Notification Settings",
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
                        title: Text(
                          "General Notification",
                          style: TextStyle(
                            color: FColor.fontColor,
                            fontSize: 20,
                            fontWeight: FontWeight.w500,
                            wordSpacing: 2,
                          ),
                        ),
                        trailing: Switch(
                          value: isSwitched,
                          onChanged: (value) {
                            setState(() {
                              isSwitched = value;
                            });
                          },
                          activeThumbColor: FColor.fontColorLite,
                          activeTrackColor: FColor.primaryLite,
                          inactiveThumbColor: FColor.fontColorLite,
                          inactiveTrackColor: FColor.primary,
                          padding: EdgeInsets.all(0),
                          trackOutlineWidth: WidgetStateProperty.all(0),
                        ),
                      ),
                      ListTile(
                        contentPadding: EdgeInsets.zero,
                        title: Text(
                          "General Notification",
                          style: TextStyle(
                            color: FColor.fontColor,
                            fontSize: 20,
                            fontWeight: FontWeight.w500,
                            wordSpacing: 2,
                          ),
                        ),
                        trailing: Switch(
                          value: isSwitched,
                          onChanged: (value) {
                            setState(() {
                              isSwitched = value;
                            });
                          },
                          activeThumbColor: FColor.fontColorLite,
                          activeTrackColor: FColor.primaryLite,
                          inactiveThumbColor: FColor.fontColorLite,
                          inactiveTrackColor: FColor.primary,
                          padding: EdgeInsets.all(0),
                          trackOutlineWidth: WidgetStateProperty.all(0),
                        ),
                      ),

                      ListTile(
                        contentPadding: EdgeInsets.zero,
                        title: Text(
                          "General Notification",
                          style: TextStyle(
                            color: FColor.fontColor,
                            fontSize: 20,
                            fontWeight: FontWeight.w500,
                            wordSpacing: 2,
                          ),
                        ),
                        trailing: Switch(
                          value: isSwitched,
                          onChanged: (value) {
                            setState(() {
                              isSwitched = value;
                            });
                          },
                          activeThumbColor: FColor.fontColorLite,
                          activeTrackColor: FColor.primaryLite,
                          inactiveThumbColor: FColor.fontColorLite,
                          inactiveTrackColor: FColor.primary,
                          padding: EdgeInsets.all(0),
                          trackOutlineWidth: WidgetStateProperty.all(0),
                        ),
                      ),

                      ListTile(
                        contentPadding: EdgeInsets.zero,
                        title: Text(
                          "General Notification",
                          style: TextStyle(
                            color: FColor.fontColor,
                            fontSize: 20,
                            fontWeight: FontWeight.w500,
                            wordSpacing: 2,
                          ),
                        ),
                        trailing: Switch(
                          value: isSwitched,
                          onChanged: (value) {
                            setState(() {
                              isSwitched = value;
                            });
                          },
                          activeThumbColor: FColor.fontColorLite,
                          activeTrackColor: FColor.primaryLite,
                          inactiveThumbColor: FColor.fontColorLite,
                          inactiveTrackColor: FColor.primary,
                          padding: EdgeInsets.all(0),
                          trackOutlineWidth: WidgetStateProperty.all(0),
                        ),
                      ),

                      ListTile(
                        contentPadding: EdgeInsets.zero,
                        title: Text(
                          "General Notification",
                          style: TextStyle(
                            color: FColor.fontColor,
                            fontSize: 20,
                            fontWeight: FontWeight.w500,
                            wordSpacing: 2,
                          ),
                        ),
                        trailing: Switch(
                          value: isSwitched,
                          onChanged: (value) {
                            setState(() {
                              isSwitched = value;
                            });
                          },
                          activeThumbColor: FColor.fontColorLite,
                          activeTrackColor: FColor.primaryLite,
                          inactiveThumbColor: FColor.fontColorLite,
                          inactiveTrackColor: FColor.primary,
                          padding: EdgeInsets.all(0),
                          trackOutlineWidth: WidgetStateProperty.all(0),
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
