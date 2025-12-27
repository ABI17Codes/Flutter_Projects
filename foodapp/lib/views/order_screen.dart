import 'package:flutter/material.dart';
import 'package:foodapp/config/constant/color.dart';
import 'package:foodapp/config/router/router.dart';
import 'package:foodapp/views/review_screen.dart';
import 'package:foodapp/widgets/line.dart';

class OrderScreen extends StatefulWidget {
  const OrderScreen({super.key});

  @override
  State<OrderScreen> createState() => _OrderScreenState();
}

class _OrderScreenState extends State<OrderScreen> {
  String selectedTab = "Active"; // default tab

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        color: FColor.secondary,
        child: Column(
          children: [
            // Top bar
            Container(
              padding: const EdgeInsets.only(
                right: 20,
                left: 20,
                top: 60,
                bottom: 30,
              ),
              child: Row(
                children: [
                  IconButton(
                    icon: Icon(
                      Icons.arrow_back_ios_new,
                      color: FColor.primary,
                      size: 25,
                    ),
                    onPressed: () {
                      Navigator.pop(context);
                    },
                  ),
                  Text(
                    "My Orders",
                    style: TextStyle(
                      color: FColor.fontColorLite,
                      fontSize: 25,
                      fontWeight: FontWeight.w900,
                      letterSpacing: 1,
                    ),
                    textAlign: TextAlign.center,
                  ),
                ],
              ),
            ),

            // Main body
            Flexible(
              child: Container(
                width: double.infinity,
                padding: const EdgeInsets.symmetric(
                  horizontal: 30,
                  vertical: 20,
                ),
                decoration: BoxDecoration(
                  color: FColor.fontColorLite,
                  borderRadius: const BorderRadius.vertical(
                    top: Radius.circular(35),
                  ),
                ),
                child: Column(
                  children: [
                    // Tabs row
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        _buildTabButton("Active"),
                        _buildTabButton("Completed"),
                        _buildTabButton("Cancelled"),
                      ],
                    ),

                    Line(color: FColor.primaryLite),

                    // Content based on selected tab
                    Expanded(child: _buildTabContent()),

                    Line(color: FColor.primaryLite),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  // 🔹 Tab button widget
  Widget _buildTabButton(String title) {
    bool isSelected = selectedTab == title;
    return TextButton(
      style: TextButton.styleFrom(
        foregroundColor: isSelected ? FColor.fontColorLite : FColor.primary,
        backgroundColor: isSelected ? FColor.primary : FColor.primaryLite,
        padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 0),
      ),
      onPressed: () {
        setState(() {
          selectedTab = title;
        });
      },
      child: Text(title, style: const TextStyle(fontSize: 15)),
    );
  }

  // 🔹 Content depending on tab
  Widget _buildTabContent() {
    if (selectedTab == "Active") {
      return _activeOrders(context);
    } else if (selectedTab == "Completed") {
      return _completedOrders();
    } else {
      return _cancelledOrders();
    }
  }

  Widget _activeOrders(BuildContext context) { 
    const String title = "Strawberry shake";
    const String date = "29 Nov, 01:20 pm";
    const double price = 20.00;
    const int items = 2;

    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 16.0, vertical: 10.0),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          
          ClipRRect(
            borderRadius: BorderRadius.circular(10),
            child: Image.asset(
              'assets/images/img.png', 
              width: 80,
              height: 120,
              fit: BoxFit.cover,
            ),
          ),

          const SizedBox(width: 12),

          Expanded(
            child: Column(
              crossAxisAlignment:
                  CrossAxisAlignment.start, 
              children: [
                
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    // Left: Item Name
                    Expanded(
                      child: Text(
                        title,
                        style: const TextStyle(
                          fontSize: 18,
                          fontWeight: FontWeight.w700,
                          color: Colors.black87,
                        ),
                        maxLines: 2,
                        overflow: TextOverflow.ellipsis,
                      ),
                    ),
                    // Right: Price
                    Text(
                      '\$${price.toStringAsFixed(2)}',
                      style: const TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.w700,
                        color: Color(0xFFF96839), // Orange/Red color
                      ),
                    ),
                  ],
                ),

                const SizedBox(height: 2),

                // Row 2: Date/Time and Item Count
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    // Left: Date/Time
                    Text(
                      date,
                      style: const TextStyle(
                        fontSize: 14,
                        fontWeight: FontWeight.w400,
                        color: Colors.grey,
                      ),
                    ),
                    // Right: Item Count
                    Text(
                      '$items items',
                      style: const TextStyle(
                        fontSize: 14,
                        fontWeight: FontWeight.w400,
                        color: Colors.grey,
                      ),
                    ),
                  ],
                ),

                const SizedBox(height: 12),

                // Row 3: Buttons
                Row(
                  children: [
                    // Left Button: Cancel Order (Filled)
                    Expanded(
                      child: Padding(
                        padding: const EdgeInsets.only(right: 8.0),
                        child: ElevatedButton(
                          onPressed: () {
                            Navigator.pushNamed(context, AppRouter.cancelorder);
                          },
                          style: ElevatedButton.styleFrom(
                            backgroundColor: const Color(
                              0xFFF96839,
                            ), // Primary Orange/Red
                            foregroundColor: Colors.white,
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(20),
                            ),
                            padding: const EdgeInsets.symmetric(vertical: 4),
                            elevation: 0,
                          ),
                          child: const Text(
                            "Cancel Order",
                            style: TextStyle(
                              fontSize: 14,
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                        ),
                      ),
                    ),
 
                    Expanded(
                      child: Padding(
                        padding: const EdgeInsets.only(left: 8.0),
                        child: OutlinedButton(
                          onPressed: () {
                            // Handle track driver
                          },
                          style: OutlinedButton.styleFrom(
                            foregroundColor: const Color(
                              0xFFF96839,
                            ), // Text color
                            backgroundColor: const Color(
                              0xFFFFECE6,
                            ), // Light background color
                            side: const BorderSide(
                              color: Color(0xFFFFECE6),
                            ), // Match border to background
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(20),
                            ),
                            padding: const EdgeInsets.symmetric(vertical: 0),
                          ),
                          child: const Text(
                            "Track Driver",
                            style: TextStyle(
                              fontSize: 14,
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  // 🔹 Completed orders widget
  Widget _completedOrders() {
    return ListView(
      padding: EdgeInsets.all(0),
      children: [
        _completedCard("Chicken Curry", "29 Nov, 01:20 pm", 50, 2),
        Line(color: FColor.primaryLite),

        _completedCard("Bean and Vegetable Burger", "10 Nov, 06:05 pm", 50, 2),
        Line(color: FColor.primaryLite),
      ],
    );
  }

  Widget _completedCard(String title, String date, double price, int items) {
    return Container(
      child: Row(
        // mainAxisAlignment: MainAxisAlignment.spaceBetween,
        crossAxisAlignment: CrossAxisAlignment.start,

        children: [
          Image.asset(
            'assets/images/img.png',
            width: 80,
            height: 120,
            fit: BoxFit.fill,
          ),
          SizedBox(width: 5),
          Expanded(
            child: Padding(
              padding: const EdgeInsets.all(8),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.start,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Container(
                        width: 150,
                        child: Text(
                          title,
                          style: TextStyle(
                            fontSize: 18,
                            fontWeight: FontWeight.bold,
                            color: Color(0xFF4C2F2F),
                          ),
                          softWrap: true,
                          maxLines: 2,
                          overflow: TextOverflow.ellipsis,
                        ),
                      ),
                      Text(
                        "\$${price.toStringAsFixed(2)}",
                        style: TextStyle(
                          fontSize: 18,
                          fontWeight: FontWeight.bold,
                          color: Color(0xFFF96839),
                        ),
                      ),
                    ],
                  ),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Container(
                        child: Text(
                          date,
                          style: TextStyle(
                            fontSize: 13,
                            color: Color(0xFF4C2F2F),
                          ),
                          softWrap: true,
                          maxLines: 2,
                          overflow: TextOverflow.ellipsis,
                        ),
                      ),
                      Text("$items items", style: TextStyle(fontSize: 14)),
                    ],
                  ),
                  Row(
                    children: [
                      Icon(
                        Icons.check_circle_outline,
                        color: Color(0xFFF96839),
                        size: 16,
                      ),
                      SizedBox(width: 4),
                      Text(
                        'Order delivered',
                        style: TextStyle(
                          fontSize: 14,
                          color: Color(0xFFF96839),
                        ),
                      ),
                    ],
                  ),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      GestureDetector(
                        child: Container(
                          padding: EdgeInsets.symmetric(
                            horizontal: 10,
                            vertical: 4,
                          ),
                          decoration: BoxDecoration(
                            color: FColor.primary,
                            borderRadius: BorderRadius.circular(20),
                          ),
                          child: Text(
                            "Leave a review",
                            style: TextStyle(
                              fontSize: 13,
                              fontWeight: FontWeight.bold,
                              color: FColor.fontColorLite,
                            ),
                            softWrap: true,
                            maxLines: 2,
                            overflow: TextOverflow.ellipsis,
                          ),
                        ),
                        onTap: () {
                          Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder: (context) => ReviewScreen(),
                            ),
                          );
                        },
                      ),
                      GestureDetector(
                        child: Container(
                          padding: EdgeInsets.symmetric(
                            horizontal: 10,
                            vertical: 4,
                          ),
                          decoration: BoxDecoration(
                            color: FColor.primaryLite,
                            borderRadius: BorderRadius.circular(20),
                          ),
                          child: Text(
                            "Order Again",
                            style: TextStyle(
                              fontSize: 13,
                              fontWeight: FontWeight.bold,
                              color: Color(0xFFF96839),
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _cancelledOrders() {
    return ListView(
      padding: EdgeInsets.all(0),
      children: [
        _cancelledCard("Sushi Wave", "02 Nov, 04:00 pm", 103, 3),
        _cancelledCard("Fruit and Berry Tea", "12 Oct, 03:15 pm", 15, 2),
      ],
    );
  }

  Widget _cancelledCard(String title, String date, double price, int items) {
    return Container(
      margin: const EdgeInsets.symmetric(vertical: 10),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Image.asset(
            'assets/images/img.png',
            width: 80,
            height: 120,
            fit: BoxFit.fill,
          ),
          Expanded(
            child: Padding(
              padding: const EdgeInsets.all(8),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.start,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Container(
                        width: 150,
                        child: Text(
                          title,
                          style: TextStyle(
                            fontSize: 18,
                            fontWeight: FontWeight.bold,
                            color: Color(0xFF4C2F2F),
                          ),
                          softWrap: true,
                          maxLines: 2,
                          overflow: TextOverflow.ellipsis,
                        ),
                      ),
                      Text(
                        "\$${price.toStringAsFixed(2)}",
                        style: TextStyle(
                          fontSize: 18,
                          fontWeight: FontWeight.bold,
                          color: Color(0xFFF96839),
                        ),
                      ),
                    ],
                  ),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Container(
                        child: Text(
                          date,
                          style: TextStyle(
                            fontSize: 13,
                            color: Color(0xFF4C2F2F),
                          ),
                          softWrap: true,
                          maxLines: 2,
                          overflow: TextOverflow.ellipsis,
                        ),
                      ),
                      Text("$items items", style: TextStyle(fontSize: 14)),
                    ],
                  ),
                  Row(
                    children: [
                      Icon(
                        Icons.cancel_outlined,
                        color: Color(0xFFF96839),
                        size: 16,
                      ),
                      SizedBox(width: 4),
                      Text(
                        'Order delivered',
                        style: TextStyle(
                          fontSize: 14,
                          color: Color(0xFFF96839),
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
