import 'package:flutter/material.dart';
import 'package:foodapp/config/constant/color.dart';
import 'package:foodapp/views/details_screen.dart';

class Food {
  final String title;
  final String description;
  final String image;
  final double price;
  final double rating;

  Food({
    required this.title,
    required this.description,
    required this.image,
    required this.price,
    required this.rating,
  });
}

class BestSellerScreen extends StatefulWidget {
  const BestSellerScreen({super.key});

  @override
  State<BestSellerScreen> createState() => _BestSellerScreenState();
}

class _BestSellerScreenState extends State<BestSellerScreen> {
  final List<Food> foods = [
    Food(
      title: "Sunny Bruschetta",
      description: "Lorem ipsum dolor sit ametLorem ipsum dolor sit amet",
      image: "assets/images/b1.png",
      price: 15.00,
      rating: 5.0,
    ),
    Food(
      title: "Gourmet Grilled Skewers",
      description: "Lorem ipsum dolor sit ametLorem ipsum dolor sit amet",
      image: "assets/images/b2.png",
      price: 12.00,
      rating: 4.5,
    ),
    Food(
      title: "Barbecue Tacos",
      description: "Lorem ipsum dolor sit amet Lorem ipsum dolor sit amet",
      image: "assets/images/b3.png",
      price: 15.00,
      rating: 4.0,
    ),
    Food(
      title: "Barbecue Tacos",
      description: "Lorem ipsum dolor sit amet Lorem ipsum dolor sit amet",
      image: "assets/images/b3.png",
      price: 15.00,
      rating: 4.0,
    ),
    Food(
      title: "Barbecue Tacos",
      description: "Lorem ipsum dolor sit amet Lorem ipsum dolor sit amet",
      image: "assets/images/b3.png",
      price: 15.00,
      rating: 4.0,
    ),
    Food(
      title: "Barbecue Tacos",
      description: "Lorem ipsum dolor sit amet Lorem ipsum dolor sit amet",
      image: "assets/images/b3.png",
      price: 15.00,
      rating: 4.0,
    ),
    Food(
      title: "Barbecue Tacos",
      description: "Lorem ipsum dolor sit amet Lorem ipsum dolor sit amet",
      image: "assets/images/b3.png",
      price: 15.00,
      rating: 4.0,
    ),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      resizeToAvoidBottomInset: true,
      body: Container(
        color: FColor.secondary,
        child: Column(
          children: [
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
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 40),
                    child: Text(
                      "Best Seller",
                      style: TextStyle(
                        color: FColor.fontColorLite,
                        fontSize: 25,
                        fontWeight: FontWeight.w900,
                        letterSpacing: 1,
                      ),
                    ),
                  ),
                ],
              ),
            ),

            Expanded(
              child: Container(
                padding: const EdgeInsets.symmetric(
                  horizontal: 20,
                  vertical: 30,
                ),
                width: double.infinity,
                decoration: BoxDecoration(
                  color: FColor.fontColorLite,
                  borderRadius: const BorderRadius.vertical(
                    top: Radius.circular(35),
                  ),
                ),
                child: SingleChildScrollView(
                  physics: const BouncingScrollPhysics(),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Container(
                        alignment: Alignment.center,
                        child: const Text(
                          "Discover our most popular dishes!",
                          style: TextStyle(
                            fontSize: 18,
                            fontWeight: FontWeight.w600,
                            color: FColor.primary,
                          ),
                        ),
                      ),
                      const SizedBox(height: 20),

                      GridView.builder(
                        padding: EdgeInsets.zero,
                        shrinkWrap: true,
                        physics: const NeverScrollableScrollPhysics(),
                        gridDelegate:
                            const SliverGridDelegateWithFixedCrossAxisCount(
                              crossAxisCount: 2,
                              childAspectRatio: 0.75,
                              crossAxisSpacing: 0,
                              mainAxisSpacing: 0,
                            ),
                        itemCount: foods.length,
                        itemBuilder: (context, index) {
                          return FoodCard(food: foods[index]);
                        },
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

class FoodCard extends StatelessWidget {
  final Food food;
  const FoodCard({super.key, required this.food});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(12),
      child: GestureDetector(
        onTap: () {
          Navigator.push(
            context,
            MaterialPageRoute(builder: (context) => DetailsScreen()),
          );
        },
        child: Column(
          mainAxisAlignment: MainAxisAlignment.start,
          children: [
            Stack(
              children: [
                Image(image: AssetImage(food.image)),
                Positioned(
                  top: 8,
                  right: 8,
                  child: CircleAvatar(
                    radius: 12,
                    backgroundColor: Colors.white,
                    child: Icon(
                      Icons.favorite_outlined,
                      color: Colors.red,
                      size: 20,
                    ),
                  ),
                ),
                Positioned(
                  bottom: 12,
                  right: 0,
                  child: Container(
                    padding: EdgeInsets.symmetric(horizontal: 4),
                    decoration: BoxDecoration(
                      color: FColor.primary,
                      borderRadius: BorderRadius.only(
                        topLeft: Radius.circular(8),
                        bottomLeft: Radius.circular(8),
                      ),
                    ),
                    child: Text(
                      food.price.toStringAsFixed(2),
                      style: TextStyle(
                        color: FColor.fontColorLite,
                        fontSize: 12,
                      ),
                    ),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 5),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Container(
                  width: 120,
                  child: Text(
                    food.title,
                    style: TextStyle(
                      fontWeight: FontWeight.w500,
                      color: FColor.fontColor,
                      fontSize: 15,
                    ),
                    softWrap: true,
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                  ),
                ),
                Container(
                  padding: EdgeInsets.symmetric(horizontal: 2, vertical: 0),
                  decoration: BoxDecoration(
                    color: FColor.primary,
                    borderRadius: BorderRadius.circular(8),
                  ),
                  child: Row(
                    spacing: 2,
                    children: [
                      Text(
                        food.rating.toString(),
                        style: TextStyle(
                          fontWeight: FontWeight.w500,
                          color: FColor.fontColorLite,
                          fontSize: 12,
                        ),
                      ),
                      Icon(Icons.star, size: 12, color: FColor.secondary),
                    ],
                  ),
                ),
              ],
            ),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Container(
                  width: 130,
                  child: Text(
                    food.description,
                    style: TextStyle(
                      fontWeight: FontWeight.w500,
                      color: FColor.fontColor,
                      fontSize: 12,
                    ),
                    softWrap: true,
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                  ),
                ),
                Container(
                  padding: EdgeInsets.all(3),
                  decoration: BoxDecoration(
                    color: FColor.primary,
                    borderRadius: BorderRadius.circular(8),
                  ),
                  child: Icon(
                    Icons.shopping_cart_outlined,
                    size: 15,
                    color: FColor.fontColorLite,
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
