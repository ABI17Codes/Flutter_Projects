import 'package:flutter/material.dart';
import 'package:foodapp/config/constant/color.dart';
import 'package:foodapp/config/router/router.dart';
import 'package:foodapp/widgets/dot_check_box.dart';
import 'package:foodapp/widgets/line.dart';
import 'package:flutter_svg/flutter_svg.dart';

class PaymentMethods extends StatefulWidget {
  const PaymentMethods({super.key});

  @override
  State<PaymentMethods> createState() => _PaymentMethodsState();
}

class _PaymentMethodsState extends State<PaymentMethods> {
  int selectedIndex = -1; // Track which checkbox is selected

  final List<Map<String, String>> addresses = [
    {"icon": "assets/icons/Cardicon.svg", "title": "*** *** *** 43"},
    {"icon": "assets/icons/Apple.svg", "title": "Apple Play"},
    {"icon": "assets/icons/Paypal.svg", "title": "Paypal"},
    {"icon": "assets/icons/Google-play.svg", "title": "Google Play"},
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      resizeToAvoidBottomInset: true,
      body: Container(
        color: FColor.secondary,
        child: Column(
          children: [
            // Header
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
                      "Payment Methods",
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
            // Address list
            Expanded(
              child: Container(
                padding: EdgeInsets.symmetric(horizontal: 40, vertical: 20),
                width: double.infinity,
                decoration: BoxDecoration(
                  color: FColor.fontColorLite,
                  borderRadius: BorderRadius.vertical(top: Radius.circular(35)),
                ),
                child: SingleChildScrollView(
                  child: Column(
                    children: [
                      Column(
                        children: List.generate(addresses.length, (index) {
                          return Column(
                            children: [
                              // Line(color: FColor.primary),
                              ListTile(
                                contentPadding: EdgeInsets.all(0),
                                leading: SvgPicture.asset(
                                  addresses[index]["icon"]!,
                                  // height: 25.0,
                                  // width: 25.0,
                                ),

                                title: Text(
                                  addresses[index]["title"]!,
                                  style: TextStyle(
                                    color: FColor.fontColor,
                                    fontSize: 20,
                                    fontWeight: FontWeight.w700,
                                    wordSpacing: 1,
                                  ),
                                ),
                                trailing: DotCheckbox(
                                  value: selectedIndex == index,
                                  onChanged: (val) {
                                    setState(() {
                                      selectedIndex = index; // Select this one
                                    });
                                  },
                                ),
                              ),
                              Line(color: FColor.primary),
                            ],
                          );
                        }),
                      ),
                      GestureDetector(
                        onTap: () {
                          Navigator.pushNamed(context, AppRouter.addnewpaymentmethod);
                        },
                        child: Container(
                          margin: EdgeInsets.symmetric(
                            horizontal: 70,
                            vertical: 70,
                          ),
                          alignment: Alignment.center,
                          decoration: BoxDecoration(
                            color: FColor.primaryLite,
                            borderRadius: BorderRadius.circular(30),
                          ),
                          padding: EdgeInsets.symmetric(vertical: 5),
                          child: Text(
                            "Add New Card",
                            style: TextStyle(
                              fontSize: 18,
                              color: FColor.primary,
                              fontWeight: FontWeight.w400,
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
