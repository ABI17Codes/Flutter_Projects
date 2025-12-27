import 'package:flutter/material.dart';
import 'package:foodapp/config/constant/color.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:foodapp/config/router/router.dart';
import 'package:foodapp/widgets/dot_check_box.dart';
import 'package:foodapp/widgets/line.dart';

class DeliveryAddress extends StatefulWidget {
  const DeliveryAddress({super.key});

  @override
  State<DeliveryAddress> createState() => _DeliveryAddressState();
}

class _DeliveryAddressState extends State<DeliveryAddress> {
  int selectedIndex = -1; // Track which checkbox is selected

  final List<Map<String, String>> addresses = [
    {"title": "My Home", "subtitle": "778 Locust View Drive Oakland, CA"},
    {"title": "Office", "subtitle": "123 Market Street San Francisco, CA"},
    {"title": "Other", "subtitle": "456 Pine Street Los Angeles, CA"},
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
                      "Delivery Address",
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
                                  'assets/icons/homeicon.svg',
                                  height: 25.0,
                                  width: 25.0,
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
                                subtitle: Text(
                                  addresses[index]["subtitle"]!,
                                  style: TextStyle(
                                    color: FColor.fontColor,
                                    fontSize: 13,
                                    fontWeight: FontWeight.w400,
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
                          Navigator.pushNamed(context, AppRouter.addnewaddress);
                        },
                        child: Container(
                          margin: EdgeInsets.symmetric(horizontal: 70,vertical: 70),
                          alignment: Alignment.center,
                          decoration: BoxDecoration(
                            color: FColor.primaryLite,
                            borderRadius: BorderRadius.circular(30),
                          ),
                          padding: EdgeInsets.symmetric(
                            vertical: 5,
                          ),
                          child: Text(
                            "Add New Address",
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
