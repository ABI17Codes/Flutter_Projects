import 'package:eventub/config/colors/colors.dart';
import 'package:eventub/config/router/router.dart';
import 'package:flutter/material.dart';

class SearchEventScreen extends StatefulWidget {
  const SearchEventScreen({super.key});

  @override
  State<SearchEventScreen> createState() => _SearchEventScreenState();
}

class _SearchEventScreenState extends State<SearchEventScreen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(
          "Search",
          style: TextStyle(fontSize: 25, fontWeight: FontWeight.w600),
        ),
        toolbarHeight: 70,
        leadingWidth: 30,
      ),
      body: SingleChildScrollView(
        padding: EdgeInsets.only(left: 20, right: 20, bottom: 40),
        child: Column(
          spacing: 20,
          children: [
            Row(
              children: [
                Icon(Icons.search, color: AppColor.primary, size: 30),
                Container(
                  margin: EdgeInsets.only(left: 8),
                  color: AppColor.primary,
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
                        hintStyle: TextStyle(color: Colors.grey, fontSize: 25),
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
                    padding: EdgeInsets.symmetric(horizontal: 12, vertical: 8),
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(20),
                      color: AppColor.primary,
                    ),
                    child: Row(
                      spacing: 8,
                      children: [
                        Container(
                          padding: EdgeInsets.all(3),
                          decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(20),
                            color: AppColor.textdefault,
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
                            color: AppColor.textdefault,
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

            GestureDetector(
              onTap: () {
                Navigator.pushNamed(context, AppRouter.eventsdetail);
              },
              child: Container(
                decoration: BoxDecoration(
                  color: AppColor.textdefault,
                  borderRadius: BorderRadius.circular(10),
                ),
                child: Padding(
                  padding: const EdgeInsets.all(10),
                  child: Row(
                    children: [
                      Image(
                        image: AssetImage('assets/images/event2.png'),
                        width: 80,
                        height: 100,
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
                                fontSize: 15,
                                fontWeight: FontWeight.w600,
                                color: AppColor.primary,
                              ),
                            ),
                            Text(
                              "International Band Music Concert",
                              style: TextStyle(
                                fontSize: 20,
                                fontWeight: FontWeight.w700,
                              ),
                              softWrap: true,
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
                ),
                child: Padding(
                  padding: const EdgeInsets.all(10),
                  child: Row(
                    children: [
                      Image(
                        image: AssetImage('assets/images/event2.png'),
                        width: 80,
                        height: 100,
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
                                fontSize: 15,
                                fontWeight: FontWeight.w600,
                                color: AppColor.primary,
                              ),
                            ),
                            Text(
                              "International Band Music Concert",
                              style: TextStyle(
                                fontSize: 20,
                                fontWeight: FontWeight.w700,
                              ),
                              softWrap: true,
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
                        width: 80,
                        height: 100,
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
                                fontSize: 15,
                                fontWeight: FontWeight.w600,
                                color: AppColor.primary,
                              ),
                            ),
                            Text(
                              "International Band Music Concert",
                              style: TextStyle(
                                fontSize: 20,
                                fontWeight: FontWeight.w700,
                              ),
                              softWrap: true,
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
                        width: 80,
                        height: 100,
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
                                fontSize: 15,
                                fontWeight: FontWeight.w600,
                                color: AppColor.primary,
                              ),
                            ),
                            Text(
                              "International Band Music Concert",
                              style: TextStyle(
                                fontSize: 20,
                                fontWeight: FontWeight.w700,
                              ),
                              softWrap: true,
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
                        width: 80,
                        height: 100,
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
                                fontSize: 15,
                                fontWeight: FontWeight.w600,
                                color: AppColor.primary,
                              ),
                            ),
                            Text(
                              "International Band Music Concert",
                              style: TextStyle(
                                fontSize: 20,
                                fontWeight: FontWeight.w700,
                              ),
                              softWrap: true,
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
                        width: 80,
                        height: 100,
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
                                fontSize: 15,
                                fontWeight: FontWeight.w600,
                                color: AppColor.primary,
                              ),
                            ),
                            Text(
                              "International Band Music Concert",
                              style: TextStyle(
                                fontSize: 20,
                                fontWeight: FontWeight.w700,
                              ),
                              softWrap: true,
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
                        width: 80,
                        height: 100,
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
                                fontSize: 15,
                                fontWeight: FontWeight.w600,
                                color: AppColor.primary,
                              ),
                            ),
                            Text(
                              "International Band Music Concert",
                              style: TextStyle(
                                fontSize: 20,
                                fontWeight: FontWeight.w700,
                              ),
                              softWrap: true,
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
                        width: 80,
                        height: 100,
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
                                fontSize: 15,
                                fontWeight: FontWeight.w600,
                                color: AppColor.primary,
                              ),
                            ),
                            Text(
                              "International Band Music Concert",
                              style: TextStyle(
                                fontSize: 20,
                                fontWeight: FontWeight.w700,
                              ),
                              softWrap: true,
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
                        width: 80,
                        height: 100,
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
                                fontSize: 15,
                                fontWeight: FontWeight.w600,
                                color: AppColor.primary,
                              ),
                            ),
                            Text(
                              "International Band Music Concert",
                              style: TextStyle(
                                fontSize: 20,
                                fontWeight: FontWeight.w700,
                              ),
                              softWrap: true,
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
