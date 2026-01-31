import 'package:flutter/material.dart';

class ShoppingCartList extends StatelessWidget {
  final String name;
  final String price;
  final String image;
  final int quantity;
  final VoidCallback onIncrement;
  final VoidCallback onDecrement;

  const ShoppingCartList({
    super.key,
    required this.name,
    required this.price,
    required this.image,
    required this.quantity,
    required this.onIncrement,
    required this.onDecrement,
  });

  @override
  Widget build(BuildContext context) {
    // Get screen width to calculate relative sizes
    final double screenWidth = MediaQuery.of(context).size.width;

    return Container(
      margin: const EdgeInsets.only(top: 20),
      // Removed fixed height and width to allow internal content to define size or expand
      width: double.infinity, 
      decoration: const BoxDecoration(
        border: Border(bottom: BorderSide(color: Colors.white38)),
      ),
      child: Padding(
        padding: EdgeInsets.symmetric(
          horizontal: screenWidth * 0.06, // Relative padding (6% of screen width)
          vertical: 15,
        ),
        child: Row(
          children: [
            // 1. Adaptive Image Container
            Container(
              height: 100, // Slightly reduced to fit more screens
              width: screenWidth * 0.3, // Takes 30% of screen width
              decoration: BoxDecoration(
                boxShadow: const [
                  BoxShadow(
                    offset: Offset(0, 0),
                    blurStyle: BlurStyle.outer,
                    blurRadius: 10,
                  ),
                ],
                borderRadius: const BorderRadius.all(Radius.circular(15)),
                border: Border.all(
                  width: 2,
                  color: const Color.fromRGBO(53, 63, 84, 1),
                ),
              ),
              child: Padding(
                padding: const EdgeInsets.all(5.0),
                child: Image.asset(image, fit: BoxFit.contain),
              ),
            ),
            const SizedBox(width: 15),

            // 2. Details Column (Wrapped in Expanded to take remaining space)
            Expanded(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // FittedBox prevents long names from cutting off
                  FittedBox(
                    fit: BoxFit.scaleDown,
                    child: Text(
                      name,
                      style: const TextStyle(
                        fontSize: 20,
                        fontFamily: "Poppins",
                        color: Colors.white,
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                  ),
                  const SizedBox(height: 15),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      // Price - Flexible to prevent overlap with quantity buttons
                      Flexible(
                        child: FittedBox(
                          fit: BoxFit.scaleDown,
                          child: Text(
                            price,
                            style: const TextStyle(
                              fontSize: 18,
                              fontFamily: "Poppins",
                              color: Color.fromRGBO(55, 182, 233, 1),
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ),
                      ),
                      const SizedBox(width: 10),

                      // 3. Adaptive Quantity Controller
                      Container(
                        padding: const EdgeInsets.symmetric(horizontal: 4),
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(8),
                          color: const Color.fromRGBO(27, 26, 26, 0.8),
                          border: Border.all(color: Colors.black, width: 1.5),
                        ),
                        child: Row(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            _buildActionButton(Icons.add, onIncrement, true),
                            Padding(
                              padding: const EdgeInsets.symmetric(horizontal: 8.0),
                              child: Text(
                                "$quantity",
                                style: const TextStyle(
                                  fontSize: 15,
                                  color: Colors.white,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                            ),
                            _buildActionButton(Icons.remove, onDecrement, false),
                          ],
                        ),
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
  }

  // Helper method for the +/- buttons to keep code clean and adaptive
  Widget _buildActionButton(IconData icon, VoidCallback onTap, bool isIncrement) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        height: 24,
        width: 24,
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(5),
          gradient: LinearGradient(
            colors: isIncrement
                ? [
                    const Color.fromRGBO(55, 182, 233, 1),
                    const Color.fromRGBO(72, 92, 236, 1),
                    const Color.fromRGBO(75, 76, 237, 1),
                  ]
                : [
                    const Color.fromRGBO(132, 129, 129, 0.8),
                    const Color.fromRGBO(55, 54, 54, 0.2),
                  ],
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
          ),
        ),
        child: Icon(
          icon,
          color: isIncrement ? Colors.white : Colors.black87,
          size: 16,
        ),
      ),
    );
  }
}