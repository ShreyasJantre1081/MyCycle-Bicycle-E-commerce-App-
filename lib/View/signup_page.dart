import 'dart:ui';
import 'package:bicycle_app/View/category_screen.dart';
import 'package:firebase_auth/firebase_auth.dart'; // Add this import
import 'package:flutter/material.dart';

class SignUpScreen extends StatefulWidget {
  const SignUpScreen({super.key});

  @override
  State<SignUpScreen> createState() => _SignUpScreenState();
}

class _SignUpScreenState extends State<SignUpScreen> {
  final TextEditingController _usernameController = TextEditingController();
  final TextEditingController _emailController = TextEditingController();
  final TextEditingController _passwordController = TextEditingController();
  bool _isLoading = false;

  // Firebase Signup Logic
  Future<void> _signUp() async {
    if (_emailController.text.isEmpty || _passwordController.text.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text("Please fill all fields")));
      return;
    }

    setState(() => _isLoading = true);
    try {
      UserCredential userCredential = await FirebaseAuth.instance.createUserWithEmailAndPassword(
        email: _emailController.text.trim(),
        password: _passwordController.text.trim(),
      );
      
      // Update display name with username
      await userCredential.user?.updateDisplayName(_usernameController.text.trim());

      if (mounted) {
        Navigator.pushReplacement(context, MaterialPageRoute(builder: (context) => const Categoryscreen()));
      }
    } on FirebaseAuthException catch (e) {
      ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(e.message ?? "Registration Failed")));
    } finally {
      if (mounted) setState(() => _isLoading = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    final Size size = MediaQuery.of(context).size;
    final double screenHeight = size.height;
    final double screenWidth = size.width;

    return Scaffold(
      body: Stack(
        children: [
          Positioned.fill(child: Image.asset("assets/images/HomeScreen_bg.png", fit: BoxFit.cover)),
          Center(
            child: SingleChildScrollView(
              padding: EdgeInsets.symmetric(horizontal: screenWidth * 0.08),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Image.asset("assets/images/logo.png", height: screenHeight * 0.1),
                  SizedBox(height: screenHeight * 0.02),
                  const Text("Create Account", style: TextStyle(fontFamily: "Poppins", fontSize: 28, fontWeight: FontWeight.bold, color: Colors.white)),
                  SizedBox(height: screenHeight * 0.04),
                  ClipRRect(
                    borderRadius: BorderRadius.circular(25),
                    child: BackdropFilter(
                      filter: ImageFilter.blur(sigmaX: 5, sigmaY: 5),
                      child: Container(
                        width: screenWidth > 600 ? 500 : screenWidth * 0.9,
                        padding: EdgeInsets.all(screenWidth * 0.06),
                        decoration: BoxDecoration(
                          color: const Color.fromARGB(255, 32, 31, 31).withOpacity(0.05),
                          borderRadius: BorderRadius.circular(25),
                          border: Border.all(color: Colors.white30),
                        ),
                        child: Column(
                          children: [
                            _buildTextField(controller: _usernameController, hint: "Username", icon: Icons.person_outline),
                            SizedBox(height: screenHeight * 0.02),
                            _buildTextField(controller: _emailController, hint: "Email", icon: Icons.email_outlined),
                            SizedBox(height: screenHeight * 0.02),
                            _buildTextField(controller: _passwordController, hint: "Password", icon: Icons.lock_outline, isObscure: true),
                          ],
                        ),
                      ),
                    ),
                  ),
                  SizedBox(height: screenHeight * 0.04),
                  GestureDetector(
                    onTap: _isLoading ? null : _signUp, // Linked to logic
                    child: Container(
                      height: 55,
                      width: screenWidth > 600 ? 500 : screenWidth * 0.9,
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(15),
                        border: Border.all(color: Colors.white30),
                        gradient: const LinearGradient(colors: [Color(0xFF37B6E9), Color(0xFF485CEC), Color(0xFF4B4CED)]),
                      ),
                      child: Center(
                        child: _isLoading 
                          ? const CircularProgressIndicator(color: Colors.white) 
                          : const Text("SIGN UP", style: TextStyle(fontFamily: "Poppins", color: Colors.white, fontSize: 18, fontWeight: FontWeight.bold, letterSpacing: 1.2)),
                      ),
                    ),
                  ),
                  SizedBox(height: screenHeight * 0.03),
                  FittedBox(
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        const Text("Already have an account? ", style: TextStyle(color: Colors.white70, fontSize: 15, fontFamily: "Poppins")),
                        GestureDetector(
                          onTap: () => Navigator.pop(context),
                          child: const Text("Login", style: TextStyle(color: Color(0xFF37B6E9), fontWeight: FontWeight.bold, fontSize: 15, fontFamily: "Poppins")),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildTextField({required TextEditingController controller, required String hint, required IconData icon, bool isObscure = false}) {
    return TextField(
      controller: controller,
      obscureText: isObscure,
      style: const TextStyle(color: Colors.white, fontFamily: "Poppins"),
      decoration: InputDecoration(
        prefixIcon: Icon(icon, color: Colors.white70, size: 20),
        hintText: hint,
        hintStyle: const TextStyle(color: Colors.white38, fontSize: 14),
        filled: true,
        fillColor: const Color.fromARGB(255, 92, 84, 84).withOpacity(0.05),
        enabledBorder: OutlineInputBorder(borderRadius: BorderRadius.circular(15), borderSide: const BorderSide(color: Colors.white30)),
        focusedBorder: OutlineInputBorder(borderRadius: BorderRadius.circular(15), borderSide: const BorderSide(color: Color(0xFF37B6E9))),
      ),
    );
  }
}