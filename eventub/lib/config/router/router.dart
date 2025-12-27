import 'package:eventub/config/router/bottom_navigation.dart';
import 'package:eventub/view/add_events_screen.dart';
import 'package:eventub/view/all_events_screen.dart';
import 'package:eventub/view/events_detail_screen.dart';
// import 'package:eventub/view/home_screen.dart';
import 'package:eventub/view/notification_screen.dart';
import 'package:eventub/view/organizer_profile_screen.dart';
import 'package:eventub/view/profile_screen.dart';
import 'package:eventub/view/search_event_screen.dart';
import 'package:flutter/material.dart';

class AppRouter {
  static const String home = '/home';
  static const String notification = '/notification';
  static const String allevents = '/allevents';
  static const String addevents = '/addevents';
  static const String eventsdetail = '/eventsdetail';
  static const String searchevents = '/searchevents';
  static const String organizerprofile = '/organizerprofile';
  // static const String profile = '/profile';

  static Route<dynamic> generateRoute(RouteSettings settings) {
    switch (settings.name) {
      case home:
        return MaterialPageRoute(builder: (_) => const BottomNavigation());
      // case home:
      //   return MaterialPageRoute(builder: (_) => const HomeScreen());
      case notification:
        return MaterialPageRoute(builder: (_) => const NotificationScreen());
      case allevents:
        return MaterialPageRoute(builder: (_) => const AllEventsScreen());
      case addevents:
        return MaterialPageRoute(builder: (_) => const AddEventsScreen());
      case eventsdetail:
        return MaterialPageRoute(builder: (_) => const EventsDetailScreen());
      case searchevents:
        return MaterialPageRoute(builder: (_) => const SearchEventScreen());
      case organizerprofile:
        return MaterialPageRoute(
          builder: (_) => const OrganizerProfileScreen(),
        );
      // case profile:
      //   return MaterialPageRoute(builder: (_) => const ProfileScreen());

      default:
        return MaterialPageRoute(builder: (_) => const BottomNavigation());
    }
  }
}
