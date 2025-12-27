import 'package:flutter/material.dart'; 
import 'package:hrapp/views/clockin_screen.dart';
import 'package:hrapp/views/home_screeen.dart';
import 'package:hrapp/views/leave_screen.dart';
import 'package:hrapp/views/task_screen.dart';

class BottomNavigation extends StatefulWidget {
  final int initialIndex;
  const BottomNavigation({super.key, this.initialIndex = 0});

  @override
  State<BottomNavigation> createState() => _BottomNavigationState();
}

class _BottomNavigationState extends State<BottomNavigation> {
  late int pageIndex;

  @override
  void initState() {
    super.initState();
    pageIndex = widget.initialIndex;
  }

  final List<Widget> pages = [
    const HomeScreeen(),
    const ClockinScreen(),
    const TaskScreen(),
    const LeaveScreen(),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: pages[pageIndex],
      bottomNavigationBar: buildMyNavBar(context),
    );
  }

  Container buildMyNavBar(BuildContext context) {
    return Container(
      height: 80,
      decoration: BoxDecoration(color: Colors.black),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceAround,
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          IconButton(
            enableFeedback: false,
            onPressed: () {
              setState(() {
                pageIndex = 0;
              });
            },
            icon: pageIndex == 0
                ? Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    crossAxisAlignment: CrossAxisAlignment.center,
                    spacing: 5,
                    children: [
                      const Icon(Icons.home, color: Colors.white, size: 28),
                      Container(
                        width: 12,
                        height: 2,
                        decoration: BoxDecoration(color: Colors.white),
                      ),
                    ],
                  )
                : const Icon(
                    Icons.home_outlined,
                    color: Colors.white,
                    size: 28,
                  ),
          ),

          IconButton(
            enableFeedback: false,
            onPressed: () {
              setState(() {
                pageIndex = 1;
              });
            },
            icon: pageIndex == 1
                ? Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    crossAxisAlignment: CrossAxisAlignment.center,
                    spacing: 5,
                    children: [
                      const Icon(
                        Icons.calendar_month,
                        color: Colors.white,
                        size: 28,
                      ),
                      Container(
                        width: 12,
                        height: 2,
                        decoration: BoxDecoration(color: Colors.white),
                      ),
                    ],
                  )
                : const Icon(
                    Icons.calendar_today_outlined,
                    color: Colors.white,
                    size: 28,
                  ),
          ),

          IconButton(
            enableFeedback: false,
            onPressed: () {
              setState(() {
                pageIndex = 2;
              });
            },
            icon: pageIndex == 2
                ? Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    crossAxisAlignment: CrossAxisAlignment.center,
                    spacing: 5,
                    children: [
                      const Icon(
                        Icons.assignment,
                        color: Colors.white,
                        size: 28,
                      ),
                      Container(
                        width: 12,
                        height: 2,
                        decoration: BoxDecoration(color: Colors.white),
                      ),
                    ],
                  )
                : const Icon(
                    Icons.assignment_outlined,
                    color: Colors.white,
                    size: 28,
                  ),
          ),

          IconButton(
            enableFeedback: false,
            onPressed: () {
              setState(() {
                pageIndex = 3;
              });
            },
            icon: pageIndex == 3
                ? Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    crossAxisAlignment: CrossAxisAlignment.center,
                    spacing: 5,
                    children: [
                      const Icon(Icons.layers, color: Colors.white, size: 28),
                      Container(
                        width: 12,
                        height: 2,
                        decoration: BoxDecoration(color: Colors.white),
                      ),
                    ],
                  )
                : const Icon(
                    Icons.layers_outlined,
                    color: Colors.white,
                    size: 28,
                  ),
          ),
        ],
      ),
    );
  }
}
