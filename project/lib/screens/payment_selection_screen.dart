import 'package:flutter/material.dart';
import '../services/cart_service.dart';

class PaymentSelectionScreen extends StatelessWidget {
  const PaymentSelectionScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Payment Method", style: TextStyle(fontWeight: FontWeight.bold, color: Colors.black)),
        backgroundColor: Colors.white,
        elevation: 0,
        iconTheme: const IconThemeData(color: Colors.black),
      ),
      body: Container(
        padding: const EdgeInsets.all(20),
        color: const Color(0xFFF5F5F5),
        child: Column(
          children: [
            _buildOption(context, "UPI", Icons.qr_code_scanner, "Scan & Pay"),
            const SizedBox(height: 15),
            _buildOption(context, "Credit/Debit Card", Icons.credit_card, "Visa, Mastercard"),
            const SizedBox(height: 15),
            _buildOption(context, "Net Banking", Icons.account_balance, "All Indian Banks"),
            const SizedBox(height: 15),
            _buildOption(context, "Cash on Delivery", Icons.money, "Pay at your door"),
          ],
        ),
      ),
    );
  }

  Widget _buildOption(BuildContext context, String title, IconData icon, String subtitle) {
    return AnimatedBuilder(
      animation: CartService(),
      builder: (context, _) {
        bool isSelected = CartService().paymentMethod == title;
        return GestureDetector(
          onTap: () {
            CartService().setPaymentMethod(title);
            Navigator.pop(context);
          },
          child: Container(
            padding: const EdgeInsets.all(15),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(15),
              border: Border.all(color: isSelected ? Colors.green : Colors.transparent, width: 2),
              boxShadow: const [BoxShadow(color: Colors.black12, blurRadius: 5)],
            ),
            child: Row(
              children: [
                Container(
                  padding: const EdgeInsets.all(10),
                  decoration: BoxDecoration(color: Colors.grey[100], borderRadius: BorderRadius.circular(10)),
                  child: Icon(icon, color: Colors.green[700]),
                ),
                const SizedBox(width: 15),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(title, style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 16)),
                      Text(subtitle, style: TextStyle(color: Colors.grey[600], fontSize: 12)),
                    ],
                  ),
                ),
                if (isSelected) const Icon(Icons.check_circle, color: Colors.green),
              ],
            ),
          ),
        );
      },
    );
  }
}