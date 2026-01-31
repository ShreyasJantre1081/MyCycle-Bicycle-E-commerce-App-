import 'package:bicycle_app/Model/shopping_cart_list.dart';
import 'package:bicycle_app/Controller/cart_manager.dart';
import 'package:flutter/material.dart';
import 'package:razorpay_flutter/razorpay_flutter.dart';

class ShoppingCart extends StatefulWidget {
  const ShoppingCart({super.key});

  @override
  State<ShoppingCart> createState() => _ShoppingCartState();
}

Widget summary(String text, String price) {
  return Padding(
    padding: const EdgeInsets.symmetric(vertical: 4.0),
    child: Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(text,
            style: const TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.w500,
                fontFamily: "Poppins",
                color: Colors.white)),
        Text(price,
            style: const TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.w600,
                fontFamily: "Poppins",
                color: Colors.white)),
      ],
    ),
  );
}

class _ShoppingCartState extends State<ShoppingCart> {
  final cart = CartManager();
  late Razorpay _razorpay;
  final TextEditingController _couponController = TextEditingController();
  bool _isFreeShippingApplied = false;

  // Constants for calculation to ensure consistency
  final double _deliveryCharge = 999.00;
  final double _discountPercent = 0.30; // 30%

  @override
  void initState() {
    super.initState();
    _razorpay = Razorpay();
    _razorpay.on(Razorpay.EVENT_PAYMENT_SUCCESS, _handlePaymentSuccess);
    _razorpay.on(Razorpay.EVENT_PAYMENT_ERROR, _handlePaymentError);
    _razorpay.on(Razorpay.EVENT_EXTERNAL_WALLET, _handleExternalWallet);
  }

  @override
  void dispose() {
    _razorpay.clear();
    _couponController.dispose();
    super.dispose();
  }

  // --- LOGIC UPDATED HERE ---
  double _calculateFinalTotal() {
    double subtotal = cart.subtotal;
    double discount = subtotal * _discountPercent;
    double delivery = _isFreeShippingApplied ? 0 : _deliveryCharge;
    return (subtotal - discount) + delivery;
  }

  void _handlePaymentSuccess(PaymentSuccessResponse response) {
    _showSuccessDialog(context);
  }

  void _handlePaymentError(PaymentFailureResponse response) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
          content: Text("Payment Failed: ${response.message}"),
          backgroundColor: Colors.redAccent),
    );
  }

  void _handleExternalWallet(ExternalWalletResponse response) {}

  void openRazorpayCheckout() async {
    // Ensure finalAmount matches the UI exactly
    double finalAmount = _calculateFinalTotal();

    var options = {
      'key': 'rzp_test_S8IFmC9Om8rP2T',
      // Convert to Paise and use .round() to handle decimal accuracy
      'amount': (finalAmount * 100).round(),
      'name': 'Bicycle App Store',
      'description': 'Bicycle Purchase',
      'prefill': {'contact': '9876543210', 'email': 'user@example.com'},
      'method': {'upi': true, 'card': true, 'netbanking': true},
      'theme': {'color': '#37B6E9'}
    };
    try {
      _razorpay.open(options);
    } catch (e) {
      debugPrint(e.toString());
    }
  }

  void _showSuccessDialog(BuildContext context) {
    showDialog(
      context: context,
      barrierDismissible: false,
      builder: (context) => AlertDialog(
        backgroundColor: const Color(0xFF242C3B),
        title: const Icon(Icons.check_circle, color: Colors.green, size: 60),
        content: const Text("Payment Successful!",
            textAlign: TextAlign.center,
            style: TextStyle(color: Colors.white, fontFamily: "Poppins")),
        actions: [
          TextButton(
            onPressed: () {
              setState(() {
                cart.items.clear();
              });
              Navigator.of(context).popUntil((route) => route.isFirst);
            },
            child: const Text("Back to Home",
                style: TextStyle(color: Color(0xFF37B6E9))),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final Size size = MediaQuery.of(context).size;
    final double screenHeight = size.height;
    final double screenWidth = size.width;

    // Local variables for UI consistency
    double currentDeliveryFee = _isFreeShippingApplied ? 0 : _deliveryCharge;
    double finalDisplayTotal = _calculateFinalTotal();

    return Scaffold(
      body: Stack(
        children: [
          Positioned.fill(
              child: Image.asset("assets/images/HomeScreen_bg.png",
                  fit: BoxFit.cover)),
          Positioned.fill(child: Container(color: Colors.black.withOpacity(0.3))),
          Column(
            children: [
              Padding(
                padding: EdgeInsets.only(
                    left: 20.0, top: screenHeight * 0.07, right: 20),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    const Flexible(
                        child: FittedBox(
                            fit: BoxFit.scaleDown,
                            child: Text("My Shopping Cart",
                                style: TextStyle(
                                    fontFamily: "Poppins",
                                    fontSize: 27,
                                    fontWeight: FontWeight.w500,
                                    color: Colors.white)))),
                    GestureDetector(
                      onTap: () => Navigator.pop(context),
                      child: Container(
                        height: 55,
                        width: 55,
                        decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(10),
                            gradient: const LinearGradient(colors: [
                              Color(0xFF37B6E9),
                              Color(0xFF4B4CED)
                            ])),
                        child: Image.asset("assets/images/arrow-left.png"),
                      ),
                    ),
                  ],
                ),
              ),
              Expanded(
                child: cart.items.isEmpty
                    ? const Center(
                        child: Text("Your cart is empty",
                            style: TextStyle(
                                color: Colors.white,
                                fontSize: 18,
                                fontFamily: "Poppins")))
                    : ListView.builder(
                        padding: const EdgeInsets.only(top: 10),
                        itemCount: cart.items.length,
                        itemBuilder: (context, index) {
                          final item = cart.items[index];
                          return ShoppingCartList(
                            name: item.name,
                            price: "₹${item.price}",
                            image: item.image,
                            quantity: item.quantity,
                            onIncrement: () =>
                                setState(() => cart.incrementQuantity(index)),
                            onDecrement: () =>
                                setState(() => cart.decrementQuantity(index)),
                          );
                        },
                      ),
              ),
              Container(
                padding: EdgeInsets.only(
                    bottom: screenHeight * 0.04, left: 20, right: 20),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Text(
                        _isFreeShippingApplied
                            ? "Your Bag Qualifies for Free Shipping"
                            : "Apply coupon for Free Shipping",
                        style: const TextStyle(
                            fontSize: 17,
                            color: Colors.white,
                            fontFamily: "Poppins")),
                    const SizedBox(height: 15),
                    Container(
                      height: 50,
                      width: screenWidth > 600 ? 500 : double.infinity,
                      decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(10),
                          border: Border.all(color: Colors.white12, width: 2),
                          color: const Color.fromRGBO(36, 44, 59, 0.6)),
                      child: Row(
                        children: [
                          Expanded(
                              child: Padding(
                                  padding: const EdgeInsets.only(left: 10.0),
                                  child: TextField(
                                      controller: _couponController,
                                      style:
                                          const TextStyle(color: Colors.white),
                                      decoration: const InputDecoration.collapsed(
                                          hintText: "Enter Code",
                                          hintStyle: TextStyle(
                                              color: Colors.white30))))),
                          GestureDetector(
                            onTap: () {
                              setState(() {
                                if (_couponController.text == "6Aff7bfd") {
                                  _isFreeShippingApplied = true;
                                  ScaffoldMessenger.of(context).showSnackBar(
                                      const SnackBar(
                                          content: Text(
                                              "Free Shipping Applied!")));
                                } else {
                                  _isFreeShippingApplied = false;
                                  ScaffoldMessenger.of(context).showSnackBar(
                                      const SnackBar(
                                          content:
                                              Text("Invalid Coupon Code")));
                                }
                              });
                            },
                            child: Container(
                                alignment: Alignment.center,
                                height: 48,
                                width: 100,
                                decoration: BoxDecoration(
                                    gradient: const LinearGradient(colors: [
                                      Color(0xFF42A5F5),
                                      Color(0xFF5C5CFF)
                                    ]),
                                    borderRadius: BorderRadius.circular(10)),
                                child: const Text("Apply",
                                    style: TextStyle(
                                        color: Colors.white,
                                        fontWeight: FontWeight.bold))),
                          ),
                        ],
                      ),
                    ),
                    const SizedBox(height: 20),
                    SizedBox(
                      width: screenWidth > 600 ? 500 : double.infinity,
                      child: Column(children: [
                        summary("Sub Total",
                            "₹${cart.subtotal.toStringAsFixed(2)}"),
                        summary("Delivery Fee",
                            "₹${currentDeliveryFee.toStringAsFixed(2)}"),
                        summary("Discount", "30%"),
                        summary("Total",
                            "₹${finalDisplayTotal.toStringAsFixed(2)}"),
                      ]),
                    ),
                    const SizedBox(height: 20),
                    GestureDetector(
                      onTap: () {
                        if (cart.items.isEmpty) {
                          ScaffoldMessenger.of(context).showSnackBar(
                              const SnackBar(
                                  content: Text("Your cart is empty!")));
                        } else {
                          openRazorpayCheckout();
                        }
                      },
                      child: Container(
                        alignment: Alignment.center,
                        height: 55,
                        width: screenWidth > 600 ? 500 : double.infinity,
                        decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(10),
                            gradient: const LinearGradient(colors: [
                              Color(0xFF42A5F5),
                              Color(0xFF5C5CFF)
                            ]),
                            boxShadow: [
                              BoxShadow(
                                  color: Colors.blue.withOpacity(0.4),
                                  blurRadius: 12,
                                  offset: const Offset(0, 4))
                            ]),
                        child: const Text("Check Out",
                            style: TextStyle(
                                fontSize: 22,
                                fontWeight: FontWeight.w600,
                                color: Colors.white,
                                fontFamily: "Poppins")),
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}