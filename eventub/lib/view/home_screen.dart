import 'package:eventub/common/events_card.dart';
import 'package:eventub/common/home_category.dart';
import 'package:eventub/config/colors/colors.dart';
import 'package:eventub/config/router/router.dart';
import 'package:flutter/material.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("Current Location", style: TextStyle(fontSize: 15)),
        centerTitle: true,
        backgroundColor: AppColor.primary,
        foregroundColor: AppColor.textdefault,
        // actionsPadding: EdgeInsets.all(10),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.vertical(bottom: Radius.circular(40)),
        ),
        leadingWidth: 100,
        actions: [
          Container(
            margin: EdgeInsets.only(right: 15, top: 10),
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(50),
              color: const Color.fromARGB(36, 255, 255, 255),
            ),
            child: IconButton(
              icon: Icon(
                Icons.notifications_outlined,
                color: Colors.white,
                size: 25,
              ),
              onPressed: () {
                Navigator.pushNamed(context, AppRouter.notification);
              },
            ),
          ),
        ],
        bottom: PreferredSize(
          preferredSize: Size(0, 170),
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 15),
            child: Column(
              children: [
                Container(
                  // color: AppColor.primary,
                  padding: EdgeInsets.only(left: 10, right: 10, bottom: 20),
                  child: Row(
                    children: [
                      Icon(Icons.search, color: Colors.white, size: 30),
                      Container(
                        margin: EdgeInsets.only(left: 8),
                        color: Colors.grey,
                        width: 1,
                        height: 28,
                      ),
                      Expanded(
                        child: Container(
                          padding: EdgeInsets.all(0),
                          child: TextField(
                            keyboardType: TextInputType.text,
                            decoration: InputDecoration(
                              hintText: "Search...",
                              hintStyle: TextStyle(
                                color: Colors.grey,
                                fontSize: 25,
                              ),
                              border: InputBorder.none,
                              contentPadding: EdgeInsets.all(10),
                            ),
                            style: TextStyle(color: Colors.white),
                          ),
                        ),
                      ),
                      TextButton(
                        onPressed: () {
                          showModalBottomSheet(
                            context: context,
                            builder: (BuildContext context) {
                              return Container(
                                height: 200,
                                color: Colors.white,
                                child: Center(
                                  child: Text(
                                    'Hello from the Bottom Sheet!',
                                    style: TextStyle(fontSize: 18),
                                  ),
                                ),
                              );
                            },
                          );
                        },
                        child: Container(
                          padding: EdgeInsets.symmetric(
                            horizontal: 12,
                            vertical: 8,
                          ),
                          decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(20),
                            color: Colors.white.withValues(alpha: 0.1),
                          ),
                          child: Row(
                            spacing: 8,
                            children: [
                              Container(
                                padding: EdgeInsets.all(3),
                                decoration: BoxDecoration(
                                  borderRadius: BorderRadius.circular(20),
                                  color: Colors.white.withValues(alpha: 0.3),
                                ),
                                child: Icon(
                                  Icons.filter_list,
                                  size: 20,
                                  color: AppColor.primary,
                                ),
                              ),
                              Text(
                                "Filters",
                                style: TextStyle(
                                  color: Colors.white,
                                  fontSize: 16,
                                  // fontFamily: 'Poppins',
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
                SingleChildScrollView(
                  scrollDirection: Axis.horizontal,
                  // padding: EdgeInsets.only(left: 25,),
                  // clipBehavior: Clip.none,
                  child: Row(
                    children: [
                      homeCategory(
                        Icons.sports_basketball,
                        "Sports",
                        Colors.red,
                      ),
                      homeCategory(Icons.computer, "Tech", Colors.green),
                      homeCategory(Icons.fastfood, "Food", Colors.orange),
                      homeCategory(Icons.music_note, "Music", Colors.blue),
                      homeCategory(
                        Icons.sports_basketball,
                        "Sports",
                        Colors.greenAccent,
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
        extendBodyBehindAppBar: false,
      drawer: Drawer(
        clipBehavior: Clip.none,
        // backgroundColor: AppColor.primary,
        child: ListView(
          padding: EdgeInsets.all(0),
          // shrinkWrap: true,
          children: [
            Container(
              margin: EdgeInsets.only(top: 40, left: 20),
              child: Column(
                spacing: 15,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Image(
                    image: AssetImage('assets/images/profile.png'),
                    width: 70,
                    fit: BoxFit.fill,
                  ),
                  Text(
                    "Ashfak Sayem",
                    style: TextStyle(fontSize: 22, fontWeight: FontWeight.w600),
                  ),
                ],
              ),
            ),
            SizedBox(height: 20),
            // ListTile(
            //   leading: Icon(Icons.person_2_outlined, size: 35),
            //   title: Text(
            //     'My Profile',
            //     style: TextStyle(
            //       fontSize: 20,
            //       fontWeight: FontWeight.w400,
            //       letterSpacing: -1,
            //       wordSpacing: 2,
            //     ),
            //   ),
            //   onTap: () {
            //     Navigator.pushNamed(context, AppRouter.profile); // Close the drawer
            //   },
            // ),
            SizedBox(height: 5),
            ListTile(
              leading: Stack(
                children: [
                  Icon(Icons.chat_outlined, size: 35),
                  Positioned(
                    right: 0,
                    child: Container(
                      padding: EdgeInsets.symmetric(horizontal: 5),
                      decoration: BoxDecoration(
                        color: AppColor.textprimary,
                        borderRadius: BorderRadius.circular(5)
                      ),
                      child: Text(
                        "5",
                        style: TextStyle(
                          fontSize: 12,
                          // fontWeight: FontWeight.w400,
                          color: AppColor.textdefault,
                        ),
                      ),
                    ),
                  ),
                ],
              ),
              title: Text(
                'Massage',
                style: TextStyle(
                  fontSize: 20,
                  fontWeight: FontWeight.w400,
                  letterSpacing: -1,
                  wordSpacing: 2,
                ),
              ),
              onTap: () {
                Navigator.pop(context); // Close the drawer
              },
            ),
            SizedBox(height: 5),
            ListTile(
              leading: Icon(Icons.calendar_month_outlined, size: 35),
              title: Text(
                'Calender',
                style: TextStyle(
                  fontSize: 20,
                  fontWeight: FontWeight.w400,
                  letterSpacing: -1,
                  wordSpacing: 2,
                ),
              ),
              onTap: () {
                Navigator.pop(context); // Close the drawer
              },
            ),
            SizedBox(height: 5),
            ListTile(
              leading: Icon(Icons.bookmark_border, size: 35),
              title: Text(
                'Bookmark',
                style: TextStyle(
                  fontSize: 20,
                  fontWeight: FontWeight.w400,
                  letterSpacing: -1,
                  wordSpacing: 2,
                ),
              ),
              onTap: () {
                Navigator.pop(context); // Close the drawer
              },
            ),
            SizedBox(height: 5),
            ListTile(
              leading: Icon(Icons.mail_outline_outlined, size: 35),
              title: Text(
                'Contact Us',
                style: TextStyle(
                  fontSize: 20,
                  fontWeight: FontWeight.w400,
                  letterSpacing: -1,
                  wordSpacing: 2,
                ),
              ),
              onTap: () {
                Navigator.pop(context); // Close the drawer
              },
            ),
            SizedBox(height: 5),
            ListTile(
              leading: Icon(Icons.settings, size: 35),
              title: Text(
                'Settings',
                style: TextStyle(
                  fontSize: 20,
                  fontWeight: FontWeight.w400,
                  letterSpacing: -1,
                  wordSpacing: 2,
                ),
              ),
              onTap: () {
                Navigator.pop(context); // Close the drawer
              },
            ),
            SizedBox(height: 5),
            ListTile(
              leading: Icon(Icons.help_outline_rounded, size: 35),
              title: Text(
                'Helps & FAQs',
                style: TextStyle(
                  fontSize: 20,
                  fontWeight: FontWeight.w400,
                  letterSpacing: -1,
                  wordSpacing: 2,
                ),
              ),
              onTap: () {
                Navigator.pop(context); // Close the drawer
              },
            ),
            SizedBox(height: 5),
            ListTile(
              leading: Icon(Icons.logout_rounded, size: 35),
              title: Text(
                'Sign Out',
                style: TextStyle(
                  fontSize: 20,
                  fontWeight: FontWeight.w400,
                  letterSpacing: -1,
                  wordSpacing: 2,
                ),
              ),
              onTap: () {
                Navigator.pop(context); // Close the drawer
              },
            ),
          ],
        ),
      ),
      body: Column(
        children: [
          Container(
            padding: EdgeInsets.only(left: 25, right: 25, top: 20),
            child: Column(
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      "Upcoming Events",
                      style: TextStyle(
                        fontSize: 22,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                    GestureDetector(
                      child: Text(
                        "See All",
                        style: TextStyle(
                          fontSize: 17,
                          fontWeight: FontWeight.w500,
                          color: Colors.grey,
                        ),
                      ),
                      onTap: () {
                        Navigator.pushNamed(context, AppRouter.allevents);
                      },
                    ),
                  ],
                ),
                const SizedBox(height: 20),
                SingleChildScrollView(
                  scrollDirection: Axis.horizontal,
                  child: Row(
                    spacing: 20,
                    children: [
                      GestureDetector(
                        onTap: () {
                          Navigator.pushNamed(
                            context,
                            AppRouter.eventsdetail,
                            // arguments: {"title": "Music", "id": 202},
                          );
                        },
                        child: eventsCard(),
                      ),
                      GestureDetector(
                        onTap: () {
                          Navigator.pushNamed(context, AppRouter.eventsdetail);
                        },
                        child: eventsCard(),
                      ),
                      GestureDetector(
                        onTap: () {
                          Navigator.pushNamed(context, AppRouter.eventsdetail);
                        },
                        child: eventsCard(),
                      ),
                      GestureDetector(
                        onTap: () {
                          Navigator.pushNamed(context, AppRouter.eventsdetail);
                        },
                        child: eventsCard(),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
