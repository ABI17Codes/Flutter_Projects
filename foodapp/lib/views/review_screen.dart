import 'package:flutter/material.dart';
import 'package:foodapp/config/constant/color.dart';

class ReviewScreen extends StatefulWidget {
  const ReviewScreen({super.key});

  @override
  State<ReviewScreen> createState() => _ReviewScreenState();
}

class _ReviewScreenState extends State<ReviewScreen> {
  int _rating = 0;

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
                      "Leave a Review",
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
                    crossAxisAlignment: CrossAxisAlignment.center,
                    // mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Image(image: AssetImage("./assets/images/img7.png")),
                      const SizedBox(height: 20),
                      Text(
                        "Chicken Curry",
                        style: TextStyle(
                          fontWeight: FontWeight.bold,
                          color: FColor.fontColor,
                          fontSize: 25,
                        ),
                      ),
                      const SizedBox(height: 15),

                      Container(
                        padding: EdgeInsets.all(5),
                        child: Text(
                          "We'd love to know what you think of your dish.",
                          style: TextStyle(
                            fontWeight: FontWeight.w400,
                            color: FColor.fontColor,
                            fontSize: 22,
                          ),
                          textAlign: TextAlign.center,
                        ),
                      ),
                      const SizedBox(height: 15),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: List.generate(5, (index) {
                          return IconButton(
                            icon: Icon(
                              index < _rating ? Icons.star : Icons.star_border,
                              color: FColor.primary,
                              size: 40,
                            ),
                            onPressed: () {
                              setState(() {
                                _rating = index + 1;
                              });
                            },
                          );
                        }),
                      ),
                      const SizedBox(height: 15),
                      Text(
                        "Leave us your comment!",
                        style: TextStyle(
                          fontWeight: FontWeight.w400,
                          color: FColor.fontColor,
                          fontSize: 22,
                        ),
                      ),
                      const SizedBox(height: 10),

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
                            fillColor: FColor.secondary.withValues(alpha: 0.5),
                          ),
                        ),
                      ),
                      SizedBox(height: 40),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          GestureDetector(
                            onTap: () {
                              print("click");
                            },
                            child: Container(
                              decoration: BoxDecoration(
                                color: FColor.primaryLite,
                                borderRadius: BorderRadius.circular(20),
                              ),
                              padding: EdgeInsets.only(
                                left: 50,
                                right: 50,
                                top: 4,
                                bottom: 4,
                              ),
                              child: Text(
                                "Cancel",
                                style: TextStyle(
                                  fontSize: 18,
                                  color: FColor.primary,
                                  fontWeight: FontWeight.w500,
                                ),
                              ),
                            ),
                          ),
                          GestureDetector(
                            onTap: () {
                              Navigator.pop(context);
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
                                        "Success! Thank You FOr Your Review!",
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
                              decoration: BoxDecoration(
                                color: FColor.primary,
                                borderRadius: BorderRadius.circular(20),
                              ),
                              padding: EdgeInsets.only(
                                left: 50,
                                right: 50,
                                top: 4,
                                bottom: 4,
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
