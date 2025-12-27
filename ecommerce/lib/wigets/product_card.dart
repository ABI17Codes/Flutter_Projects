import 'package:ecommerce/congfig/app_color.dart';
import 'package:flutter/material.dart';
import 'package:flutter_rating/flutter_rating.dart';

class ProductCard extends StatefulWidget {
  const ProductCard({super.key});

  @override
  State<ProductCard> createState() => _ProductCardState();
}

class _ProductCardState extends State<ProductCard> {
  final List<Map<String, String>> items = [
    {
      "name": "Women Printed Kurta",
      "des": "Neque porro quisquam est qui Neque porro quisquam est qu",
      "image": "assets/images/g1.png",
      "prize": "\$2055",
      "oprize": "\$4055",
      "dis": "50%off",
    },
    {
      "name": "Women Printed Kurta",
      "des": "Neque porro quisquam est qui Neque porro quisquam est qu",
      "image": "assets/images/s1.png",
      "prize": "\$2055",
      "oprize": "\$4055",
      "dis": "50%off",
    },
    {
      "name": "Women Printed Kurta",
      "des": "Neque porro quisquam est qui Neque porro quisquam est qu",
      "image": "assets/images/g1.png",
      "prize": "\$2055",
      "oprize": "\$4055",
      "dis": "50%off",
    },
    {
      "name": "Women Printed Kurta",
      "des": "Neque porro quisquam est qui Neque porro quisquam est qu",
      "image": "assets/images/s1.png",
      "prize": "\$2055",
      "oprize": "\$4055",
      "dis": "50%off",
    },
  ];

  @override
  Widget build(BuildContext context) {
    double screenWidth = MediaQuery.of(context).size.width;
    return ListView.builder(
      itemCount: items.length,
      scrollDirection: Axis.horizontal,
      itemBuilder: (context, index) {
        final item = items[index];
        return GestureDetector(
          onTap: () {},
          child: Container(
            width: screenWidth * 0.5,
            padding: EdgeInsets.only(right: screenWidth * 0.05),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.start,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Image.asset(item["image"]!, alignment: Alignment.center),
                const SizedBox(height: 5),
                Text(
                  item["name"]!,
                  style: const TextStyle(
                    fontWeight: FontWeight.bold,
                    fontSize: 15,
                  ),
                ),
                const SizedBox(height: 5),
                Text(
                  item["des"]!,
                  style: const TextStyle(fontSize: 13),
                  maxLines: 2,
                  overflow: TextOverflow.ellipsis,
                ),
                const SizedBox(height: 5),
                Row(
                  children: [
                    Text(
                      item["prize"]!,
                      style: const TextStyle(fontWeight: FontWeight.bold),
                    ),
                    const SizedBox(width: 10),
                    Text(
                      item["oprize"]!,
                      style: const TextStyle(
                        decoration: TextDecoration.lineThrough,
                        color: Colors.grey,
                      ),
                    ),
                    const SizedBox(width: 10), // Added spacing
                    Text(
                      item["dis"]!,
                      style: TextStyle(
                        color: AppColor.primary,
                        fontWeight: FontWeight.w300,
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 5), // Added spacing
                Row(
                  children: [
                    StarRating(rating: 3.5, size: 20),
                    const SizedBox(width: 5), // Added spacing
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
          ),
        );
      },
    );
  }
}
