import 'package:flutter/material.dart';
import 'package:foodapp/config/constant/color.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:foodapp/config/router/router.dart';
import 'package:foodapp/widgets/build_label.dart';
import 'package:foodapp/widgets/build_text_field.dart';

class AddNewAddress extends StatefulWidget {
  const AddNewAddress({super.key});

  @override
  State<AddNewAddress> createState() => _AddNewAddressState();
}

class _AddNewAddressState extends State<AddNewAddress> {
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
                      // Navigator.pop(context);
                      Navigator.pushNamed(context, AppRouter.deliveryaddress);
                    },
                  ),
                  Padding(
                    padding: EdgeInsets.symmetric(horizontal: 40),
                    child: Text(
                      "Add New Address",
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
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      SizedBox(height: 10),
                      Center(
                        child: SvgPicture.asset(
                          'assets/icons/homeicon.svg',
                          height: 80,
                          width: 66,
                        ),
                      ),
                      SizedBox(height: 40),
                      BuildLabel(text: "Name"),
                      BuildTextField(hint: "Abishek S", readOnly: false),
                      SizedBox(height: 20),

                      BuildLabel(text: "Address"),
                      BuildTextField(
                        hint: "778 Locust View Drive Oaklanda, CA",
                        readOnly: false,
                      ),
                      SizedBox(height: 20),
                      GestureDetector(
                        onTap: () {
                          Navigator.pushNamed(
                            context,
                            AppRouter.deliveryaddress,
                          );
                          ScaffoldMessenger.of(context).showSnackBar(
                            SnackBar(
                              content: Row(
                                children: const [
                                  Icon(Icons.check_circle, color: Colors.white),
                                  SizedBox(width: 10),
                                  Text(
                                    "Success! Your New Address has been Added.",
                                  ),
                                ],
                              ),
                              backgroundColor: Colors.green,
                              behavior: SnackBarBehavior.floating,
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(10),
                              ),
                              duration: const Duration(seconds: 3),
                            ),
                          );
                        },
                        child: Container(
                          margin: EdgeInsets.symmetric(
                            horizontal: 90,
                            vertical: 70,
                          ),
                          alignment: Alignment.center,
                          decoration: BoxDecoration(
                            color: FColor.primary,
                            borderRadius: BorderRadius.circular(30),
                          ),
                          padding: EdgeInsets.symmetric(vertical: 3),
                          child: Text(
                            "Apply",
                            style: TextStyle(
                              fontSize: 18,
                              color: FColor.fontColorLite,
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
