import 'package:flutter/material.dart';

class CartItem {
  final String name;
  final String image;
  final double price;
  int quantity;

  CartItem({
    required this.name,
    required this.image,
    required this.price,
    this.quantity = 1,
  });
}

class CartManager {
  // Singleton pattern
  static final CartManager _instance = CartManager._internal();
  factory CartManager() => _instance;
  CartManager._internal();

  final List<CartItem> _items = [];

  List<CartItem> get items => _items;

  void addToCart(Map<String, String> bike) {
    // Parse price string to double (remove commas and $)
    double priceValue = double.parse(bike['price']!.replaceAll(',', '').replaceAll('\$', ''));
    
    // Check if item already exists
    int index = _items.indexWhere((item) => item.name == bike['name']);
    
    if (index >= 0) {
      _items[index].quantity++;
    } else {
      _items.add(CartItem(
        name: bike['name']!,
        image: bike['image']!,
        price: priceValue,
      ));
    }
  }

  void incrementQuantity(int index) {
    _items[index].quantity++;
  }

  void decrementQuantity(int index) {
    if (_items[index].quantity > 1) {
      _items[index].quantity--;
    } else {
      _items.removeAt(index);
    }
  }

  double get subtotal => _items.fold(0, (sum, item) => sum + (item.price * item.quantity));
  
  double get total => subtotal * 0.7; // Applying 30% discount from your UI
}