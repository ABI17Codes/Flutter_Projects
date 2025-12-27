import 'package:eventub/config/colors/colors.dart';
import 'package:eventub/config/router/router.dart';
// import 'package:eventub/view/add_events_screen.dart';
// import 'package:eventub/view/all_events_screen.dart';
import 'package:eventub/view/home_screen.dart';
import 'package:eventub/view/map_screen.dart';
import 'package:eventub/view/profile_screen.dart';
import 'package:flutter/material.dart';

class BottomNavigation extends StatefulWidget {
  const BottomNavigation({super.key});

  @override
  State<BottomNavigation> createState() => _BottomNavigationState();
}

class _BottomNavigationState extends State<BottomNavigation> {
  int _currentIndex = 0;
  final List<Widget> pages = [
    const HomeScreen(),
    // const AllEventsScreen(),
    const SizedBox(),
    const SizedBox(),
    MapScreen(),
    const ProfileScreen(),
  ];
  @override
  Widget build(BuildContext context) {
    return Scaffold(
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
            ListTile(
              leading: Icon(Icons.person_2_outlined, size: 35),
              title: Text(
                'My Profile',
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
    
      body: IndexedStack(index: _currentIndex, children: pages),
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: _currentIndex,
        selectedItemColor: AppColor.primary,
        iconSize: 25,
        onTap: (index) {
          if (index == 1) {
            Navigator.pushNamed(context, AppRouter.allevents);
          } else if (index == 2) {
            Navigator.pushNamed(context, AppRouter.addevents);
          } else {
            setState(() {
              _currentIndex = index;
            });
          }
        },
        type: BottomNavigationBarType.fixed,
        items: const [
          BottomNavigationBarItem(icon: Icon(Icons.explore), label: 'Explore'),
          BottomNavigationBarItem(
            icon: Icon(Icons.calendar_month_outlined),
            label: 'Events',
          ),
          BottomNavigationBarItem(
            icon: Icon(
              Icons.add_box_rounded,
              // color: AppColor.textdefault,
              size: 40,
            ),
            label: '',
            backgroundColor: Colors.amber,
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.location_on_sharp),
            label: 'Map',
          ),
          BottomNavigationBarItem(icon: Icon(Icons.person_2), label: 'Profile'),
        ],
      ),
    );
  }
}
