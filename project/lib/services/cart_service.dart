import 'package:flutter/material.dart';
import 'dart:math';
import '../models/food_item.dart';

class CartService extends ChangeNotifier {
  static final CartService _instance = CartService._internal();
  factory CartService() => _instance;
  CartService._internal();

  final List<CartItem> _items = [];
  String _paymentMethod = "Cash on Delivery";

  // Delivery details
  String _deliveryLocation = "";
  String _deliveryPartnerName = "";
  String _deliveryPartnerPhone = "";

  // Pool of delivery partners
  static const List<Map<String, String>> _deliveryPartners = [
    {"name": "Rahul Sharma", "phone": "+91 98765 43210"},
    {"name": "Amit Verma", "phone": "+91 87654 32109"},
    {"name": "Priya Singh", "phone": "+91 76543 21098"},
    {"name": "Vikram Patel", "phone": "+91 65432 10987"},
    {"name": "Sneha Gupta", "phone": "+91 54321 09876"},
  ];

  List<CartItem> get items => _items;
  String get paymentMethod => _paymentMethod;
  String get deliveryLocation => _deliveryLocation;
  String get deliveryPartnerName => _deliveryPartnerName;
  String get deliveryPartnerPhone => _deliveryPartnerPhone;

  void addToCart(FoodItem food) {
    for (var item in _items) {
      if (item.food.id == food.id) {
        item.quantity++;
        notifyListeners();
        return;
      }
    }
    _items.add(CartItem(food: food));
    notifyListeners();
  }

  double get totalPrice => _items.fold(0, (sum, item) => sum + (item.food.price * item.quantity));
  int get totalItemsCount => _items.fold(0, (sum, item) => sum + item.quantity);

  void setPaymentMethod(String method) {
    _paymentMethod = method;
    notifyListeners();
  }

  void setDeliveryLocation(String location) {
    _deliveryLocation = location;
    // Auto-assign a delivery partner when location is set
    if (location.isNotEmpty) {
      _assignDeliveryPartner();
    } else {
      _deliveryPartnerName = "";
      _deliveryPartnerPhone = "";
    }
    notifyListeners();
  }

  void _assignDeliveryPartner() {
    final random = Random();
    final partner = _deliveryPartners[random.nextInt(_deliveryPartners.length)];
    _deliveryPartnerName = partner["name"]!;
    _deliveryPartnerPhone = partner["phone"]!;
  }

  bool get hasDeliveryInfo => _deliveryLocation.isNotEmpty;

  void clearCart() {
    _items.clear();
    _paymentMethod = "Cash on Delivery";
    _deliveryLocation = "";
    _deliveryPartnerName = "";
    _deliveryPartnerPhone = "";
    notifyListeners();
  }
}