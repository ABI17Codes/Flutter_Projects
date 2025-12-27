import 'package:eventub/config/colors/colors.dart';
import 'package:eventub/config/router/router.dart';
import 'package:flutter/material.dart';

class AllEventsScreen extends StatefulWidget {
  const AllEventsScreen({super.key});

  @override
  State<AllEventsScreen> createState() => _AllEventsScreenState();
}

class _AllEventsScreenState extends State<AllEventsScreen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(
          "Events",
          style: TextStyle(fontSize: 25, fontWeight: FontWeight.w600),
        ),
        toolbarHeight: 70,
        leadingWidth: 30,
        actionsPadding: EdgeInsets.only(right: 10),
        actions: [
          IconButton(
            icon: Icon(Icons.search, size: 30),
            onPressed: () {
              Navigator.pushNamed(context, AppRouter.searchevents);
            },
          ),
          PopupMenuButton(
            itemBuilder: (context) => [PopupMenuItem(child: Text('profile'))],
          ),
        ],
      ),
      body: SingleChildScrollView(
        padding: EdgeInsets.all(20),
        child: Column(
          spacing: 20,
          children: [
            GestureDetector(
              onTap: () {
                Navigator.pushNamed(context, AppRouter.eventsdetail);
              },
              child: Container(
                decoration: BoxDecoration(
                  color: AppColor.textdefault,
                  borderRadius: BorderRadius.circular(10),
                  boxShadow: const [
                    BoxShadow(
                      color: Colors.grey,
                      offset: Offset(0, 1),
                      blurRadius: 2,
                      spreadRadius: 0.1,
                    ),
                  ],
                ),
                child: Padding(
                  padding: const EdgeInsets.all(10),
                  child: Row(
                    children: [
                      Image(
                        image: AssetImage('assets/images/event2.png'),
                        width: 90,
                        height: 110,
                        fit: BoxFit.fill,
                      ),
                      SizedBox(width: 20),
                      Expanded(
                        child: Column(
                          spacing: 8,
                          crossAxisAlignment: CrossAxisAlignment.start,
                          // mainAxisAlignment: MainAxisAlignment.spaceAround,
                          children: [
                            Text(
                              "1ST MAY-SAT - 2:00 PM",
                              style: TextStyle(
                                fontSize: 13,
                                fontWeight: FontWeight.w500,
                                color: AppColor.primary,
                              ),
                            ),
                            Text(
                              "International Band Music Concert",
                              style: TextStyle(
                                fontSize: 18,
                                fontWeight: FontWeight.w700,
                              ),
                              softWrap: true,
                            ),
                            Row(
                              children: [
                                Icon(Icons.location_pin, color: Colors.grey),
                                Text(
                                  "36 Guild Street London, UK",
                                  style: TextStyle(fontSize: 13),
                                ),
                              ],
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),
            GestureDetector(
              onTap: () {
                Navigator.pushNamed(context, AppRouter.eventsdetail);
              },
              child: Card(
                elevation: 6,
                color: AppColor.textdefault,
                // decoration: BoxDecoration(
                // borderRadius: BorderRadius.circular(10),
                // ),
                child: Padding(
                  padding: const EdgeInsets.all(10),
                  child: Row(
                    children: [
                      Image(
                        image: AssetImage('assets/images/event2.png'),
                        width: 90,
                        height: 110,
                        fit: BoxFit.fill,
                      ),
                      SizedBox(width: 20),
                      Expanded(
                        child: Column(
                          spacing: 8,
                          crossAxisAlignment: CrossAxisAlignment.start,
                          // mainAxisAlignment: MainAxisAlignment.spaceAround,
                          children: [
                            Text(
                              "1ST MAY-SAT - 2:00 PM",
                              style: TextStyle(
                                fontSize: 13,
                                fontWeight: FontWeight.w500,
                                color: AppColor.primary,
                              ),
                            ),
                            Text(
                              "International Band Music Concert",
                              style: TextStyle(
                                fontSize: 18,
                                fontWeight: FontWeight.w700,
                              ),
                              softWrap: true,
                            ),
                            Row(
                              children: [
                                Icon(Icons.location_pin, color: Colors.grey),
                                Text(
                                  "36 Guild Street London, UK",
                                  style: TextStyle(fontSize: 13),
                                ),
                              ],
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),
            GestureDetector(
              onTap: () {
                Navigator.pushNamed(context, AppRouter.eventsdetail);
              },
              child: Container(
                decoration: BoxDecoration(
                  color: AppColor.textdefault,
                  borderRadius: BorderRadius.circular(10),
                  boxShadow: const [
                    BoxShadow(
                      color: Colors.grey,
                      offset: Offset(0, 1),
                      blurRadius: 2,
                      spreadRadius: 0.1,
                    ),
                  ],
                ),
                child: Padding(
                  padding: const EdgeInsets.all(10),
                  child: Row(
                    children: [
                      Image(
                        image: AssetImage('assets/images/event2.png'),
                        width: 90,
                        height: 110,
                        fit: BoxFit.fill,
                      ),
                      SizedBox(width: 20),
                      Expanded(
                        child: Column(
                          spacing: 8,
                          crossAxisAlignment: CrossAxisAlignment.start,
                          // mainAxisAlignment: MainAxisAlignment.spaceAround,
                          children: [
                            Text(
                              "1ST MAY-SAT - 2:00 PM",
                              style: TextStyle(
                                fontSize: 13,
                                fontWeight: FontWeight.w500,
                                color: AppColor.primary,
                              ),
                            ),
                            Text(
                              "International Band Music Concert",
                              style: TextStyle(
                                fontSize: 18,
                                fontWeight: FontWeight.w700,
                              ),
                              softWrap: true,
                            ),
                            Row(
                              children: [
                                Icon(Icons.location_pin, color: Colors.grey),
                                Text(
                                  "36 Guild Street London, UK",
                                  style: TextStyle(fontSize: 13),
                                ),
                              ],
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),
            GestureDetector(
              onTap: () {
                Navigator.pushNamed(context, AppRouter.eventsdetail);
              },
              child: Container(
                decoration: BoxDecoration(
                  color: AppColor.textdefault,
                  borderRadius: BorderRadius.circular(10),
                  boxShadow: const [
                    BoxShadow(
                      color: Colors.grey,
                      offset: Offset(0, 1),
                      blurRadius: 2,
                      spreadRadius: 0.1,
                    ),
                  ],
                ),
                child: Padding(
                  padding: const EdgeInsets.all(10),
                  child: Row(
                    children: [
                      Image(
                        image: AssetImage('assets/images/event2.png'),
                        width: 90,
                        height: 110,
                        fit: BoxFit.fill,
                      ),
                      SizedBox(width: 20),
                      Expanded(
                        child: Column(
                          spacing: 8,
                          crossAxisAlignment: CrossAxisAlignment.start,
                          // mainAxisAlignment: MainAxisAlignment.spaceAround,
                          children: [
                            Text(
                              "1ST MAY-SAT - 2:00 PM",
                              style: TextStyle(
                                fontSize: 13,
                                fontWeight: FontWeight.w500,
                                color: AppColor.primary,
                              ),
                            ),
                            Text(
                              "International Band Music Concert",
                              style: TextStyle(
                                fontSize: 18,
                                fontWeight: FontWeight.w700,
                              ),
                              softWrap: true,
                            ),
                            Row(
                              children: [
                                Icon(Icons.location_pin, color: Colors.grey),
                                Text(
                                  "36 Guild Street London, UK",
                                  style: TextStyle(fontSize: 13),
                                ),
                              ],
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),
            GestureDetector(
              onTap: () {
                Navigator.pushNamed(context, AppRouter.eventsdetail);
              },
              child: Container(
                decoration: BoxDecoration(
                  color: AppColor.textdefault,
                  borderRadius: BorderRadius.circular(10),
                  boxShadow: const [
                    BoxShadow(
                      color: Colors.grey,
                      offset: Offset(0, 1),
                      blurRadius: 2,
                      spreadRadius: 0.1,
                    ),
                  ],
                ),
                child: Padding(
                  padding: const EdgeInsets.all(10),
                  child: Row(
                    children: [
                      Image(
                        image: AssetImage('assets/images/event2.png'),
                        width: 90,
                        height: 110,
                        fit: BoxFit.fill,
                      ),
                      SizedBox(width: 20),
                      Expanded(
                        child: Column(
                          spacing: 8,
                          crossAxisAlignment: CrossAxisAlignment.start,
                          // mainAxisAlignment: MainAxisAlignment.spaceAround,
                          children: [
                            Text(
                              "1ST MAY-SAT - 2:00 PM",
                              style: TextStyle(
                                fontSize: 13,
                                fontWeight: FontWeight.w500,
                                color: AppColor.primary,
                              ),
                            ),
                            Text(
                              "International Band Music Concert",
                              style: TextStyle(
                                fontSize: 18,
                                fontWeight: FontWeight.w700,
                              ),
                              softWrap: true,
                            ),
                            Row(
                              children: [
                                Icon(Icons.location_pin, color: Colors.grey),
                                Text(
                                  "36 Guild Street London, UK",
                                  style: TextStyle(fontSize: 13),
                                ),
                              ],
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),
            GestureDetector(
              onTap: () {
                Navigator.pushNamed(context, AppRouter.eventsdetail);
              },
              child: Container(
                decoration: BoxDecoration(
                  color: AppColor.textdefault,
                  borderRadius: BorderRadius.circular(10),
                  boxShadow: const [
                    BoxShadow(
                      color: Colors.grey,
                      offset: Offset(0, 1),
                      blurRadius: 2,
                      spreadRadius: 0.1,
                    ),
                  ],
                ),
                child: Padding(
                  padding: const EdgeInsets.all(10),
                  child: Row(
                    children: [
                      Image(
                        image: AssetImage('assets/images/event2.png'),
                        width: 90,
                        height: 110,
                        fit: BoxFit.fill,
                      ),
                      SizedBox(width: 20),
                      Expanded(
                        child: Column(
                          spacing: 8,
                          crossAxisAlignment: CrossAxisAlignment.start,
                          // mainAxisAlignment: MainAxisAlignment.spaceAround,
                          children: [
                            Text(
                              "1ST MAY-SAT - 2:00 PM",
                              style: TextStyle(
                                fontSize: 13,
                                fontWeight: FontWeight.w500,
                                color: AppColor.primary,
                              ),
                            ),
                            Text(
                              "International Band Music Concert",
                              style: TextStyle(
                                fontSize: 18,
                                fontWeight: FontWeight.w700,
                              ),
                              softWrap: true,
                            ),
                            Row(
                              children: [
                                Icon(Icons.location_pin, color: Colors.grey),
                                Text(
                                  "36 Guild Street London, UK",
                                  style: TextStyle(fontSize: 13),
                                ),
                              ],
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),
            GestureDetector(
              onTap: () {
                Navigator.pushNamed(context, AppRouter.eventsdetail);
              },
              child: Container(
                decoration: BoxDecoration(
                  color: AppColor.textdefault,
                  borderRadius: BorderRadius.circular(10),
                  boxShadow: const [
                    BoxShadow(
                      color: Colors.grey,
                      offset: Offset(0, 1),
                      blurRadius: 2,
                      spreadRadius: 0.1,
                    ),
                  ],
                ),
                child: Padding(
                  padding: const EdgeInsets.all(10),
                  child: Row(
                    children: [
                      Image(
                        image: AssetImage('assets/images/event2.png'),
                        width: 90,
                        height: 110,
                        fit: BoxFit.fill,
                      ),
                      SizedBox(width: 20),
                      Expanded(
                        child: Column(
                          spacing: 8,
                          crossAxisAlignment: CrossAxisAlignment.start,
                          // mainAxisAlignment: MainAxisAlignment.spaceAround,
                          children: [
                            Text(
                              "1ST MAY-SAT - 2:00 PM",
                              style: TextStyle(
                                fontSize: 13,
                                fontWeight: FontWeight.w500,
                                color: AppColor.primary,
                              ),
                            ),
                            Text(
                              "International Band Music Concert",
                              style: TextStyle(
                                fontSize: 18,
                                fontWeight: FontWeight.w700,
                              ),
                              softWrap: true,
                            ),
                            Row(
                              children: [
                                Icon(Icons.location_pin, color: Colors.grey),
                                Text(
                                  "36 Guild Street London, UK",
                                  style: TextStyle(fontSize: 13),
                                ),
                              ],
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),
            GestureDetector(
              onTap: () {
                Navigator.pushNamed(context, AppRouter.eventsdetail);
              },
              child: Container(
                decoration: BoxDecoration(
                  color: AppColor.textdefault,
                  borderRadius: BorderRadius.circular(10),
                  boxShadow: const [
                    BoxShadow(
                      color: Colors.grey,
                      offset: Offset(0, 1),
                      blurRadius: 2,
                      spreadRadius: 0.1,
                    ),
                  ],
                ),
                child: Padding(
                  padding: const EdgeInsets.all(10),
                  child: Row(
                    children: [
                      Image(
                        image: AssetImage('assets/images/event2.png'),
                        width: 90,
                        height: 110,
                        fit: BoxFit.fill,
                      ),
                      SizedBox(width: 20),
                      Expanded(
                        child: Column(
                          spacing: 8,
                          crossAxisAlignment: CrossAxisAlignment.start,
                          // mainAxisAlignment: MainAxisAlignment.spaceAround,
                          children: [
                            Text(
                              "1ST MAY-SAT - 2:00 PM",
                              style: TextStyle(
                                fontSize: 13,
                                fontWeight: FontWeight.w500,
                                color: AppColor.primary,
                              ),
                            ),
                            Text(
                              "International Band Music Concert",
                              style: TextStyle(
                                fontSize: 18,
                                fontWeight: FontWeight.w700,
                              ),
                              softWrap: true,
                            ),
                            Row(
                              children: [
                                Icon(Icons.location_pin, color: Colors.grey),
                                Text(
                                  "36 Guild Street London, UK",
                                  style: TextStyle(fontSize: 13),
                                ),
                              ],
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),
            GestureDetector(
              onTap: () {
                Navigator.pushNamed(context, AppRouter.eventsdetail);
              },
              child: Container(
                decoration: BoxDecoration(
                  color: AppColor.textdefault,
                  borderRadius: BorderRadius.circular(10),
                  boxShadow: const [
                    BoxShadow(
                      color: Colors.grey,
                      offset: Offset(0, 1),
                      blurRadius: 2,
                      spreadRadius: 0.1,
                    ),
                  ],
                ),
                child: Padding(
                  padding: const EdgeInsets.all(10),
                  child: Row(
                    children: [
                      Image(
                        image: AssetImage('assets/images/event2.png'),
                        width: 90,
                        height: 110,
                        fit: BoxFit.fill,
                      ),
                      SizedBox(width: 20),
                      Expanded(
                        child: Column(
                          spacing: 8,
                          crossAxisAlignment: CrossAxisAlignment.start,
                          // mainAxisAlignment: MainAxisAlignment.spaceAround,
                          children: [
                            Text(
                              "1ST MAY-SAT - 2:00 PM",
                              style: TextStyle(
                                fontSize: 13,
                                fontWeight: FontWeight.w500,
                                color: AppColor.primary,
                              ),
                            ),
                            Text(
                              "International Band Music Concert",
                              style: TextStyle(
                                fontSize: 18,
                                fontWeight: FontWeight.w700,
                              ),
                              softWrap: true,
                            ),
                            Row(
                              children: [
                                Icon(Icons.location_pin, color: Colors.grey),
                                Text(
                                  "36 Guild Street London, UK",
                                  style: TextStyle(fontSize: 13),
                                ),
                              ],
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),
            GestureDetector(
              onTap: () {
                Navigator.pushNamed(context, AppRouter.eventsdetail);
              },
              child: Container(
                decoration: BoxDecoration(
                  color: AppColor.textdefault,
                  borderRadius: BorderRadius.circular(10),
                  boxShadow: const [
                    BoxShadow(
                      color: Colors.grey,
                      offset: Offset(0, 1),
                      blurRadius: 2,
                      spreadRadius: 0.1,
                    ),
                  ],
                ),
                child: Padding(
                  padding: const EdgeInsets.all(10),
                  child: Row(
                    children: [
                      Image(
                        image: AssetImage('assets/images/event2.png'),
                        width: 90,
                        height: 110,
                        fit: BoxFit.fill,
                      ),
                      SizedBox(width: 20),
                      Expanded(
                        child: Column(
                          spacing: 8,
                          crossAxisAlignment: CrossAxisAlignment.start,
                          // mainAxisAlignment: MainAxisAlignment.spaceAround,
                          children: [
                            Text(
                              "1ST MAY-SAT - 2:00 PM",
                              style: TextStyle(
                                fontSize: 13,
                                fontWeight: FontWeight.w500,
                                color: AppColor.primary,
                              ),
                            ),
                            Text(
                              "International Band Music Concert",
                              style: TextStyle(
                                fontSize: 18,
                                fontWeight: FontWeight.w700,
                              ),
                              softWrap: true,
                            ),
                            Row(
                              children: [
                                Icon(Icons.location_pin, color: Colors.grey),
                                Text(
                                  "36 Guild Street London, UK",
                                  style: TextStyle(fontSize: 13),
                                ),
                              ],
                            ),
                          ],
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
