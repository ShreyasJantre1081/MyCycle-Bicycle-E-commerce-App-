import 'package:flutter/material.dart';

class BikeCard extends StatelessWidget {
  final String name;
  final String type;
  final String price;
  final String image;

  const BikeCard({
    super.key,
    required this.name,
    required this.type,
    required this.price,
    required this.image,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: const Color(0xFF353A70).withOpacity(0.8), // Dark blue background
        borderRadius: BorderRadius.circular(25),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Expanded(
            child: Center(
              child: Image.asset(image, fit: BoxFit.contain,),
            ),
          ),
          Text(type, style: const TextStyle(fontFamily: "Poppins",color: Colors.grey, fontSize: 13)),
          Text(
            name,
            style: const TextStyle(
              fontFamily: "Poppins",
              color: Colors.white,
              fontSize: 18,
              fontWeight: FontWeight.w500,
            ),
          ),
          Text(
            "\₹$price",
            style: const TextStyle(fontFamily: "Poppins",color: Colors.white70, fontSize: 14),
          ),
        ],
      ),
    );
  }
}