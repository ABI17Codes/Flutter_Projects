import 'package:flutter/material.dart';
import 'package:foodapp/config/constant/color.dart';
import 'package:foodapp/config/router/router.dart';
import 'package:foodapp/views/best_seller_screen.dart';
import 'package:foodapp/views/filter_screen.dart';
import 'package:foodapp/widgets/best_seller.dart';
import 'package:foodapp/widgets/category_item.dart';
import 'package:foodapp/widgets/home_icon.dart';
import 'package:foodapp/widgets/line.dart';
import 'package:foodapp/widgets/open_drawer.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});
  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  final _searchController = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      resizeToAvoidBottomInset: false,
      endDrawer: ClipRRect(
        borderRadius: const BorderRadius.horizontal(left: Radius.circular(90)),
        child: Drawer(
          clipBehavior: Clip.antiAlias,
          backgroundColor: FColor.primary,

          child: ListView(
            children: [
              Container(
                margin: EdgeInsets.only(left: 25, top: 40, bottom: 30),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.start,
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: [
                    Image(
                      image: AssetImage('assets/images/profile.png'),
                      width: 60,

                      fit: BoxFit.cover,
                    ),
                    const SizedBox(width: 20),
                    Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          "John Smith",
                          style: TextStyle(
                            color: FColor.fontColorLite,
                            fontSize: 30,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                        Text(
                          "Loremipsum@email.com",
                          style: TextStyle(
                            color: FColor.fontColorLite,
                            fontWeight: FontWeight.w400,
                            fontSize: 13,
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),

              OpenDrawer(
                icon: Icons.shopping_bag_outlined,
                name: "My Orders",
                onTap: () {
                  Navigator.pop(context);
                  Navigator.pushNamed(context, AppRouter.order);
                },
              ),

              Line(color: FColor.fontColorLite),

              OpenDrawer(
                icon: Icons.person_2_outlined,
                name: "My Profile",
                onTap: () {
                  Navigator.pop(context);
                  Navigator.pushNamed(context, AppRouter.profile);
                },
              ),

              Line(color: FColor.fontColorLite),

              OpenDrawer(
                icon: Icons.location_on_outlined,
                name: "Delivery Address",
                onTap: () {
                  Navigator.pop(context);
                  Navigator.pushNamed(context, AppRouter.deliveryaddress);
                },
              ),

              Line(color: FColor.fontColorLite),

              OpenDrawer(
                icon: Icons.payment_outlined,
                name: "Payment Methods",
                onTap: () {
                  Navigator.pop(context);
                  Navigator.pushNamed(context, AppRouter.paymentmethod);
                },
              ),

              Line(color: FColor.fontColorLite),

              OpenDrawer(
                icon: Icons.call_outlined,
                name: "Contact Us",
                onTap: () {
                  Navigator.pop(context);
                  Navigator.pushNamed(context, AppRouter.contactus);
                },
              ),

              Line(color: FColor.fontColorLite),

              OpenDrawer(
                icon: Icons.question_answer_outlined,
                name: "Help & FAQs",
                onTap: () {
                  Navigator.pop(context);
                  Navigator.pushNamed(context, AppRouter.profile);
                },
              ),

              Line(color: FColor.fontColorLite),

              OpenDrawer(
                icon: Icons.settings_outlined,
                name: "Settings",
                onTap: () {
                  Navigator.pop(context);
                  Navigator.pushNamed(context, AppRouter.setting);
                },
              ),

              Line(color: FColor.fontColorLite),

              OpenDrawer(
                icon: Icons.logout_outlined,
                name: "Logout",
                onTap: () {
                  showDialog(
                    context: context,
                    builder: (context) {
                      return Align(
                        alignment: Alignment.bottomCenter,
                        child: SizedBox(
                          // width: double.infinity,
                          height: MediaQuery.of(context).size.height * 0.25,

                          child: AlertDialog(
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(25),
                            ),
                            backgroundColor: FColor.fontColorLite,
                            insetPadding: EdgeInsets.all(0),
                            actionsAlignment: MainAxisAlignment.center,
                            actionsPadding: EdgeInsets.only(
                              bottom: 40,
                              top: 10,
                            ),
                            titlePadding: EdgeInsets.symmetric(
                              horizontal: 50,
                              vertical: 25,
                            ),
                            title: Text(
                              "Are you sure you want to logout?",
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
                                  foregroundColor: FColor.fontColorLite,
                                  padding: EdgeInsets.symmetric(
                                    horizontal: 35,
                                    vertical: 5,
                                  ),
                                ),
                                onPressed: () {
                                  Navigator.of(context).pop();
                                  Navigator.of(context).pop();
                                },
                                child: Text(
                                  "Yes, Logout",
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
              // },
              // ),
            ],
          ),
        ),
      ),
      body: Container(
        color: FColor.secondary,
        child: Column(
          children: [
            Container(
              padding: const EdgeInsets.only(
                right: 10,
                left: 10,
                top: 60,
                bottom: 5,
              ),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Expanded(
                    child: SizedBox(
                      child: TextField(
                        controller: _searchController,
                        style: const TextStyle(fontSize: 14),
                        decoration: InputDecoration(
                          hintText: "Search...",
                          isDense: true,
                          contentPadding: const EdgeInsets.symmetric(
                            vertical: 8,
                            horizontal: 12,
                          ),
                          suffixIcon: GestureDetector(
                            onTap: () {
                              Navigator.push(context, MaterialPageRoute(builder: (context)=>FilterScreen()));
                            },
                            child: Container(
                              margin: const EdgeInsets.all(6),
                              decoration: BoxDecoration(
                                color: FColor.primary,
                                borderRadius: BorderRadius.circular(100),
                              ),
                              child: const Icon(
                                Icons.tune,
                                color: Colors.white,
                                size: 18,
                              ),
                            ),
                          ),
                          border: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(10),
                            borderSide: BorderSide.none,
                          ),
                          filled: true,
                          fillColor: Colors.white,
                        ),
                      ),
                    ),
                  ),
                  const SizedBox(width: 8),

                  Builder(
                    builder: (context) => HomeIcon(
                      icon: Icons.add_shopping_cart,
                      onTap: () {
                        // Scaffold.of(context).openEndDrawer();
                        Navigator.pushNamed(context, AppRouter.cart);
                      },
                    ),
                  ),
                  const SizedBox(width: 4),
                  Builder(
                    builder: (context) => HomeIcon(
                      icon: Icons.notifications_none_outlined,
                      onTap: () {
                        // Scaffold.of(context).openEndDrawer();
                        Navigator.pushNamed(context, AppRouter.notification);
                      },
                    ),
                  ),
                  const SizedBox(width: 4),
                  Builder(
                    builder: (context) => HomeIcon(
                      icon: Icons.person_2_outlined,
                      onTap: () {
                        Scaffold.of(context).openEndDrawer();
                      },
                    ),
                  ),
                ],
              ),
            ),

            Container(
              padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 20),
              alignment: Alignment.centerLeft,
              child: const Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    "Good Morning!",
                    style: TextStyle(
                      fontSize: 32,
                      color: FColor.fontColorLite,
                      fontWeight: FontWeight.w900,
                    ),
                  ),
                  // SizedBox(height: 4),
                  Text(
                    "Rise And Shine! It's Breakfast Time",
                    style: TextStyle(
                      fontSize: 14,
                      fontWeight: FontWeight.bold,
                      color: FColor.primary,
                      wordSpacing: 2,
                    ),
                  ),
                ],
              ),
            ),

            Expanded(
              child: Container(
                padding: EdgeInsets.symmetric(horizontal: 20, vertical: 20),
                decoration: const BoxDecoration(
                  color: FColor.fontColorLite,
                  borderRadius: BorderRadius.vertical(top: Radius.circular(35)),
                ),
                child: Column(
                  children: [
                    Container(
                      padding: EdgeInsets.symmetric(vertical: 5),
                      child: Column(
                        children: [
                          Row(
                            mainAxisAlignment: MainAxisAlignment.center,
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              CategoryItem(
                                icon: Icons.tapas_outlined,
                                name: "Snacks",
                              ),
                              const SizedBox(width: 18),
                              CategoryItem(
                                icon: Icons.restaurant_outlined,
                                name: "Meal",
                              ),
                              const SizedBox(width: 18),
                              CategoryItem(
                                icon: Icons.person_2_outlined,
                                name: "Vegan",
                              ),
                              const SizedBox(width: 18),
                              CategoryItem(
                                icon: Icons.icecream_outlined,
                                name: "Dessert",
                              ),
                              const SizedBox(width: 18),
                              CategoryItem(
                                icon: Icons.sports_bar_outlined,
                                name: "Drinks",
                              ),
                            ],
                          ),
                        ],
                      ),
                    ),

                    //For Line
                    Line(color: FColor.primaryLite),

                    Container(
                      margin: EdgeInsets.symmetric(horizontal: 15, vertical: 5),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        crossAxisAlignment: CrossAxisAlignment.center,
                        children: [
                          Text(
                            "Best Seller",
                            style: TextStyle(
                              fontSize: 22,
                              fontWeight: FontWeight.bold,
                              color: FColor.fontColor,
                            ),
                          ),
                          GestureDetector(
                            onTap: () {
                              Navigator.push(
                                context,
                                MaterialPageRoute(
                                  builder: (context) => BestSellerScreen(),
                                ),
                              );
                            },
                            child: Row(
                              children: [
                                Text(
                                  "View All",
                                  style: TextStyle(
                                    fontSize: 14,
                                    color: FColor.primary,
                                    fontWeight: FontWeight.w600,
                                  ),
                                ),
                                Icon(
                                  Icons.arrow_right_outlined,
                                  color: FColor.primary,
                                  size: 25,
                                  // fontWeight: FontWeight.w100,
                                ),
                              ],
                            ),
                          ),
                        ],
                      ),
                    ),

                    Container(
                      margin: EdgeInsets.symmetric(vertical: 10),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                        crossAxisAlignment: CrossAxisAlignment.center,
                        children: [
                          BestSeller(
                            img: 'assets/images/img.png',
                            amount: "20.20",
                          ),
                          BestSeller(
                            img: 'assets/images/img3.png',
                            amount: "20.20",
                          ),
                          BestSeller(
                            img: 'assets/images/img2.png',
                            amount: "20.20",
                          ),
                          BestSeller(
                            img: 'assets/images/img4.png',
                            amount: "20.20",
                          ),
                        ],
                      ),
                    ),

                    SizedBox(
                      height: 100,
                      child: ListView(
                        scrollDirection: Axis.horizontal,
                        children: List.generate(
                          10,
                          (index) => Container(
                            width: 120,
                            margin: const EdgeInsets.all(8),
                            decoration: BoxDecoration(
                              color: FColor.primaryLite,
                              borderRadius: BorderRadius.circular(12),
                            ),
                            child: Center(child: Text("Item ${index + 1}")),
                          ),
                        ),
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
