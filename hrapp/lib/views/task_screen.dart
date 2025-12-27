import 'package:flutter/material.dart';
import 'package:hrapp/congfig/app_color.dart';
import 'package:hrapp/wigets/gradient_button.dart';

class TaskScreen extends StatefulWidget {
  const TaskScreen({super.key});

  @override
  State<TaskScreen> createState() => _TaskScreenState();
}

class _TaskScreenState extends State<TaskScreen> {
  String selectedTab = "All";

  @override
  Widget build(BuildContext context) {
    double screenWidth = MediaQuery.of(context).size.width;
    double screenHeight = MediaQuery.of(context).size.height;

    return Scaffold(
      backgroundColor: Colors.grey.shade100,
      bottomNavigationBar: GestureDetector(
        // onTap: isLoading ? null : loginAccount,
        child: Container(
          margin: EdgeInsets.all(10),
          height: screenHeight * 0.06,
          child: GradientButton(
            text: "Create a task",
            // isLoading: isLoading,
            colors: AppColor.buttonGradient,
            width: screenWidth * 0.9,
          ),
        ),
      ),
      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Container(
              padding: EdgeInsets.only(top: 45, right: 20, left: 20),
              width: double.infinity,
              height: screenWidth * 0.5,
              decoration: BoxDecoration(
                color: AppColor.primary,
                borderRadius: BorderRadius.vertical(
                  bottom: Radius.circular(30),
                ),
              ),
              child: Stack(
                clipBehavior: Clip.none,
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            "Challanges Awaiting",
                            style: TextStyle(
                              color: Colors.white,
                              fontSize: 23,
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                          Text(
                            "Let's tackie your to do list",
                            style: TextStyle(color: Colors.white, fontSize: 13),
                          ),
                        ],
                      ),
                      Image.asset("assets/images/taskimg.png"),
                    ],
                  ),
                  Positioned(
                    top: screenWidth * 0.2,
                    child: Container(
                      width: screenWidth * 0.9,
                      padding: const EdgeInsets.symmetric(
                        horizontal: 10,
                        vertical: 15,
                      ),
                      decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.circular(10),
                        boxShadow: [
                          BoxShadow(
                            color: Colors.grey.withAlpha(50),
                            spreadRadius: 2,
                            blurRadius: 7,
                            offset: Offset(0, 3),
                          ),
                        ],
                      ),
                      clipBehavior: Clip.none,
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                "Summary of Your Work",
                                style: TextStyle(
                                  fontSize: 13,
                                  fontWeight: FontWeight.w600,
                                ),
                              ),
                              Text(
                                "Your current task progress",
                                style: TextStyle(fontSize: 11),
                              ),
                            ],
                          ),
                          SizedBox(
                            height: 10,
                          ), // Fixed: Replaced 'spacing' with SizedBox
                          Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              _buildStatusCard(
                                "To Do",
                                Colors.deepPurple,
                                "5",
                                screenWidth * 0.27,
                              ),
                              _buildStatusCard(
                                "In Progress",
                                Colors.red,
                                "2",
                                screenWidth * 0.27,
                              ),
                              _buildStatusCard(
                                "Done",
                                Colors.green,
                                "1",
                                screenWidth * 0.27,
                              ),
                            ],
                          ),
                        ],
                      ),
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 100),
            Container(
              padding: EdgeInsets.only(right: 20, left: 20),
              child: Column(
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      _buildTabButton("All"),
                      _buildTabButton("In Progress"),
                      _buildTabButton("Completed"),
                    ],
                  ),
                  Container(
                    // height: screenHeight * 0.8,
                    child: _buildTabContent(),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildStatusCard(
    String title,
    Color color,
    String count,
    double width,
  ) {
    return Container(
      padding: EdgeInsets.symmetric(horizontal: 10, vertical: 10),
      decoration: BoxDecoration(
        color: Colors.grey.shade200,
        borderRadius: BorderRadius.circular(10),
      ),
      width: width,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Container(
                width: 10,
                height: 10,
                decoration: BoxDecoration(
                  color: color,
                  borderRadius: BorderRadius.circular(100),
                ),
              ),
              SizedBox(width: 5), // Fixed: Replaced 'spacing' with SizedBox
              Text(title, style: TextStyle(fontSize: 13)),
            ],
          ),
          SizedBox(height: 8), // Fixed: Replaced 'spacing' with SizedBox
          Text(count, style: TextStyle(fontSize: 20)),
        ],
      ),
    );
  }

  Widget _buildTabButton(String title) {
    bool isSelected = selectedTab == title;
    return TextButton(
      style: TextButton.styleFrom(
        foregroundColor: isSelected ? Colors.white : AppColor.primary,
        backgroundColor: isSelected ? AppColor.primary : Colors.white,
        padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 0),
        tapTargetSize: MaterialTapTargetSize.shrinkWrap,
      ),
      onPressed: () {
        setState(() {
          selectedTab = title;
        });
      },
      child: Text(title, style: const TextStyle(fontSize: 15)),
    );
  }

  Widget _buildTabContent() {
    if (selectedTab == "All") {
      return _allTasks();
    } else if (selectedTab == "In Progress") {
      return _inProgressTask();
    } else {
      return _completedTask();
    }
  }

  Widget _allTasks() {
    return ListView(
      shrinkWrap: true,
      physics: NeverScrollableScrollPhysics(),
      children: [
        _buildTaskItem("Wiring Dashboard Analytis", "To Do"),
        _buildTaskItem("Wiring Dashboard Analytis", "In Progress"),
        _buildTaskItem("Wiring Dashboard Analytis", "Completed"),
        _buildTaskItem("Wiring Dashboard Analytis", "Completed"),
      ],
    );
  }

  Widget _inProgressTask() {
    return ListView(
      shrinkWrap: true,
      physics: NeverScrollableScrollPhysics(),
      children: [_buildTaskItem("Task 2", "In Progress")],
    );
  }

  Widget _completedTask() {
    return ListView(
      shrinkWrap: true,
      physics: NeverScrollableScrollPhysics(),
      children: [
        _buildTaskItem("Task 3", "Completed"),
        _buildTaskItem("Wiring Dashboard Analytis", "Completed"),
      ],
    );
  }

  Widget _buildTaskItem(String title, String status) {
    Color statusColor = Colors.grey;
    if (status == "To Do") statusColor = Colors.deepPurple;
    if (status == "In Progress") statusColor = Colors.red;
    if (status == "Completed") statusColor = Colors.green;

    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 10),
      margin: const EdgeInsets.symmetric(vertical: 10),
      decoration: BoxDecoration(
        color: Colors.grey.shade50,
        borderRadius: BorderRadius.circular(10),
      ),
      child: Column(
        spacing: 20,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Row(
                spacing: 5,
                children: [
                  Container(
                    padding: EdgeInsets.all(5),
                    decoration: BoxDecoration(
                      color: AppColor.primary,
                      borderRadius: BorderRadius.circular(200),
                    ),
                    child: Icon(Icons.task, size: 15, color: Colors.white),
                  ),
                  Text(title),
                ],
              ),
              Row(
                spacing: 5,
                children: [
                  Container(
                    padding: EdgeInsets.symmetric(horizontal: 10, vertical: 5),
                    decoration: BoxDecoration(
                      color: statusColor.withAlpha(20),
                      borderRadius: BorderRadius.circular(20),
                    ),
                    child: Row(
                      spacing: 5,
                      children: [
                        Container(
                          width: 8,
                          height: 8,
                          decoration: BoxDecoration(
                            color: statusColor,
                            borderRadius: BorderRadius.circular(100),
                          ),
                        ),
                        Text(
                          status,
                          style: TextStyle(fontSize: 12, color: statusColor),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ],
          ),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Row(
                children: [
                  Stack(
                    clipBehavior: Clip.none,
                    children: [
                      Image.asset("assets/images/profile.png", width: 25),
                      Positioned(
                        left: 18,
                        child: Image.asset(
                          "assets/images/profile.png",
                          width: 25,
                        ),
                      ),
                      Positioned(
                        left: 36,
                        child: Image.asset(
                          "assets/images/profile.png",
                          width: 25,
                        ),
                      ),
                    ],
                  ),
                ],
              ),

              Container(
                padding: EdgeInsets.symmetric(horizontal: 15, vertical: 2),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(10),
                ),
                child: Row(
                  spacing: 10,
                  children: [Icon(Icons.calendar_month), Text("27 April")],
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
