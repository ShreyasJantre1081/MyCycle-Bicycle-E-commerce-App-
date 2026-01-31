import "package:bicycle_app/View/login_page.dart";
import "package:flutter/material.dart";

class Homescreen extends StatefulWidget {
  const Homescreen({super.key});

  @override
  State<Homescreen> createState() => _HomescreenState();
}

class _HomescreenState extends State<Homescreen> {
  @override
  Widget build(BuildContext context) {
    // 1. Capture screen dimensions
    final double screenHeight = MediaQuery.of(context).size.height;
    final double screenWidth = MediaQuery.of(context).size.width;

    return Scaffold(
      body: Stack(
        children: [
          // Background - Stays adaptive via Positioned.fill
          Positioned.fill(
            child: Image.asset(
              "assets/images/HomeScreen_bg.png",
              fit: BoxFit.cover,
            ),
          ),

          // Adaptive Logo Positioning
          Positioned(
            left: screenWidth * 0.43,
            top: screenHeight * 0.08,
            child: SizedBox(
              height: screenHeight * 0.08,
              width: screenHeight * 0.08,
              child: Image.asset("assets/images/logo.png"),
            ),
          ),

          // Adaptive Bicycle Image Positioning with Slide Animation
          Positioned(
            left: screenWidth * 0.08, 
            top: screenHeight * 0.3,  
            child: TweenAnimationBuilder<double>(
              // Starts off-screen to the right (screenWidth) and ends at 0 (original position)
              tween: Tween<double>(begin: screenWidth, end: 35),
              duration: const Duration(milliseconds: 1700),
              curve: Curves.easeOutQuart, // Provides a smooth, premium feel
              builder: (context, value, child) {
                return Transform.translate(
                  offset: Offset(value, 0),
                  child: child,
                );
              },
              child: SizedBox(
                width: screenWidth * 0.85,
                child: Image.asset(
                  "assets/images/Home_Cycle.png",
                  fit: BoxFit.contain,
                ),
              ),
            ),
          ),

          // Adaptive "Get Started" Button
          Positioned(
            right: 0,
            bottom: screenHeight * 0.05,
            child: GestureDetector(
              onTap: () {
                Navigator.pushReplacement(
                  context,
                  MaterialPageRoute(builder: (context) => const LoginScreen()),
                );
              },
              child: Container(
                decoration: const BoxDecoration(
                  boxShadow: [
                    BoxShadow(
                      spreadRadius: 0,
                      blurRadius: 4,
                      offset: Offset(-3, 4),
                    ),
                  ],
                  color: Color.fromRGBO(36, 44, 59, 1),
                  borderRadius: BorderRadius.only(
                    topLeft: Radius.circular(50),
                    bottomLeft: Radius.circular(50),
                  ),
                ),
                height: 70,
                width: screenWidth * 0.65,
                child: Padding(
                  padding: const EdgeInsets.only(left: 5.0),
                  child: Row(
                    children: [
                      Padding(
                        padding: const EdgeInsets.only(top: 3.8),
                        child: Stack(
                          children: [
                            Container(
                              height: 60,
                              width: 60,
                              decoration: const BoxDecoration(
                                color: Color.fromRGBO(239, 186, 51, 1),
                                shape: BoxShape.circle,
                                boxShadow: [
                                  BoxShadow(
                                    blurRadius: 4,
                                    color: Color.fromRGBO(239, 186, 51, 1),
                                  ),
                                ],
                              ),
                              child: Container(
                                height: 20,
                                width: 20,
                                decoration: const BoxDecoration(
                                  color: Color.fromRGBO(75, 76, 237, 1),
                                  shape: BoxShape.circle,
                                  boxShadow: [
                                    BoxShadow(
                                      blurRadius: 4,
                                      color: Color.fromRGBO(75, 76, 237, 1),
                                    ),
                                  ],
                                ),
                              ),
                            ),
                            const Positioned.fill(
                              child: Center(
                                child: Icon(
                                  Icons.arrow_forward_ios,
                                  color: Colors.white,
                                  size: 20,
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),
                      const SizedBox(width: 15),
                      const Flexible(
                        child: Text(
                          "Get Started",
                          overflow: TextOverflow.ellipsis,
                          style: TextStyle(
                            fontFamily: 'Poppins',
                            color: Colors.white,
                            fontSize: 24,
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}