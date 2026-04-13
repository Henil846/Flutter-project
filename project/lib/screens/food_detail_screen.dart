import 'package:flutter/material.dart';
import '../models/food_item.dart';
import '../services/cart_service.dart';

class FoodDetailScreen extends StatelessWidget {
  final FoodItem food;
  const FoodDetailScreen({super.key, required this.food});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text(food.name)),
      body: Column(
        children: [
          Hero(tag: food.id, child: Image.asset(food.imageUrl, height: 250, width: double.infinity, fit: BoxFit.cover)),
          Padding(
            padding: const EdgeInsets.all(20.0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(food.name, style: const TextStyle(fontSize: 24, fontWeight: FontWeight.bold)),
                Text("₹${food.price}", style: const TextStyle(fontSize: 20, color: Colors.green, fontWeight: FontWeight.bold)),
                const SizedBox(height: 10),
                Text(food.description, style: const TextStyle(fontSize: 16, color: Colors.grey)),
                const SizedBox(height: 30),
                SizedBox(
                  width: double.infinity,
                  child: ElevatedButton(
                    style: ElevatedButton.styleFrom(backgroundColor: Colors.green),
                    onPressed: () { CartService().addToCart(food); Navigator.pop(context); },
                    child: const Text("Add to Cart", style: TextStyle(color: Colors.white)),
                  ),
                )
              ],
            ),
          ),
        ],
      ),
    );
  }
}