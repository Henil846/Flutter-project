import 'package:flutter/material.dart';
import '../services/cart_service.dart';

class PaymentQRDialog extends StatefulWidget {
  final double amount;
  const PaymentQRDialog({super.key, required this.amount});

  @override
  State<PaymentQRDialog> createState() => _PaymentQRDialogState();
}

class _PaymentQRDialogState extends State<PaymentQRDialog> {
  bool _isProcessing = false;

  void _onPaymentDone() async {
    setState(() => _isProcessing = true);
    await Future.delayed(const Duration(seconds: 2)); // Simulate processing
    
    if (mounted) {
      Navigator.pop(context); // Close QR Dialog
      CartService().clearCart();
      
      // Show Success Dialog
      showDialog(
        context: context,
        builder: (_) => AlertDialog(
          title: const Text("Payment Successful"),
          content: const Text("Your order has been placed successfully via UPI!"),
          icon: const Icon(Icons.check_circle, color: Colors.green, size: 50),
          actions: [
            TextButton(onPressed: () => Navigator.pop(context), child: const Text("OK"))
          ],
        ),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return AlertDialog(
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
      title: const Text("Scan to Pay", textAlign: TextAlign.center),
      content: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Container(
            padding: const EdgeInsets.all(10),
            decoration: BoxDecoration(
              color: Colors.white,
              border: Border.all(color: Colors.grey.shade300),
              borderRadius: BorderRadius.circular(10),
            ),
            // Dynamic QR Code API
            child: Image.network(
              "https://api.qrserver.com/v1/create-qr-code/?size=150x150&data=upi://pay?pa=campus@upi&pn=CampusEats&am=${widget.amount}",
              height: 150,
              width: 150,
              loadingBuilder: (ctx, child, loadingProgress) {
                if (loadingProgress == null) return child;
                return const SizedBox(height: 150, width: 150, child: Center(child: CircularProgressIndicator()));
              },
              errorBuilder: (ctx, error, stack) => const Icon(Icons.broken_image, size: 50, color: Colors.grey),
            ),
          ),
          const SizedBox(height: 15),
          Text("Amount: ₹${widget.amount.toStringAsFixed(0)}", style: const TextStyle(fontSize: 20, fontWeight: FontWeight.bold)),
          const SizedBox(height: 5),
          const Text("Use any UPI App to pay", style: TextStyle(color: Colors.grey, fontSize: 12)),
        ],
      ),
      actions: [
        SizedBox(
          width: double.infinity,
          child: ElevatedButton(
            style: ElevatedButton.styleFrom(backgroundColor: Colors.green, padding: const EdgeInsets.symmetric(vertical: 12)),
            onPressed: _isProcessing ? null : _onPaymentDone,
            child: _isProcessing
                ? const SizedBox(height: 20, width: 20, child: CircularProgressIndicator(color: Colors.white, strokeWidth: 2))
                : const Text("Payment Done", style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold)),
          ),
        )
      ],
    );
  }
}