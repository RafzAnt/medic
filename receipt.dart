import 'package:flutter/material.dart';

class ReceiptScreen extends StatelessWidget {
  // Received values from home screen
  final int paraQty;
  final int plasterQty;
  final int antisepticQty;
  final int vitaminQty;
  final double subtotal;
  final double discount;
  final double discounted;
  final double vat;
  final double total;

  // Prices per item (matching home screen)
  static const double paraPrice = 25;
  static const double plasterPrice = 50;
  static const double antisepticPrice = 80;
  static const double vitaminPrice = 120;

  const ReceiptScreen({
    super.key,
    required this.paraQty,
    required this.plasterQty,
    required this.antisepticQty,
    required this.vitaminQty,
    required this.subtotal,
    required this.discount,
    required this.discounted,
    required this.vat,
    required this.total,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Order Receipt')),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text('Order prepared!', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
            const SizedBox(height: 20),

            // Item Breakdown with Line Totals
            _buildReceiptItem("Paracetamol", paraQty, paraPrice),
            _buildReceiptItem("Plaster Set", plasterQty, plasterPrice),
            _buildReceiptItem("Antiseptic", antisepticQty, antisepticPrice),
            _buildReceiptItem("Vitamin C", vitaminQty, vitaminPrice),

            const SizedBox(height: 20),
            const Divider(),

            // Full Calculation Breakdown
            Text("Subtotal: ₱${subtotal.toStringAsFixed(2)}"),
            Text("Senior Discount (-20%): ₱${discount.toStringAsFixed(2)}"),
            Text("Discounted Amount: ₱${discounted.toStringAsFixed(2)}"),
            Text("VAT (12%): ₱${vat.toStringAsFixed(2)}"),
            const SizedBox(height: 10),
            Text("TOTAL: ₱${total.toStringAsFixed(2)}", 
                style: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),

            const SizedBox(height: 30),

            // Go Back Button
            Center(
              child: ElevatedButton(
                onPressed: () => Navigator.pop(context),
                child: const Text('Go Back'),
              ),
            ),
          ],
        ),
      ),
    );
  }

  // Reusable widget for receipt items
  Widget _buildReceiptItem(String name, int qty, double price) {
    double lineTotal = qty * price;
    return qty > 0 // Hide items with 0 quantity
        ? Text("$name x $qty = ₱${lineTotal.toStringAsFixed(2)}")
        : const SizedBox.shrink();
  }
}