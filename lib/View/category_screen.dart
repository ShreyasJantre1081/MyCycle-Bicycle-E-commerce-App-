import "dart:ui";
import "package:bicycle_app/Model/bike_card.dart";
import "package:bicycle_app/View/bike_details.dart";
import "package:bicycle_app/View/login_page.dart";
import "package:bicycle_app/View/shopping_cart.dart";
import '../Model/custom_container.dart';
import "package:flutter/material.dart";

class Categoryscreen extends StatefulWidget {
  const Categoryscreen({super.key});

  @override
  State<Categoryscreen> createState() => _CategoryscreenState();
}

class _CategoryscreenState extends State<Categoryscreen> {
  int selectedIndex = 0;
  final TextEditingController _searchController = TextEditingController();
  String _searchQuery = "";
  final GlobalKey<ScaffoldState> _scaffoldKey = GlobalKey<ScaffoldState>();

  final Map<int, List<Map<String, String>>> categoryData = {
    0: [
      {
        "name": "Kiross",
        "type": "Road Bike",
        "price": "59999",
        "image": "assets/images/bike1.png",
      },

      {
        "name": "GT Bike",
        "type": "Road Bike",
        "price": "89999",
        "image": "assets/images/bike2.png",
      },

      {
        "name": "Scott",
        "type": "Road Bike",
        "price": "74999",
        "image": "assets/images/bike3.png",
      },

      {
        "name": "Ross",
        "type": "Road Bike",
        "price": "49999",
        "image": "assets/images/bike4.png",
      },
    ],

    1: [
      {
        "name": "MTB Helmet",
        "type": "Accessory",
        "price": "11999",
        "image": "assets/images/helmet_1.png",
      },

      {
        "name": "MTB Helmet",
        "type": "Accessory",
        "price": "11999",
        "image": "assets/images/helmet_2.png",
      },

      {
        "name": "ABC Helmet",
        "type": "Accessory",
        "price": "11999",
        "image": "assets/images/helmet_3.png",
      },

      {
        "name": "MTB Helmet",
        "type": "Accessory",
        "price": "11999",
        "image": "assets/images/helmet_4.png",
      },
    ],

    2: [
      {
        "name": "Pro Gloves",
        "type": "Accessory",
        "price": "4999",
        "image": "assets/images/gloves_1.png",
      },

      {
        "name": "Pro Gloves",
        "type": "Accessory",
        "price": "4999",
        "image": "assets/images/gloves_2.png",
      },

      {
        "name": "Pro Gloves",
        "type": "Accessory",
        "price": "4999",
        "image": "assets/images/gloves_3.png",
      },

      {
        "name": "Pro Gloves",
        "type": "Accessory",
        "price": "4999",
        "image": "assets/images/gloves_4.png",
      },
    ],

    3: [
      {
        "name": "Hydrate Bottle",
        "type": "Accessory",
        "price": "2999",
        "image": "assets/images/water_bottle.png",
      },
    ],
  };

  Widget _buildCategoryItem(int index, String imagePath, double screenWidth) {
    bool isSelected = selectedIndex == index;
    return GestureDetector(
      onTap: () => setState(() => selectedIndex = index),
      child: CustomContainer(
        imageAsset: imagePath,
        colors: isSelected
            ? [
                const Color.fromRGBO(55, 182, 233, 1),
                const Color.fromRGBO(75, 76, 237, 1),
              ]
            : [
                const Color.fromRGBO(255, 255, 255, 1),
                const Color.fromRGBO(161, 161, 161, 1),
              ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final double screenWidth = MediaQuery.of(context).size.width;
    final double screenHeight = MediaQuery.of(context).size.height;

    final categoryList = categoryData[selectedIndex] ?? [];
    final currentData = categoryList.where((item) {
      return item['name']!.toLowerCase().contains(_searchQuery.toLowerCase());
    }).toList();

    return Scaffold(
      key: _scaffoldKey,
      resizeToAvoidBottomInset: false,
      drawer: Drawer(
    backgroundColor: const Color.fromRGBO(34, 40, 52, 1),
    child: Column(
      children: [
        // Drawer Header with your app's theme
        DrawerHeader(
          decoration: const BoxDecoration(
            gradient: LinearGradient(
              colors: [
                Color.fromRGBO(55, 182, 233, 1),
                Color.fromRGBO(75, 76, 237, 1),
              ],
            ),
          ),
          child: Center(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Image.asset("assets/images/logo.png", height: 60),
                const SizedBox(height: 10),
                const Text(
                  "MENU",
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 20,
                    fontWeight: FontWeight.bold,
                    fontFamily: "Poppins",
                  ),
                ),
              ],
            ),
          ),
        ),
        
        // Navigation Options
        ListTile(
          leading: const Icon(Icons.shopping_cart, color: Colors.white),
          title: const Text(
            "My Cart",
            style: TextStyle(color: Colors.white, fontFamily: "Poppins"),
          ),
          onTap: () {
            Navigator.pop(context); // Close drawer
            Navigator.push(
              context,
              MaterialPageRoute(builder: (context) => const ShoppingCart()),
            );
          },
        ),
        
        const Divider(color: Colors.white24),
        
        ListTile(
          leading: const Icon(Icons.logout, color: Colors.redAccent),
          title: const Text(
            "Logout",
            style: TextStyle(color: Colors.white, fontFamily: "Poppins"),
          ),
          onTap: () {
            // Clears stack and returns to HomeScreen
            Navigator.pushAndRemoveUntil(
              context,
              MaterialPageRoute(builder: (context) => const LoginScreen()),
              (route) => false,
            );
          },
        ),
        
        const Spacer(),
        
        // Version info at bottom
        const Padding(
          padding: EdgeInsets.all(20.0),
          child: Text(
            "v 1.0.0",
            style: TextStyle(color: Colors.white38, fontSize: 12),
          ),
        ),
      ],
    ),
  ),
      body: Stack(
        children: [
          Positioned.fill(
            child: Image.asset(
              "assets/images/HomeScreen_bg.png",
              fit: BoxFit.cover,
            ),
          ),
          Column(
            children: [
              // 1. FIXED HEADER & SEARCH (Fixed at top)
              Padding(
                padding: EdgeInsets.only(
                  left: 20.0,
                  top: screenHeight * 0.05,
                  right: 20,
                ),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Expanded(
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Padding(
                            padding: const EdgeInsets.only(left: 5.0),
                            child: Container(
                              height: 55,
                              width: screenWidth * 0.55,
                              decoration: BoxDecoration(
                                borderRadius: BorderRadius.circular(10),
                                gradient: const LinearGradient(
                                  colors: [
                                    Color.fromRGBO(55, 182, 233, 1),
                                    Color.fromRGBO(75, 76, 237, 1),
                                  ],
                                ),
                              ),
                              child: Row(
                                children: [
                                  Expanded(
                                    child: TextField(
                                      controller: _searchController,
                                      onChanged: (value) =>
                                          setState(() => _searchQuery = value),
                                      style: const TextStyle(
                                        color: Colors.white,
                                        fontSize: 14,
                                      ),
                                      decoration: InputDecoration(
                                        hintText: "Search...",
                                        hintStyle: TextStyle(
                                          color: Colors.white.withOpacity(0.7),
                                        ),
                                        border: InputBorder.none,
                                        contentPadding: const EdgeInsets.only(
                                          left: 10,
                                        ),
                                      ),
                                    ),
                                  ),
                                  Padding(
                                    padding: const EdgeInsets.only(right: 8.0),
                                    child: SizedBox(
                                      height: 20,
                                      width: 20,
                                      child: Image.asset(
                                        "assets/images/search-normal.png",
                                      ),
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          ),
                          const SizedBox(width: 5),
                          GestureDetector(
                            onTap: () => _scaffoldKey.currentState?.openDrawer(),
                            child: const Icon(
                              Icons.menu,
                              color: Colors.white,
                              size: 35,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),

              const SizedBox(height: 20),

              // 2. FIXED PROMO BANNER
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 20.0),
                child: ClipRRect(
                  borderRadius: BorderRadius.circular(25),
                  child: Container(
                    height:
                        screenHeight *
                        0.25, // Adjusted slightly to give more room for grid
                    width: screenWidth * 0.9,
                    decoration: BoxDecoration(
                      border: Border.all(color: Colors.white.withOpacity(0.1)),
                      borderRadius: BorderRadius.circular(25),
                    ),
                    child: Stack(
                      children: [
                        BackdropFilter(
                          filter: ImageFilter.blur(sigmaX: 10, sigmaY: 10),
                          child: Container(
                            color: Colors.white.withOpacity(0.05),
                          ),
                        ),
                        Row(
                          children: [
                            Expanded(
                              child: Image.asset(
                                "assets/images/red_cycle.png",
                                fit: BoxFit.contain,
                              ),
                            ),
                            const Column(
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: [
                                Text(
                                  "EXTREME",
                                  style: TextStyle(
                                    color: Colors.white,
                                    fontFamily: "AllertaStencil",
                                    fontSize: 24,
                                  ),
                                ),
                                SizedBox(height: 10),
                                Text(
                                  "30% OFF",
                                  style: TextStyle(
                                    fontFamily: "Poppins",
                                    color: Colors.white,
                                    fontWeight: FontWeight.bold,
                                    fontSize: 26,
                                  ),
                                ),
                              ],
                            ),
                            const SizedBox(width: 20),
                          ],
                        ),
                      ],
                    ),
                  ),
                ),
              ),

              const SizedBox(height: 25),

              // 3. FIXED CATEGORY ROW
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 20.0),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    _buildCategoryItem(
                      0,
                      "assets/images/cycle_logo.png",
                      screenWidth,
                    ),
                    _buildCategoryItem(
                      1,
                      "assets/images/helmet.png",
                      screenWidth,
                    ),
                    _buildCategoryItem(
                      2,
                      "assets/images/gloves.png",
                      screenWidth,
                    ),
                    _buildCategoryItem(
                      3,
                      "assets/images/water_bottle.png",
                      screenWidth,
                    ),
                  ],
                ),
              ),

              const SizedBox(height: 20),

              // 4. SCROLLABLE GRIDVIEW
              // Expanded makes this widget take all remaining space and enables internal scroll
              Expanded(
                child: GridView.builder(
                  padding: const EdgeInsets.fromLTRB(20, 0, 20, 20),
                  physics:
                      const BouncingScrollPhysics(), // Adds a smooth iOS-style bounce
                  gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                    crossAxisCount: screenWidth > 600 ? 3 : 2,
                    mainAxisSpacing: 20,
                    crossAxisSpacing: 20,
                    childAspectRatio: 0.75,
                  ),
                  itemCount: currentData.length,
                  itemBuilder: (context, index) {
                    return GestureDetector(
                      onTap: () => Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (context) =>
                              BikeDetails(bike: currentData[index]),
                        ),
                      ),
                      child: BikeCard(
                        name: currentData[index]['name']!,
                        type: currentData[index]['type']!,
                        price: currentData[index]['price']!,
                        image: currentData[index]['image']!,
                      ),
                    );
                  },
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
