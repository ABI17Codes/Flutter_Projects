import 'package:eventub/config/colors/colors.dart';
import 'package:flutter/material.dart';

Widget eventsCard() {
  return Container(
    padding: EdgeInsets.all(15),
    decoration: BoxDecoration(
      // color: Colors.amber,
      borderRadius: BorderRadius.circular(15),
      border: Border.all(color: Colors.black12),
    ),
    width: 300,
    child: ClipPath(
      child: Column(
        spacing: 10,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Stack(
            children: [
              Image(
                image: AssetImage("assets/images/event2.png"),
                width: 300,
                // height: 20,
                fit: BoxFit.fill,
              ),
              Positioned(
                top: 10,
                left: 10,
                child: Container(
                  padding: EdgeInsets.symmetric(horizontal: 8, vertical: 5),
                  decoration: BoxDecoration(
                    color: Color(0xFFFFFFFF).withValues(alpha: 0.7),
                    borderRadius: BorderRadius.circular(10),
                  ),
                  child: Text(
                    "10",
                    style: TextStyle(
                      color: AppColor.textprimary,
                      fontSize: 20,
                      fontWeight: FontWeight.bold,
                    ),
                    textAlign: TextAlign.center,
                  ),
                ),
              ),
              Positioned(
                top: 10,
                right: 10,
                child: Container(
                  padding: EdgeInsets.all(8),
                  decoration: BoxDecoration(
                    color: Color(0xFFFFFFFF).withValues(alpha: 0.7),
                    borderRadius: BorderRadius.circular(10),
                  ),
                  child: Icon(
                    Icons.bookmark_outline_outlined,
                    color: AppColor.textprimary,
                  ),
                ),
              ),
            ],
          ),
          Text(
            "International Band Music Concert",
            style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
            overflow: TextOverflow.ellipsis,
            maxLines: 1,
            softWrap: true,
          ),
          Row(
            children: [
              Icon(Icons.location_pin, color: Colors.grey),
              Text(
                "36 Guild Street London, UK",
                style: TextStyle(fontSize: 15),
              ),
            ],
          ),
        ],
      ),
    ),
  );
}
