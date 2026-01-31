import 'package:flutter/material.dart';
import 'dart:ui' as ui;

class BottomDesc {
  // UI Component: The Frosted Glass Description Card
  static Widget buildDescriptionCard(BuildContext context, String description) {
    // 1. Get screen dimensions
    final double screenHeight = MediaQuery.of(context).size.height;
    final double screenWidth = MediaQuery.of(context).size.width;

    return SizedBox(
      // Adaptive height: approx 30% of screen height instead of fixed 250
      height: screenHeight * 0.30, 
      width: double.infinity,
      child: ClipRRect(
        borderRadius: const BorderRadius.only(
          topLeft: Radius.circular(24),
          topRight: Radius.circular(24),
        ),
        child: BackdropFilter(
          filter: ui.ImageFilter.blur(sigmaX: 5, sigmaY: 5),
          child: Container(
            padding: EdgeInsets.all(screenWidth * 0.05), // Adaptive padding
            decoration: BoxDecoration(
              color: const Color(0xFF252945).withOpacity(0.7),
              borderRadius: const BorderRadius.only(
                topLeft: Radius.circular(24),
                topRight: Radius.circular(24),
              ),
              border: Border.all(color: Colors.white.withOpacity(0.1)),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    // Wrapped in Flexible to prevent overlap on very narrow screens
                    Flexible(child: _buildPillButton(context, "Description", isActive: true)),
                    const SizedBox(width: 10),
                    Flexible(child: _buildPillButton(context, "Specification", isActive: false)),
                  ],
                ),
                SizedBox(height: screenHeight * 0.02),
                Expanded( // Added Expanded to allow text to scroll if it's too long for the card
                  child: SingleChildScrollView(
                    physics: const BouncingScrollPhysics(),
                    child: Text(
                      description,
                      style: const TextStyle(
                        fontFamily: 'Poppins',
                        color: Colors.white70,
                        fontSize: 14,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  // UI Component: The Dark Bottom Bar
  static Widget buildBottomActionBar(BuildContext context, String price, VoidCallback onBuyNow) {
    final double screenWidth = MediaQuery.of(context).size.width;

    return Container(
      padding: EdgeInsets.symmetric(
        horizontal: screenWidth * 0.08, 
        vertical: 20
      ),
      decoration: BoxDecoration(
        color: const Color(0xFF1B202D),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.5),
            blurRadius: 40,
            offset: const Offset(0, -10),
          ),
        ],
      ),
      child: SafeArea( // Ensures content respects notches/home bars
        top: false,
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            // FittedBox ensures price doesn't push the button off screen
            Flexible(
              child: FittedBox(
                fit: BoxFit.scaleDown,
                child: Text(
                  price,
                  style: const TextStyle(
                    fontFamily: "Poppins",
                    color: Colors.white,
                    fontSize: 28,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
            ),
            const SizedBox(width: 20),
            GestureDetector(
              onTap: onBuyNow,
              child: _buildBuyButton(context)
            ),
          ],
        ),
      ),
    );
  }

  static Widget _buildPillButton(BuildContext context, String text, {required bool isActive}) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
      alignment: Alignment.center,
      decoration: BoxDecoration(
          color: isActive ? const Color(0xFF4C66EE) : Colors.black45,
          borderRadius: BorderRadius.circular(30),
          border: Border.all(color: Colors.white38)),
      child: FittedBox( // Scales text down if button becomes too narrow
        fit: BoxFit.scaleDown,
        child: Text(
          text,
          style: const TextStyle(
            fontSize: 15,
            fontFamily: "Poppins",
            color: Colors.white,
            fontWeight: FontWeight.bold,
          ),
        ),
      ),
    );
  }

  static Widget _buildBuyButton(BuildContext context) {
    final double screenWidth = MediaQuery.of(context).size.width;

    return Container(
      // Button width scales based on screen width
      padding: EdgeInsets.symmetric(
        horizontal: screenWidth * 0.1, 
        vertical: 16
      ),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(16),
        gradient: const LinearGradient(
          colors: [Color(0xFF42A5F5), Color(0xFF5C5CFF)],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
        boxShadow: [
          BoxShadow(
            color: Colors.blue.withOpacity(0.4),
            blurRadius: 12,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: const Text(
        "Buy Now",
        style: TextStyle(
          fontFamily: "Poppins",
          color: Colors.white,
          fontSize: 18,
          fontWeight: FontWeight.bold,
        ),
      ),
    );
  }
}