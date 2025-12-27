import 'package:eventub/config/colors/colors.dart';
import 'package:eventub/config/router/router.dart';
import 'package:flutter/material.dart';
// import 'package:flutter/services.dart';
import 'package:share_plus/share_plus.dart';

class EventsDetailScreen extends StatefulWidget {
  const EventsDetailScreen({super.key});

  @override
  State<EventsDetailScreen> createState() => _EventsDetailScreenState();
}

class _EventsDetailScreenState extends State<EventsDetailScreen> {
  bool clicked = false;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      // appBar: AppBar(
      //   toolbarHeight: 100,
      //   actions: [

      // Image(
      //   image: AssetImage("assets/images/event2.png"),
      //   width: 300,
      //   // height: 20,
      //   fit: BoxFit.fill,
      // ),
      //   ],
      // ),
      body: SingleChildScrollView(
        scrollDirection: Axis.vertical,
        // physics: ScrollPhysics(),
        child: Column(
          children: [
            Stack(
              clipBehavior: Clip.none,
              children: [
                // Container(
                //   child:
                Image(
                  image: AssetImage("assets/images/event2.png"),
                  width: double.infinity,
                  // height: 20,
                  fit: BoxFit.fill,
                ),
                // ),
                Positioned(
                  top: 40,
                  left: 25,
                  child: Container(
                    // padding: EdgeInsets.all(0),
                    decoration: BoxDecoration(
                      color: AppColor.textprimary,
                      borderRadius: BorderRadius.circular(30),
                    ),
                    child: IconButton(
                      icon: Icon(
                        Icons.arrow_back,
                        color: AppColor.textdefault,
                        size: 30,
                      ),
                      onPressed: () {
                        Navigator.pop(context);
                      },
                    ),
                  ),
                ),
                Positioned(
                  top: 45,
                  left: 82,
                  child: Text(
                    "Events Details",
                    style: TextStyle(fontSize: 25, fontWeight: FontWeight.w500),
                  ),
                ),
                Positioned(
                  top: 40,
                  right: 25,
                  child: Container(
                    // padding: EdgeInsets.all(8),
                    decoration: BoxDecoration(
                      color: Color(0xFFFFFFFF).withValues(alpha: 0.6),
                      borderRadius: BorderRadius.circular(10),
                    ),
                    child: IconButton(
                      icon: Icon(
                        clicked == true
                            ? Icons.bookmark
                            : Icons.bookmark_outline_outlined,
                        color: AppColor.textprimary,
                        size: 30,
                      ),
                      onPressed: () {
                        setState(() {
                          clicked = !clicked;
                        });
                      },
                    ),
                  ),
                ),
                Positioned(
                  bottom: -35,
                  right: 40,
                  left: 40,
                  child: Container(
                    padding: EdgeInsets.symmetric(vertical: 15, horizontal: 15),
                    decoration: BoxDecoration(
                      color: AppColor.textdefault,
                      borderRadius: BorderRadius.circular(50),
                      boxShadow: const [
                        BoxShadow(
                          color: Colors.grey,
                          offset: Offset(1, 1),
                          blurRadius: 5,
                          spreadRadius: 0.1,
                        ),
                      ],
                    ),

                    // clipBehavior: Clip.none,
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      crossAxisAlignment: CrossAxisAlignment.center,
                      children: [
                        // Container(
                        //   width: 70,
                        //   child:
                        Stack(
                          // fit: StackFit.passthrough,
                          clipBehavior: Clip.none,
                          children: [
                            // Container(
                            //   child:
                            Image(
                              image: AssetImage("assets/images/profile1.png"),
                              width: 40,
                              // height: 20,
                              fit: BoxFit.fill,
                            ),
                            // ),
                            Positioned(
                              left: 20,
                              child: Image(
                                image: AssetImage("assets/images/profile1.png"),
                                width: 40,
                                // height: 20,
                                fit: BoxFit.fill,
                              ),
                            ),
                            Positioned(
                              left: 40,
                              child: Image(
                                image: AssetImage("assets/images/profile1.png"),
                                width: 40,
                                // height: 20,
                                fit: BoxFit.fill,
                              ),
                            ),
                          ],
                        ),
                        // ),
                        Text(
                          "+20 Going",
                          style: TextStyle(
                            color: AppColor.primary,
                            fontWeight: FontWeight.w600,
                            fontSize: 16,
                          ),
                        ),
                        GestureDetector(
                          child: Container(
                            decoration: BoxDecoration(
                              color: AppColor.primary,
                              borderRadius: BorderRadius.circular(10),
                            ),
                            padding: EdgeInsets.symmetric(
                              horizontal: 22,
                              vertical: 7,
                            ),
                            child: Text(
                              "Invite",
                              style: TextStyle(color: AppColor.textdefault),
                            ),
                          ),
                          onTap: () async {
                            await SharePlus.instance.share(
                              ShareParams(
                                text:
                                    'Check out this amazing app: https://example.com',
                                // optionally:
                                // subject: 'Amazing App',  // for email shares
                                // title: 'Share App',      // if supported
                              ),
                            );
                          },
                        ),
                      ],
                    ),
                  ),
                ),
              ],
            ),

            // const SizedBox(height: 40),
            Container(
              padding: EdgeInsets.only(
                left: 20,
                right: 20,
                top: 70,
                bottom: 130,
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                // mainAxisAlignment: MainAxisAlignment.start,
                children: [
                  Text(
                    "International Band Music Concert",
                    style: TextStyle(fontSize: 35, fontWeight: FontWeight.w500),
                    softWrap: true,
                  ),
                  const SizedBox(height: 10),

                  ListTile(
                    contentPadding: EdgeInsets.all(0),
                    leading: Container(
                      padding: EdgeInsets.all(10),
                      decoration: BoxDecoration(
                        color: AppColor.primary.withValues(alpha: 0.1),
                        borderRadius: BorderRadius.circular(10),
                      ),
                      child: Icon(
                        Icons.calendar_month_outlined,
                        size: 35,
                        color: AppColor.primary,
                      ),
                    ),
                    title: Text(
                      "14 December, 2021",
                      style: TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                    subtitle: Text(
                      "Tuesday, 4:00PM -9:00PM",
                      style: TextStyle(
                        fontSize: 13,
                        // color: Colors.grey
                        fontWeight: FontWeight.w400,
                      ),
                    ),
                  ),
                  ListTile(
                    contentPadding: EdgeInsets.all(0),
                    leading: Container(
                      padding: EdgeInsets.all(10),
                      decoration: BoxDecoration(
                        color: AppColor.primary.withValues(alpha: 0.1),
                        borderRadius: BorderRadius.circular(10),
                      ),
                      child: Icon(
                        Icons.location_on,
                        size: 35,
                        color: AppColor.primary,
                      ),
                    ),
                    title: Text(
                      "Gala Convention Center",
                      style: TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                    subtitle: Text(
                      "36 Guild Street London, UK",
                      style: TextStyle(
                        fontSize: 13,
                        // color: Colors.grey
                        fontWeight: FontWeight.w400,
                      ),
                    ),
                  ),
                  ListTile(
                    contentPadding: EdgeInsets.all(0),
                    leading: Image(
                      image: AssetImage("assets/images/Image.png"),
                      width: 60,
                      // height: 20,
                      fit: BoxFit.fill,
                    ),
                    title: GestureDetector(
                      child: Text(
                        "Ashfak Sayem",
                        style: TextStyle(
                          fontSize: 18,
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                      onTap: () {
                        Navigator.pushNamed(
                          context,
                          AppRouter.organizerprofile,
                        );
                      },
                    ),
                    subtitle: Text(
                      "Organizer",
                      style: TextStyle(
                        fontSize: 14,
                        // color: Colors.grey
                        fontWeight: FontWeight.w400,
                      ),
                    ),
                    trailing: GestureDetector(
                      child: Container(
                        // alignment: Alignment.centerLeft ,
                        decoration: BoxDecoration(
                          color: AppColor.primary.withValues(alpha: 0.1),
                          borderRadius: BorderRadius.circular(10),
                        ),
                        padding: EdgeInsets.symmetric(
                          horizontal: 22,
                          vertical: 7,
                        ),
                        child: Text(
                          "Follow",
                          style: TextStyle(color: AppColor.primary),
                        ),
                      ),
                      onTap: () {
                        print("clicked");
                      },
                    ),
                  ),
                  const SizedBox(height: 10),
                  Text(
                    "About Event",
                    style: TextStyle(fontSize: 25, fontWeight: FontWeight.w500),
                  ),
                  const SizedBox(height: 7),
                  Text(
                    "Enjoy your favorite dishe and a lovely your friends and family and have a great time. Food from local food trucks will be available for purchaco Doad MoreEnjoy your favorite dishe and a lovely your friends and family and have a great time. Food from local food trucks will be available for purchaco Doad MoreEnjoy your favorite dishe and a lovely your friends and family and have a great time. Food from local food trucks will be available for purchaco Doad MoreEnjoy your favorite dishe and a lovely your friends and family and have a great time. Food from local food trucks will be available for purchaco Doad MoreBUY TICKET 120Enjoy your favorite dishe and a lovely your friends and family and have a great time. Food from local food trucks will be available for purchaco Doad MoreEnjoy your favorite dishe and a lovely your friends and family and have a great time. Food from local food trucks will be available for purchaco Doad MoreEnjoy your favorite dishe and a lovely your friends and family and have a great time. Food from local food trucks will be available for purchaco Doad MoreEnjoy your favorite dishe and a lovely your friends and family and have a great time. Food from local food trucks will be available for purchaco Doad MoreEnjoy your favorite dishe and a lovely your friends and family and have a great time. Food from local food trucks will be available for purchaco Doad MoreEnjoy your favorite dishe and a lovely your friends and family and have a great time. Food from local food trucks will be available for purchaco Doad More",
                    style: TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.w400,
                      wordSpacing: 1,
                      height: 1.8,
                    ),
                    softWrap: true,
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
      floatingActionButton: FloatingActionButton.extended(
        onPressed: () {},
        backgroundColor: AppColor.primary,
        foregroundColor: AppColor.textdefault,
        // mouseCursor: SystemMouseCursors.click,
        elevation: 20,
        splashColor: AppColor.primary,
        highlightElevation: 1,
        extendedPadding: EdgeInsets.all(80),
        label: Text("BUY TICKET 120"),
        extendedTextStyle: TextStyle(fontSize: 20),
        // tooltip: "Click the button to buy the Events ticket.",
        // Container(
        //   padding: EdgeInsets.all(30),
        //   decoration: BoxDecoration(),
        //   child: Row(children: []),
        // ),
        extendedIconLabelSpacing: 15,
        icon: Icon(Icons.arrow_circle_right, size: 30),
      ),
      floatingActionButtonLocation: FloatingActionButtonLocation.centerFloat,
    );
  }
}
