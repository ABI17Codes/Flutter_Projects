import 'package:flutter/material.dart';
import 'package:foodapp/config/constant/color.dart';
import 'package:foodapp/config/router/router.dart';
import 'package:foodapp/widgets/dot_check_box.dart';
import 'package:foodapp/widgets/line.dart';

class CancelOrder extends StatefulWidget {
  const CancelOrder({super.key});

  @override
  State<CancelOrder> createState() => _CancelOrderState();
}

class _CancelOrderState extends State<CancelOrder> {
  int selectedIndex = -1; // Track which checkbox is selected

  final List<Map<String, String>> addresses = [
    {"title": "Lorem ipsum dolor sit amet"},
    {"title": "Lorem ipsum dolor sit amet"},
    {"title": "Lorem ipsum dolor sit amet"},
    {"title": "Lorem ipsum dolor sit amet"},
    {"title": "Lorem ipsum dolor sit amet"},
  ];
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
                      "Cancel Order",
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
            Flexible(
              child: Container(
                width: double.infinity,
                padding: EdgeInsets.symmetric(horizontal: 30, vertical: 50),

                decoration: BoxDecoration(
                  color: FColor.fontColorLite,
                  borderRadius: BorderRadius.vertical(top: Radius.circular(35)),
                ),
                child: SingleChildScrollView(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        "Lorem ipsum dolor sit amet, consectetur adipiscing elit. Praesent pellentesque congue lorem, vel tincidunt tortor.",
                        style: TextStyle(fontSize: 13),
                      ),
                      ...List.generate(addresses.length, (index) {
                        return Column(
                          children: [
                            Line(color: FColor.primary),
                            ListTile(
                              // contentPadding: EdgeInsets.zero,
                              dense: true,

                              title: Text(
                                addresses[index]["title"]!,
                                style: TextStyle(
                                  // fontWeight: FontWeight.w500,
                                  fontSize: 13,
                                  color: FColor.fontColor,
                                ),
                              ),
                              trailing: DotCheckbox(
                                value: selectedIndex == index,
                                onChanged: (val) {
                                  setState(() {
                                    selectedIndex = index;
                                  });
                                },
                              ),
                            ),
                          ],
                        );
                      }),
                      Line(color: FColor.primary),

                      Column(
                        crossAxisAlignment: CrossAxisAlignment.center,
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Padding(
                            padding: const EdgeInsets.only(top: 10),
                            child: Text(
                              "Others",
                              style: TextStyle(
                                fontWeight: FontWeight.w500,
                                fontSize: 20,
                                color: FColor.fontColor,
                              ),
                            ),
                          ),
                          Padding(
                            padding: const EdgeInsets.symmetric(vertical: 10),
                            child: TextField(
                              // controller: ,
                              style: const TextStyle(fontSize: 14),
                              maxLines: 5,
                              decoration: InputDecoration(
                                hintText: "Other reason...",
                                isDense: true,
                                contentPadding: const EdgeInsets.symmetric(
                                  vertical: 8,
                                  horizontal: 12,
                                ),
                                border: OutlineInputBorder(
                                  borderRadius: BorderRadius.circular(10),
                                  borderSide: BorderSide.none,
                                ),
                                filled: true,
                                fillColor: FColor.secondary.withValues(
                                  alpha: 0.5,
                                ),
                              ),
                            ),
                          ),
                          GestureDetector(
                            onTap: () {
                              Navigator.pushNamed(context, AppRouter.home);
                              ScaffoldMessenger.of(context).showSnackBar(
                                SnackBar(
                                  content: Row(
                                    children: const [
                                      Icon(
                                        Icons.check_circle,
                                        color: Colors.white,
                                      ),
                                      SizedBox(width: 10),
                                      Text(
                                        "Success! You Order Where Cancelled!",
                                      ),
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
                            },
                            child: Container(
                              decoration: BoxDecoration(
                                color: FColor.primary,
                                borderRadius: BorderRadius.circular(20),
                              ),
                              padding: EdgeInsets.only(
                                left: 45,
                                right: 45,
                                top: 10,
                                bottom: 10,
                              ),
                              child: Text(
                                "Submit",
                                style: TextStyle(
                                  fontSize: 18,
                                  color: FColor.fontColorLite,
                                  fontWeight: FontWeight.w500,
                                ),
                              ),
                            ),
                          ),
                        ],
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
