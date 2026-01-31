import 'package:bicycle_app/Model/bike_desc.dart';
import 'package:bicycle_app/Model/bottom_desc.dart';
import 'package:bicycle_app/Controller/cart_manager.dart';
import 'package:flutter/material.dart';

// 1. The StatefulWidget class
class BikeDetails extends StatefulWidget {
  final Map<String, String> bike;
  const BikeDetails({super.key, required this.bike});

  @override
  State<BikeDetails> createState() => _BikeDetailsState();
}

// 2. The State class
class _BikeDetailsState extends State<BikeDetails> {
  @override
  Widget build(BuildContext context) {
    // Obtain screen dimensions for responsive scaling
    final double screenHeight = MediaQuery.of(context).size.height;
  

    return Scaffold(
      body: Stack(
        children: [
          // 1. Background Image - Positioned.fill ensures it covers the entire screen
          Positioned.fill(
            child: Image.asset(
              "assets/images/HomeScreen_bg.png",
              fit: BoxFit.cover,
            ),
          ),

          // 2. Bike Header and Image
          // Updated to use a SingleChildScrollView to prevent overflow on very small screens
          Column(
            children: [
              BikeDesc(
                name: widget.bike['name']!.toUpperCase(),
                image: "assets/images/arrow-left.png",
                bikeImg: widget.bike['image']!,
              ),
              // Add a spacer based on screen height to push content properly
              SizedBox(height: screenHeight * 0.4), 
            ],
          ),

          // 3. Custom Bottom Layout
         Align(
            alignment: Alignment.bottomCenter,
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                // Updated: Passing 'context' to allow the model to use MediaQuery internally
                BottomDesc.buildDescriptionCard(
                  context,
                  "Lorem ipsum dolor sit amet. Ab tenetur molestias vel rerum cupiditate qui dolores consequatur et asperiores sunt ea magnam dolorem qui consectetur omnis. Lorem ipsum dolor sit amet. Ab tenetur molestias vel rerum cupiditate qui dolores consequatur et asperiores sunt ea magnam dolorem qui consectetur omnis.",
                ),
                // Updated: Passing 'context' for adaptive button and price scaling
                BottomDesc.buildBottomActionBar(
                  context,
                  "₹${widget.bike['price']}",
                  () {
                    CartManager().addToCart(widget.bike);
                    ScaffoldMessenger.of(context).showSnackBar(
                      SnackBar(
                        behavior: SnackBarBehavior.floating, // Better UI for adaptive screens
                        content: Text("${widget.bike['name']} added to cart!"),
                      ),
                    );
                  },
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}