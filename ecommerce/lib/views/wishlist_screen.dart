import 'package:ecommerce/model/product_model.dart';
import 'package:ecommerce/views/product_details_screen.dart';
import 'package:flutter/material.dart';
import 'package:flutter_rating/flutter_rating.dart';

class WishlistScreen extends StatefulWidget {

  const WishlistScreen({super.key});

  @override
  State<WishlistScreen> createState() => _WishlistScreenState();
}


class _WishlistScreenState extends State<WishlistScreen> {
  final List<ProductModel> products = [
    ProductModel(
      title: "Black Winter...",
      subtitle: "Andrew and Vanden Graaf contro-passible jacket...",
      price: "¥2,000",
      image: "assets/images/d3.png",
    ),
    ProductModel(
      title: "Mens Starry",
      subtitle: "Andrew and Vanden Graaf contro-passible jacket...",
      price: "¥2,000",
      image: "assets/images/d1.png",
    ),
    ProductModel(
      title: "Black Dress",
      subtitle: "Andrew and Vanden Graaf contro-passible jacket...",
      price: "¥2,000",
      image: "assets/images/g6.png",
    ),
    ProductModel(
      title: "Pink Embroide...",
      subtitle: "Martin Starry Sky Printed Blast KOK Custom Fabric",
      price: "¥299",
      image: "assets/images/g5.png",
    ),
    ProductModel(
      title: "Flare Dress",
      subtitle: "Andhraia Black & Rust Orange Fixed Pitch Tinted Mall F...",
      price: "¥1,990",
      image: "assets/images/g4.png",
    ),
    ProductModel(
      title: "denim dress",
      subtitle: "Blue cotton denim dress Look 2.Printed cotton of...",
      price: "¥999",
      image: "assets/images/g3.png",
    ),
    ProductModel(
      title: "Jordan Stay",
      subtitle: "The classic Air Jardeter 12 to create a black black fruit...",
      price: "¥4,999",
      image: "assets/images/s3.png",
    ),
    ProductModel(
      title: "Realme 7",
      subtitle: "& CB ROW | €6 CB ROW | Expendable Upto 25%...",
      price: "¥1,499",
      image: "assets/images/m1.png",
    ),
    ProductModel(
      title: "Sony PS4",
      subtitle: "Sony PS4 Company, ITB 5lm with 3 Garrote Gain Units...",
      price: "¥1,999",
      image: "assets/images/ps5.png",
    ),
    ProductModel(
      title: "Black Jacket 12...",
      subtitle: "This warm and comfortable jacket is great for teams...",
      price: "¥2,999",
      image: "assets/images/d2.png",
    ),
    ProductModel(
      title: "D7200 Digital C...",
      subtitle: "D7200 Digital Camera (Miscuit) 18 New Avda...",
      price: "¥26,099",
      image: "assets/images/c1.png",
    ),
    ProductModel(
      title: "men's & boys s...",
      subtitle: "Sony Walker Derby Brown Ferrari Shore",
      price: "¥999",
      image: "assets/images/s2.png",
    ),
  ];

  @override
  Widget build(BuildContext context) {
    double screenWidth = MediaQuery.of(context).size.width;
    double screenHeight = MediaQuery.of(context).size.height;
    return Scaffold(
      body: SafeArea(
         minimum: const EdgeInsets.only(right: 20, left: 20, top: 20),
        child: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Padding(
                padding: const EdgeInsets.all(10),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      "Wishlist",
                      style: TextStyle(
                        fontSize: 30,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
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
              ),
              GridView.builder(
                shrinkWrap: true,
                physics: const NeverScrollableScrollPhysics(),
                gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: 2,
                  childAspectRatio: 0.6,
                  crossAxisSpacing: 10,
                  mainAxisSpacing: 10,
                ),
                itemCount: products.length,
                itemBuilder: (context, index) {
                  final ProductModel product = products[index];
                  return GestureDetector(
                    onTap: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (context) => ProductDetailsScreen(product: product,),
                        ),
                      );
                    },
                    child: Card(
                      color: Colors.white,
                      elevation: 2,
                      clipBehavior: Clip.antiAlias,
                      margin: EdgeInsets.zero,

                      child: Column(
                        spacing: 5,
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Image.asset(
                            product.image,
                            width: screenWidth * 1,
                            height: screenHeight * 0.2,
                            fit: BoxFit.cover,
                          ),
                          Padding(
                            padding: const EdgeInsets.symmetric(horizontal: 10),
                            child: Column(
                              spacing: 8,
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  product.title,
                                  style: TextStyle(
                                    fontSize: 20,
                                    fontWeight: FontWeight.w500,
                                  ),
                                  softWrap: true,
                                  maxLines: 1,
                                  overflow: TextOverflow.ellipsis,
                                ),
                                Text(
                                  product.subtitle,
                                  style: TextStyle(fontSize: 12),
                                  softWrap: true,
                                  maxLines: 2,
                                  overflow: TextOverflow.ellipsis,
                                ),
                                Row(
                                  mainAxisAlignment:
                                      MainAxisAlignment.spaceBetween,
                                  crossAxisAlignment: CrossAxisAlignment.center,
                                  children: [
                                    Text(
                                      product.price,
                                      style: TextStyle(fontSize: 15),
                                      softWrap: true,
                                      maxLines: 2,
                                      overflow: TextOverflow.ellipsis,
                                    ),
                                    Column(
                                      crossAxisAlignment:
                                          CrossAxisAlignment.start,
                                      children: [
                                        StarRating(rating: 3.5, size: 15),
                                        const SizedBox(
                                          width: 5,
                                        ), // Added spacing
                                        Text(
                                          "146954",
                                          style: TextStyle(
                                            fontWeight: FontWeight.bold,
                                            fontSize: 13,
                                            color: Colors.grey,
                                          ),
                                        ),
                                      ],
                                    ),
                                  ],
                                ),
                              ],
                            ),
                          ),
                        ],
                      ),
                    ),
                  );
                },
              ),
            ],
          ),
        ),
      ),
    );
  }
}
