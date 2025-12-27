import 'package:eventub/config/colors/colors.dart';
import 'package:eventub/config/router/router.dart';
import 'package:flutter/material.dart';
import 'package:readmore/readmore.dart';
import 'package:flutter_svg/flutter_svg.dart';

class OrganizerProfileScreen extends StatefulWidget {
  const OrganizerProfileScreen({super.key});

  @override
  State<OrganizerProfileScreen> createState() => _OrganizerProfileScreenState();
}

class _OrganizerProfileScreenState extends State<OrganizerProfileScreen> {
  @override
  Widget build(BuildContext context) {
    return DefaultTabController(
      length: 3,
      child: Scaffold(
        appBar: AppBar(
          title: Text(
            "Organizer Profile",
            style: TextStyle(fontSize: 25, fontWeight: FontWeight.w600),
          ),
          actions: [
            PopupMenuButton(
              itemBuilder: (BuildContext context) {
                return [
                  PopupMenuItem(value: '1', child: Text("data 1")),
                  PopupMenuItem(value: '2', child: Text("data 2")),
                  PopupMenuItem(value: '3', child: Text("data 3")),
                  PopupMenuItem(value: '4', child: Text("data 4")),
                  PopupMenuItem(value: '5', child: Text("data 5")),
                ];
              },
            ),
          ],
        ),
        body: SingleChildScrollView(
          child: SafeArea(
            minimum: EdgeInsets.symmetric(horizontal: 20, vertical: 30),
            child: Column(
              spacing: 20,
              children: [
                Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  spacing: 20,
                  children: [
                    Image(
                      image: AssetImage('assets/images/profile.png'),
                      width: 100,
                      height: 100,
                      fit: BoxFit.fill,
                    ),
                    Text(
                      "Ashfak Sayem",
                      style: TextStyle(
                        fontSize: 22,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ],
                ),

                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  // crossAxisAlignment: CrossAxisAlignment.center,
                  children: [
                    Column(
                      children: [
                        Text(
                          "350",
                          style: TextStyle(
                            fontWeight: FontWeight.w600,
                            fontSize: 18,
                          ),
                        ),
                        Text("Following", style: TextStyle(color: Colors.grey)),
                      ],
                    ),
                    Container(
                      width: 1, // line thickness
                      height: 30, // line height
                      color: Colors.black,
                      margin: EdgeInsets.symmetric(
                        horizontal: 20,
                      ), // spacing around line
                    ),
                    Column(
                      children: [
                        Text(
                          "346",
                          style: TextStyle(
                            fontWeight: FontWeight.w600,
                            fontSize: 18,
                          ),
                        ),
                        Text("Followers", style: TextStyle(color: Colors.grey)),
                      ],
                    ),
                  ],
                ),
                Row(
                  spacing: 10,
                  mainAxisAlignment: MainAxisAlignment.center,
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: [
                    ElevatedButton(
                      onPressed: () {},
                      style: ElevatedButton.styleFrom(
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(10),
                        ),
                        backgroundColor: AppColor.primary,
                        padding: EdgeInsets.symmetric(
                          horizontal: 40,
                          vertical: 20,
                        ),
                      ),

                      child: Row(
                        spacing: 10,
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          SvgPicture.asset(
                            'assets/svg/user-plus.svg',
                            width: 23,
                            height: 23,
                            // colorFilter: ColorFilter.mode(AppColor.primary,),
                          ),
                          Text(
                            "Follow",
                            style: TextStyle(
                              fontSize: 18,
                              fontWeight: FontWeight.w500,
                              color: AppColor.textdefault,
                            ),
                          ),
                        ],
                      ),
                    ),
                    ElevatedButton(
                      onPressed: () {},
                      style: ElevatedButton.styleFrom(
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(10),
                        ),
                        side: BorderSide(color: AppColor.primary),
                        // backgroundColor: AppColor.textdefault,
                        padding: EdgeInsets.symmetric(
                          horizontal: 30,
                          vertical: 20,
                        ),
                      ),

                      child: Row(
                        spacing: 10,
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          SvgPicture.asset(
                            'assets/svg/message.svg',
                            width: 23,
                            height: 23,
                            // colorFilter: ColorFilter.mode(AppColor.primary,),
                          ),
                          Text(
                            "Message",
                            style: TextStyle(
                              fontSize: 18,
                              fontWeight: FontWeight.w500,
                              color: AppColor.primary,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),

                const SizedBox(height: 5),

                TabBar(
                  labelColor: AppColor.primary,
                  unselectedLabelColor: Colors.grey,
                  labelStyle: TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.w600,
                  ),
                  indicatorColor: AppColor.primary,
                  indicatorWeight: 3,
                  tabs: const [
                    Tab(text: "ABOUT"),
                    Tab(text: "EVENT"),
                    Tab(text: "REVIEWS"),
                  ],
                ),

                SizedBox(
                  height: 400,
                  child: TabBarView(
                    children: [
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            "About Event",
                            style: TextStyle(
                              fontSize: 22,
                              fontWeight: FontWeight.w800,
                            ),
                          ),
                          const SizedBox(height: 10),

                          ReadMoreText(
                            "Enjoy your favorite dishe and a lovely your friends and family and have a great time. Food from local food trucks will be available for purchaco Doad MoreEnjoy your favorite dishe and a lovely your friends and family ",
                            trimLines: 4,
                            trimMode: TrimMode.Line,
                            colorClickableText: AppColor.primary,
                            trimCollapsedText: 'Read More',
                            trimExpandedText: 'Read Less',
                            style: TextStyle(
                              fontSize: 17,
                              fontWeight: FontWeight.w400,
                              wordSpacing: 1,
                              height: 1.8,
                            ),
                            moreStyle: TextStyle(color: AppColor.primary),
                          ),
                        ],
                      ),
                      Column(
                        spacing: 10,
                        children: [
                          GestureDetector(
                            onTap: () {
                              Navigator.pushNamed(
                                context,
                                AppRouter.eventsdetail,
                              );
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
                                      image: AssetImage(
                                        'assets/images/event2.png',
                                      ),
                                      width: 80,
                                      height: 100,
                                      fit: BoxFit.fill,
                                    ),
                                    SizedBox(width: 20),
                                    Expanded(
                                      child: Column(
                                        spacing: 8,
                                        crossAxisAlignment:
                                            CrossAxisAlignment.start,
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
                              Navigator.pushNamed(
                                context,
                                AppRouter.eventsdetail,
                              );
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
                                      image: AssetImage(
                                        'assets/images/event2.png',
                                      ),
                                      width: 80,
                                      height: 100,
                                      fit: BoxFit.fill,
                                    ),
                                    SizedBox(width: 20),
                                    Expanded(
                                      child: Column(
                                        spacing: 8,
                                        crossAxisAlignment:
                                            CrossAxisAlignment.start,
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
                              Navigator.pushNamed(
                                context,
                                AppRouter.eventsdetail,
                              );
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
                                      image: AssetImage(
                                        'assets/images/event2.png',
                                      ),
                                      width: 80,
                                      height: 100,
                                      fit: BoxFit.fill,
                                    ),
                                    SizedBox(width: 20),
                                    Expanded(
                                      child: Column(
                                        spacing: 8,
                                        crossAxisAlignment:
                                            CrossAxisAlignment.start,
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
                      ListView(
                        padding: EdgeInsets.all(20),
                        children: [
                          _buildReviewItem(
                            "assets/images/profile.png",
                            "Rocks Velkeinjen",
                            "10 Feb",
                          ),
                          _buildReviewItem(
                            "assets/images/profile.png",
                            "Angelina Zolly",
                            "10 Feb",
                          ),
                          _buildReviewItem(
                            "assets/images/profile.png",
                            "Zenifero Bolex",
                            "10 Feb",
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
    );
  }
}

Widget _buildReviewItem(String image, String name, String date) {
  return Container(
    margin: EdgeInsets.only(bottom: 20),
    child: Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        CircleAvatar(radius: 22, backgroundImage: AssetImage(image)),
        const SizedBox(width: 12),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    name,
                    style: TextStyle(fontWeight: FontWeight.w600, fontSize: 16),
                  ),
                  Text(date, style: TextStyle(color: Colors.grey)),
                ],
              ),
              const SizedBox(height: 5),
              Row(
                children: List.generate(
                  5,
                  (index) =>
                      Icon(Icons.star, size: 18, color: Colors.amber.shade600),
                ),
              ),
              const SizedBox(height: 5),
              Text(
                "Cinemas is the ultimate experience to see new movies in Gold Class or Vmax. Find a cinema near you.",
                style: TextStyle(fontSize: 14, height: 1.5),
              ),
            ],
          ),
        ),
      ],
    ),
  );
}
