import 'package:flutter/material.dart';
import '../services/auth_service.dart';
import '../services/cart_service.dart';
import '../data/menu_data.dart';
import '../models/food_item.dart';
import 'cart_screen.dart';
import 'food_detail_screen.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});
  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  String selectedCategory = "All";
  final List<String> categories = ["All", "North Indian", "South Indian", "Chinese", "Pizza", "Wrap", "Drinks", "Dessert"];

  List<FoodItem> get filteredFood => selectedCategory == "All" ? foodList : foodList.where((item) => item.category == selectedCategory).toList();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 20.0),
          child: Column(
            children: [
              const SizedBox(height: 20),
              // Header
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                    Text('Hello, ${AuthService().userName}', style: Theme.of(context).textTheme.bodyLarge),
                    Text('Pure Veg Delight', style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold, color: Colors.green[800])),
                  ]),
                  Row(children: [
                    IconButton(icon: const Icon(Icons.logout, color: Colors.red), onPressed: () => AuthService().logout()),
                    AnimatedBuilder(
                      animation: CartService(),
                      builder: (ctx, _) => GestureDetector(
                        onTap: () => Navigator.push(context, MaterialPageRoute(builder: (_) => const CartScreen())),
                        child: Badge(label: Text('${CartService().totalItemsCount}'), child: const Icon(Icons.shopping_cart, color: Colors.green, size: 30)),
                      ),
                    ),
                  ])
                ],
              ),
              const SizedBox(height: 20),
              // Categories
              SingleChildScrollView(scrollDirection: Axis.horizontal, child: Row(children: categories.map((cat) => Padding(padding: const EdgeInsets.only(right: 10), child: ChoiceChip(label: Text(cat), selected: selectedCategory == cat, onSelected: (bool selected) { setState(() { selectedCategory = cat; }); }, selectedColor: Colors.green, labelStyle: TextStyle(color: selectedCategory == cat ? Colors.white : Colors.black)))).toList())),
              const SizedBox(height: 20),
              // List
              Expanded(
                child: ListView.builder(
                  itemCount: filteredFood.length,
                  itemBuilder: (context, index) {
                    final food = filteredFood[index];
                    return Card(
                      margin: const EdgeInsets.only(bottom: 15),
                      child: ListTile(
                        leading: Hero(tag: food.id, child: ClipRRect(borderRadius: BorderRadius.circular(8), child: Image.asset(food.imageUrl, width: 60, height: 60, fit: BoxFit.cover))),
                        title: Text(food.name, style: const TextStyle(fontWeight: FontWeight.bold)),
                        subtitle: Text("₹${food.price}"),
                        trailing: IconButton(icon: const Icon(Icons.add_circle, color: Colors.green), onPressed: () { CartService().addToCart(food); ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text("${food.name} Added!"), duration: const Duration(milliseconds: 500))); }),
                        onTap: () => Navigator.push(context, MaterialPageRoute(builder: (_) => FoodDetailScreen(food: food))),
                      ),
                    );
                  },
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}