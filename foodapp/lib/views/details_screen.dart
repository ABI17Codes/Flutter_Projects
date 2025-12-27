import 'package:flutter/material.dart';
import 'package:foodapp/config/constant/color.dart';
import 'package:foodapp/widgets/dot_check_box.dart';
import 'package:foodapp/widgets/line.dart';

class DetailsScreen extends StatefulWidget {
  const DetailsScreen({super.key});

  @override
  State<DetailsScreen> createState() => _DetailsScreenState();
}

class _DetailsScreenState extends State<DetailsScreen> {
  int selectedIndex = -1;
  final List<Map<String, String>> cart = [
    {"title": "Guacamole", "prize": "4.00"},
    {"title": "Jalapeños", "prize": "2.00"},
    {"title": "Ground Beef", "prize": "3.00"},
    {"title": "Pico de Gallo", "prize": "5.00"},
  ];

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
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        "Mexican Appetizer",
                        style: TextStyle(
                          color: FColor.fontColor,
                          fontSize: 20,
                          fontWeight: FontWeight.w900,
                          letterSpacing: 1,
                        ),
                      ),
                      Container(
                        padding: EdgeInsets.symmetric(
                          horizontal: 4,
                          vertical: 0,
                        ),
                        decoration: BoxDecoration(
                          color: FColor.primary,
                          borderRadius: BorderRadius.circular(8),
                        ),
                        child: Row(
                          spacing: 2,
                          children: [
                            Text(
                              "5.0",
                              style: TextStyle(
                                fontWeight: FontWeight.w500,
                                color: FColor.fontColorLite,
                                fontSize: 12,
                              ),
                            ),
                            Icon(Icons.star, size: 12, color: FColor.secondary),
                          ],
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
            Expanded(
              child: Container(
                width: double.infinity,
                padding: EdgeInsets.symmetric(horizontal: 30, vertical: 30),
                decoration: BoxDecoration(
                  color: FColor.fontColorLite,
                  borderRadius: BorderRadius.vertical(top: Radius.circular(35)),
                ),
                child: SingleChildScrollView(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Center(
                        child: Image(
                          image: AssetImage("./assets/images/dimg.png"),
                        ),
                      ),

                      Line(color: FColor.primaryLite),

                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Text(
                            "\$50.00",
                            style: TextStyle(
                              fontSize: 25,
                              fontWeight: FontWeight.bold,
                              color: FColor.primary,
                            ),
                          ),
                          Row(
                            children: [
                              IconButton(
                                onPressed: () {},
                                icon: Icon(
                                  Icons.remove_circle,
                                  color: FColor.primary,
                                  size: 30,
                                ),
                              ),
                              Text("2", style: TextStyle(fontSize: 20)),
                              IconButton(
                                onPressed: () {},
                                icon: Icon(
                                  Icons.add_circle,
                                  color: FColor.primary,
                                  size: 30,
                                ),
                              ),
                            ],
                          ),
                        ],
                      ),
                      Line(color: FColor.primaryLite),

                      Text(
                        "Tortilla Chips With Toppins",
                        style: TextStyle(
                          fontSize: 17,
                          color: FColor.fontColor,
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                      SizedBox(height: 5),
                      Text(
                        "Lorem ipsum dolor sit amet, consectetur adipiscing elit,sed do eiusmod tempor incididunt ut labore.",
                        style: TextStyle(
                          fontSize: 14,
                          color: FColor.fontColor,
                          fontWeight: FontWeight.w400,
                        ),
                      ),
                      SizedBox(height: 20),
                      Text(
                        "Toppings",
                        style: TextStyle(
                          fontSize: 20,
                          color: FColor.fontColor,
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                      Column(
                        children: List.generate(cart.length, (index) {
                          return Column(
                            children: [
                              ListTile(
                                contentPadding: EdgeInsets.all(0),
                                leading: Text(
                                  cart[index]["title"]!,
                                  style: TextStyle(
                                    fontSize: 14,
                                    color: FColor.fontColor,
                                    fontWeight: FontWeight.w400,
                                  ),
                                ),

                                title: Row(
                                  children: [
                                    Expanded(
                                      child: Line(color: FColor.primaryLite),
                                    ),
                                    Text(
                                      cart[index]["prize"].toString(),
                                      style: TextStyle(
                                        fontSize: 14,
                                        color: FColor.fontColor,
                                        fontWeight: FontWeight.w400,
                                      ),
                                    ),
                                  ],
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
                            ],
                          );
                        }),
                      ),
                      GestureDetector(
                        onTap: () {
                          // Navigator.pushNamed(
                          //   context,
                          //   AppRouter.addnewpaymentmethod,
                          // );
                        },
                        child: Container(
                          margin: EdgeInsets.symmetric(
                            horizontal: 70,
                            vertical: 10,
                          ),
                          alignment: Alignment.center,
                          decoration: BoxDecoration(
                            color: FColor.primary,
                            borderRadius: BorderRadius.circular(30),
                          ),
                          padding: EdgeInsets.symmetric(vertical: 5),
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              Icon(
                                Icons.shopping_bag_outlined,
                                color: FColor.fontColorLite,
                              ),
                              Text(
                                "Add To Card",
                                style: TextStyle(
                                  fontSize: 18,
                                  color: FColor.fontColorLite,
                                  fontWeight: FontWeight.w400,
                                ),
                              ),
                            ],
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
