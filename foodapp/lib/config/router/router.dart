import 'package:flutter/material.dart';
import 'package:foodapp/config/router/bottom_navigation.dart';
import 'package:foodapp/views/add_new_address.dart';
import 'package:foodapp/views/add_new_card.dart';
import 'package:foodapp/views/contactus_screen.dart';
import 'package:foodapp/views/delivery_address.dart';
import 'package:foodapp/views/login_screen.dart';
import 'package:foodapp/views/cart_screen.dart';
// import 'package:foodapp/views/home_screen.dart';
import 'package:foodapp/views/my_profile.dart';
import 'package:foodapp/views/notification_screen.dart';
import 'package:foodapp/views/cancel_order.dart';
import 'package:foodapp/views/order_screen.dart';
import 'package:foodapp/views/payment_methods.dart';
import 'package:foodapp/views/register_screen.dart';
import 'package:foodapp/views/review_screen.dart';
import 'package:foodapp/views/set_password.dart';
import 'package:foodapp/views/settings_screen.dart';
import 'package:foodapp/views/welcome_screen.dart';

class AppRouter {
  static const String welcome = '/welcome';
  static const String login = '/login';
  static const String register = '/register';
  static const String home = '/home';
  static const String notification = '/notification';
  static const String order = '/order';
  static const String cancelorder = '/cancelorder';
  static const String profile = '/profile';
  static const String cart = '/cart';
  static const String review = '/review';
  static const String fingerprint = '/fingerprint';
  static const String setpassword = '/setpassword';
  static const String contactus = '/contactus';
  static const String deliveryaddress = '/deliveryaddress';
  static const String setting = '/settings';
  static const String addnewaddress = '/addnewaddress';
  static const String paymentmethod = '/paymentmethod';
  static const String addnewpaymentmethod = '/addnewpaymentmethod';

  static Route<dynamic> generateRoute(RouteSettings settings) {
    switch (settings.name) {
      case welcome:
        return MaterialPageRoute(builder: (_) => const WelcomeScreen());
      case home:
        return MaterialPageRoute(builder: (_) => const BottomNavigation());
      case login:
        return MaterialPageRoute(builder: (_) => const LoginScreen());
      case register:
        return MaterialPageRoute(builder: (_) => const RegisterScreen());
      case setpassword:
        return MaterialPageRoute(builder: (_) => const SetPassword());
      case notification:
        return MaterialPageRoute(builder: (_) => const NotificationScreen());
      case order:
        return MaterialPageRoute(builder: (_) => const OrderScreen());
      case cancelorder:
        return MaterialPageRoute(builder: (_) => const CancelOrder());
      case profile:
        return MaterialPageRoute(builder: (_) => const MyProfile());
      case cart:
        return MaterialPageRoute(builder: (_) => const CartScreen());
      case contactus:
        return MaterialPageRoute(builder: (_) => const ContactusScreen());
      case review:
        return MaterialPageRoute(builder: (_) => const ReviewScreen());
      case deliveryaddress:
        return MaterialPageRoute(builder: (_) => const DeliveryAddress());
      case setting:
        return MaterialPageRoute(builder: (_) => const SettingsScreen());
      case addnewaddress:
        return MaterialPageRoute(builder: (_) => const AddNewAddress());
      case paymentmethod:
        return MaterialPageRoute(builder: (_) => const PaymentMethods());
       case addnewpaymentmethod:
        return MaterialPageRoute(builder: (_) => const AddNewCard());


      default:
        return MaterialPageRoute(builder: (_) => const BottomNavigation());
    }
  }
}
