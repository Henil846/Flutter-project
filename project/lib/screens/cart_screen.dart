import 'package:flutter/material.dart';
import '../services/cart_service.dart';
import 'payment_selection_screen.dart';
import 'delivery_info_screen.dart';
import '../widgets/payment_qr_dialog.dart';

class CartScreen extends StatelessWidget {
  const CartScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("My Order", style: TextStyle(fontWeight: FontWeight.bold)),
        backgroundColor: Colors.white,
        foregroundColor: Colors.black,
        elevation: 0,
        actions: [
          IconButton(
            icon: const Icon(Icons.delete_outline, color: Colors.red),
            onPressed: () => CartService().clearCart(),
          )
        ],
      ),
      body: AnimatedBuilder(
        animation: CartService(),
        builder: (context, _) {
          // Empty State
          if (CartService().items.isEmpty) {
            return const Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Icon(Icons.shopping_cart_outlined, size: 80, color: Colors.grey),
                  SizedBox(height: 20),
                  Text("Your cart is empty", style: TextStyle(color: Colors.grey, fontSize: 18))
                ],
              ),
            );
          }

          // Cart List
          return Column(
            children: [
              Expanded(
                child: ListView.builder(
                  padding: const EdgeInsets.all(20),
                  itemCount: CartService().items.length,
                  itemBuilder: (context, index) {
                    final item = CartService().items[index];
                    return Container(
                      margin: const EdgeInsets.only(bottom: 15),
                      padding: const EdgeInsets.all(10),
                      decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.circular(15),
                        boxShadow: const [BoxShadow(color: Colors.black12, blurRadius: 5)],
                      ),
                      child: Row(
                        children: [
                          ClipRRect(
                            borderRadius: BorderRadius.circular(10),
                            child: Image.asset(item.food.imageUrl, height: 60, width: 60, fit: BoxFit.cover),
                          ),
                          const SizedBox(width: 15),
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(item.food.name, style: const TextStyle(fontWeight: FontWeight.bold)),
                                Text("₹${item.food.price.toStringAsFixed(0)}", style: const TextStyle(color: Colors.green, fontWeight: FontWeight.bold)),
                              ],
                            ),
                          ),
                          Container(
                            padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
                            decoration: BoxDecoration(color: Colors.grey[100], borderRadius: BorderRadius.circular(10)),
                            child: Text("x${item.quantity}", style: const TextStyle(fontWeight: FontWeight.bold)),
                          )
                        ],
                      ),
                    );
                  },
                ),
              ),
              
              // Bottom Sheet (Delivery, Payment, Total & Checkout)
              Container(
                padding: const EdgeInsets.all(25),
                decoration: const BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.vertical(top: Radius.circular(30)),
                  boxShadow: [BoxShadow(color: Colors.black12, blurRadius: 20)],
                ),
                child: Column(
                  children: [
                    // Delivery Location Selector
                    GestureDetector(
                      onTap: () => Navigator.push(context, MaterialPageRoute(builder: (_) => const DeliveryInfoScreen())),
                      child: Container(
                        padding: const EdgeInsets.all(12),
                        decoration: BoxDecoration(
                          color: CartService().hasDeliveryInfo ? Colors.green[50] : Colors.red[50],
                          borderRadius: BorderRadius.circular(12),
                          border: Border.all(
                            color: CartService().hasDeliveryInfo ? Colors.green.shade300 : Colors.red.shade300,
                          ),
                        ),
                        child: Row(
                          children: [
                            Icon(
                              Icons.location_on,
                              color: CartService().hasDeliveryInfo ? Colors.green : Colors.red,
                            ),
                            const SizedBox(width: 10),
                            Expanded(
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  const Text("Delivery Location", style: TextStyle(fontSize: 12, color: Colors.grey)),
                                  Text(
                                    CartService().hasDeliveryInfo
                                        ? CartService().deliveryLocation
                                        : "Tap to set delivery address",
                                    style: TextStyle(
                                      fontWeight: FontWeight.bold,
                                      color: CartService().hasDeliveryInfo ? Colors.black : Colors.red,
                                    ),
                                  ),
                                  if (CartService().hasDeliveryInfo)
                                    Text(
                                      "Partner: ${CartService().deliveryPartnerName} • ${CartService().deliveryPartnerPhone}",
                                      style: TextStyle(fontSize: 11, color: Colors.grey[600]),
                                    ),
                                ],
                              ),
                            ),
                            Text(
                              CartService().hasDeliveryInfo ? "Change" : "Add",
                              style: TextStyle(
                                color: CartService().hasDeliveryInfo ? Colors.green : Colors.red,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                    const SizedBox(height: 12),

                    // Payment Method Selector
                    GestureDetector(
                      onTap: () => Navigator.push(context, MaterialPageRoute(builder: (_) => const PaymentSelectionScreen())),
                      child: Container(
                        padding: const EdgeInsets.all(12),
                        decoration: BoxDecoration(
                          color: Colors.grey[100],
                          borderRadius: BorderRadius.circular(12),
                          border: Border.all(color: Colors.grey.shade300),
                        ),
                        child: Row(
                          children: [
                            const Icon(Icons.payment, color: Colors.black54),
                            const SizedBox(width: 10),
                            Expanded(
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  const Text("Payment Method", style: TextStyle(fontSize: 12, color: Colors.grey)),
                                  Text(CartService().paymentMethod, style: const TextStyle(fontWeight: FontWeight.bold)),
                                ],
                              ),
                            ),
                            const Text("Change", style: TextStyle(color: Colors.green, fontWeight: FontWeight.bold)),
                          ],
                        ),
                      ),
                    ),
                    const SizedBox(height: 20),
                    
                    // Total Price
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        const Text("Total", style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold)),
                        Text("₹${CartService().totalPrice.toStringAsFixed(0)}", style: const TextStyle(fontSize: 24, fontWeight: FontWeight.bold, color: Colors.green)),
                      ],
                    ),
                    const SizedBox(height: 20),
                    
                    // Checkout Button
                    SizedBox(
                      width: double.infinity,
                      height: 55,
                      child: ElevatedButton(
                        style: ElevatedButton.styleFrom(
                          backgroundColor: Colors.black,
                          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(15)),
                        ),
                        onPressed: () {
                          // Validate delivery location
                          if (!CartService().hasDeliveryInfo) {
                            ScaffoldMessenger.of(context).showSnackBar(
                              const SnackBar(
                                content: Text("Please add a delivery location first!"),
                                backgroundColor: Colors.red,
                              ),
                            );
                            return;
                          }

                          // Logic: Check payment method
                          String method = CartService().paymentMethod;
                          if (method == "UPI") {
                            showDialog(
                              context: context,
                              barrierDismissible: false,
                              builder: (_) => PaymentQRDialog(amount: CartService().totalPrice),
                            );
                          } else {
                            CartService().clearCart();
                            showDialog(
                              context: context,
                              builder: (_) => AlertDialog(
                                title: const Text("Success"),
                                content: Text("Order placed successfully via $method!\n\nYour delivery partner will contact you shortly."),
                                icon: const Icon(Icons.check_circle, color: Colors.green, size: 50),
                                actions: [
                                  TextButton(onPressed: () => Navigator.pop(context), child: const Text("OK"))
                                ],
                              ),
                            );
                          }
                        },
                        child: const Text("Checkout Now", style: TextStyle(fontSize: 18, color: Colors.white)),
                      ),
                    )
                  ],
                ),
              )
            ],
          );
        },
      ),
    );
  }
}