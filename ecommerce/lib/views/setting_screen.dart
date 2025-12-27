import 'package:ecommerce/congfig/app_color.dart';
import 'package:ecommerce/views/chango_password.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';

class SettingScreen extends StatefulWidget {
  const SettingScreen({super.key});

  @override
  State<SettingScreen> createState() => _SettingScreenState();
}

class _SettingScreenState extends State<SettingScreen> {
  bool isEdit = false;
  bool isLoading = false;

  Uint8List? _imageBytes;

  final TextEditingController emailController = TextEditingController(
    text: "aashifa@gmail.com",
  );
  final TextEditingController passwordController = TextEditingController(
    text: "***************",
  );
  final TextEditingController pincodeController = TextEditingController(
    text: "450116",
  );
  final TextEditingController addressController = TextEditingController(
    text: "216 St Paul's Rd,",
  );
  final TextEditingController cityController = TextEditingController(
    text: "London",
  );
  final TextEditingController stateController = TextEditingController(
    text: "N1 2LL,",
  );
  final TextEditingController countryController = TextEditingController(
    text: "United Kingdom",
  );
  final TextEditingController bankaccouController = TextEditingController(
    text: "204356XXXXXXX",
  );
  final TextEditingController accountholderController = TextEditingController(
    text: "Abhiraj Sisodiya",
  );
  final TextEditingController ifsccodeController = TextEditingController(
    text: "SBIN00428",
  );

  Future<void> pickimage() async {
    try {
      final ImagePicker picker = ImagePicker();
      final image = await picker.pickImage(source: ImageSource.gallery);

      // if (image != null) {
      //   final bytes = await image.readAsBytes();
      //   setState(() {
      //     _imageBytes = bytes;
      //   });
      // }
    } catch (e) {
      print('Error picking image: $e');
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text('Cannot access gallery. Please check permissions.'),
          backgroundColor: Colors.red,
        ),
      );
    }
  }

  Future<void> createAccount() async {
    setState(() => isLoading = true);

    await Future.delayed(const Duration(seconds: 2));

    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Row(
          children: [
            Icon(Icons.check_circle, color: Colors.white),
            Text("Details Added successfully! 🎉"),
          ],
        ),
        backgroundColor: Colors.green,
        behavior: SnackBarBehavior.floating,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
        duration: const Duration(seconds: 3),
      ),
    );
    setState(() => isLoading = false);
    setState(() => isEdit = false);
  }

  @override
  Widget build(BuildContext context) {
    double screenWidth = MediaQuery.of(context).size.width;
    double screenHeight = MediaQuery.of(context).size.height;

    return Scaffold(
      body: SafeArea(
        minimum: EdgeInsets.only(top: 50, right: 30, left: 30),
        child: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Center(
                child: Stack(
                  clipBehavior: Clip.none,
                  children: [
                    Container(
                      width: screenWidth * 0.3,
                      decoration: BoxDecoration(
                        color: AppColor.primary,
                        borderRadius: BorderRadius.circular(100),
                      ),
                      child: isEdit
                          ? InkWell(
                              onTap: pickimage,
                              child: Stack(
                                children: [
                                  Opacity(
                                    opacity: 0.5,
                                    child: ClipRRect(
                                      borderRadius: BorderRadius.circular(100),
                                      child: Image.asset(
                                        "assets/images/profile.jpg",
                                        fit: BoxFit.cover,
                                        width: screenWidth * 0.3,
                                      ),
                                    ),
                                  ),
                                  Center(
                                    heightFactor: 3,
                                    child: Icon(
                                      Icons.camera_alt_rounded,
                                      color: Colors.white,
                                      size: 40,
                                    ),
                                  ),
                                ],
                              ),
                            )
                          : Image.asset(
                              "assets/images/profile.jpg",
                              fit: BoxFit.cover,
                            ),
                    ),
                    Positioned(
                      right: 0,
                      bottom: -10,
                      child: Container(
                        padding: EdgeInsets.all(2),
                        decoration: BoxDecoration(
                          color: isEdit ? null : Colors.blue,
                          borderRadius: BorderRadius.circular(100),
                          border: Border.all(width: 5, color: Colors.white),
                        ),
                        child: isEdit
                            ? null
                            : GestureDetector(
                                onTap: () {
                                  setState(() {
                                    isEdit = !isEdit;
                                  });
                                },
                                child: Icon(Icons.edit, color: Colors.white),
                              ),
                      ),
                    ),
                  ],
                ),
              ),
              SizedBox(height: 30),
              Text(
                "Personal Details",
                style: TextStyle(fontSize: 20, fontWeight: FontWeight.w700),
              ),
              SizedBox(height: 20),
              Text("Email", style: TextStyle(fontSize: 17)),
              SizedBox(height: 10),
              TextField(
                enabled: isEdit,
                controller: emailController,
                decoration: InputDecoration(
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.all(
                      Radius.circular(8.0),
                    ), // Optional: adds rounding
                  ),
                  hintText: "Email",
                ),
              ),
              SizedBox(height: 30),
              Text("Password", style: TextStyle(fontSize: 17)),
              SizedBox(height: 10),
              TextField(
                enabled: isEdit,
                controller: passwordController,
                decoration: InputDecoration(
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.all(Radius.circular(8.0)),
                  ),

                  hintText: "Password",
                ),
              ),
              SizedBox(height: 15),
              GestureDetector(
                onTap: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(builder: (context) => ChangoPassword()),
                  );
                },
                child: Container(
                  alignment: Alignment(1, 1),
                  child: Text(
                    "Change Password",
                    style: TextStyle(
                      fontSize: 15,
                      color: AppColor.primary,
                      fontWeight: FontWeight.w600,
                      decoration: TextDecoration.underline,
                      decorationThickness: 2,
                      decorationColor: AppColor.primary,
                    ),
                  ),
                ),
              ),
              Container(
                margin: EdgeInsets.symmetric(vertical: 25),
                width: screenWidth * 1,
                decoration: BoxDecoration(
                  border: Border.all(width: 0.5, color: Colors.grey.shade400),
                ),
              ),

              Text(
                "Business Address Details",
                style: TextStyle(fontSize: 20, fontWeight: FontWeight.w700),
              ),
              SizedBox(height: 20),
              Text("Pincode", style: TextStyle(fontSize: 17)),
              SizedBox(height: 10),
              TextField(
                enabled: isEdit,
                controller: pincodeController,
                decoration: InputDecoration(
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.all(Radius.circular(8.0)),
                  ),
                  hintText: "450116",
                ),
              ),
              SizedBox(height: 30),
              Text("Address", style: TextStyle(fontSize: 17)),
              SizedBox(height: 10),
              TextField(
                enabled: isEdit,
                controller: addressController,
                decoration: InputDecoration(
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.all(Radius.circular(8.0)),
                  ),
                  hintText: "216 St Paul's Rd,",
                ),
              ),

              SizedBox(height: 20),
              Text("City", style: TextStyle(fontSize: 17)),
              SizedBox(height: 10),
              TextField(
                enabled: isEdit,
                controller: cityController,
                decoration: InputDecoration(
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.all(Radius.circular(8.0)),
                  ),
                  hintText: "London",
                ),
              ),

              SizedBox(height: 20),
              Text("State", style: TextStyle(fontSize: 17)),
              SizedBox(height: 10),
              TextField(
                enabled: isEdit,
                controller: stateController,
                decoration: InputDecoration(
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.all(Radius.circular(8.0)),
                  ),
                  hintText: "N1 2LL,",
                ),
              ),

              SizedBox(height: 20),
              Text("Country", style: TextStyle(fontSize: 17)),
              SizedBox(height: 10),
              TextField(
                enabled: isEdit,
                controller: countryController,
                decoration: InputDecoration(
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.all(Radius.circular(8.0)),
                  ),
                  hintText: "United Kingdom",
                ),
              ),

              Container(
                margin: EdgeInsets.symmetric(vertical: 25),
                width: screenWidth * 1,
                decoration: BoxDecoration(
                  border: Border.all(width: 0.5, color: Colors.grey.shade400),
                ),
              ),

              Text(
                "Bank Account Details",
                style: TextStyle(fontSize: 20, fontWeight: FontWeight.w700),
              ),
              SizedBox(height: 20),
              Text("Bank Account Number", style: TextStyle(fontSize: 17)),
              SizedBox(height: 10),
              TextField(
                enabled: isEdit,
                controller: bankaccouController,
                decoration: InputDecoration(
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.all(
                      Radius.circular(8.0),
                    ), // Optional: adds rounding
                  ),
                  hintText: "204356XXXXXXX",
                ),
              ),
              SizedBox(height: 30),
              Text("Account Holder's Name", style: TextStyle(fontSize: 17)),
              SizedBox(height: 10),
              TextField(
                enabled: isEdit,
                controller: accountholderController,
                decoration: InputDecoration(
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.all(Radius.circular(8.0)),
                  ),
                  hintText: "Abhiraj Sisodiya",
                ),
              ),

              SizedBox(height: 20),
              Text("IFSC Code", style: TextStyle(fontSize: 17)),
              SizedBox(height: 10),
              TextField(
                enabled: isEdit,
                controller: ifsccodeController,
                decoration: InputDecoration(
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.all(Radius.circular(8.0)),
                  ),
                  hintText: "SBIN00428",
                ),
              ),

              Container(
                margin: EdgeInsets.symmetric(vertical: 25),
                width: screenWidth * 1,
                decoration: BoxDecoration(
                  border: Border.all(width: 0.5, color: Colors.grey.shade400),
                ),
              ),

              IgnorePointer(
                ignoring: !isEdit,
                child: GestureDetector(
                  onTap: isLoading ? null : createAccount,
                  child: Container(
                    alignment: Alignment.center,
                    width: screenWidth * 1,
                    margin: EdgeInsets.symmetric(vertical: screenHeight * 0.03),
                    padding: EdgeInsets.symmetric(
                      horizontal: screenWidth * 0.2,
                      vertical: screenHeight * 0.015,
                    ),
                    decoration: BoxDecoration(
                      color: isEdit ? AppColor.primary : Colors.pinkAccent,
                      borderRadius: BorderRadius.circular(5),
                    ),
                    child: isLoading
                        ? SizedBox(
                            child: CircularProgressIndicator(
                              color: Colors.white,
                              strokeWidth: 3,
                            ),
                          )
                        : Text(
                            "Save",
                            style: TextStyle(
                              color: isEdit ? Colors.white : Colors.white70,
                              fontWeight: FontWeight.bold,
                              fontSize: 20,
                            ),
                            textAlign: TextAlign.center,
                          ),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
