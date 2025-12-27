import 'package:flutter/material.dart';
// import '../domain/auth_entity.dart';
// import '../data/auth_repository_impl.dart';

class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  @override
  Widget build(BuildContext context) {
    // final emailController = TextEditingController();
    // final passwordController = TextEditingController();
    // final repo = AuthRepositoryImpl();

    // UserEntity? currentUser;
    // String message = "";

    // Future<void> handleLogin() async {
    //   UserEntity? user = await repo.login(
    //     emailController.text,
    //     passwordController.text,
    //   );
    // }

    // setState(() {
    //   currentUser = user;
    //   if (user != null) {
    //     message = "✅ Logged in as ${user.email}";
    //   } else {
    //     message = "❌ Invalid email or password";
    //   }
    // });

    return Scaffold(
      // backgroundColor: Color(0xFFF5CB58),
      // appBar: PreferredSize(
      //   preferredSize: Size(double.infinity, 150),
      //   child: AppBar(
      //     backgroundColor: Color(0xFFF5CB58),
      //     automaticallyImplyLeading: false,
      //     title: Padding(
      //       padding: const EdgeInsets.only(top: 30),
      //       child: Center(
      //         child: Text(
      //           "Hello!",
      //           style: TextStyle(
      //             color: Colors.white,
      //             fontSize: 40,
      //             fontWeight: FontWeight.bold,
      //           ),
      //         ),
      //       ),
      //     ),
      //   ),
      // ),
      body: Container(
        color: Color(0xFFF5CB58),
        child: Column(
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.center,

              children: [
                Padding(
                  padding: const EdgeInsets.all(50.0),
                  child: Text(
                    "Hello!",
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 35,
                      fontWeight: FontWeight.w900,
                      fontStyle: FontStyle.italic,
                    ),
                  ),
                ),
              ],
            ),
            Expanded(
              child: Container(
                alignment: Alignment.topLeft,
                // mainAxisAlignment: MainAxisAlignment.start,
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.only(
                    topLeft: Radius.circular(50),
                    topRight: Radius.circular(50),
                  ),
                ),
                width: double.infinity,
                // height: MediaQuery.of(context).size.height/2,
                child: Column(
                  children: [
                    Container(
                      padding: EdgeInsets.all(20),
                      child: Column(
                        children: [
                          Text(
                            "Welcome",
                            style: TextStyle(
                              fontSize: 20,
                              fontWeight: FontWeight.w900,
                              fontStyle: FontStyle.italic,
                            ),
                          ),
                        ],
                      ),
                    ),
                    Text(
                      "Email or Mobile Number",
                      style: TextStyle(
                        fontSize: 20,
                        fontWeight: FontWeight.w900,
                        fontStyle: FontStyle.italic,
                      ),
                    ),
                    Text(
                      "Password",
                      style: TextStyle(
                        fontSize: 20,
                        fontWeight: FontWeight.w900,
                        fontStyle: FontStyle.italic,
                      ),
                    ),
                    // Text(
                    //   "Welcome",
                    //   style: TextStyle(
                    //     color: Colors.white,
                    //     fontSize: 35,
                    //     fontWeight: FontWeight.w900,
                    //     fontStyle: FontStyle.italic,
                    //   ),
                    // ),
                    // Text(
                    //   "Welcome",
                    //   style: TextStyle(
                    //     color: Colors.white,
                    //     fontSize: 35,
                    //     fontWeight: FontWeight.w900,
                    //     fontStyle: FontStyle.italic,
                    //   ),
                    // ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
