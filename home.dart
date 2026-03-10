import 'package:flutter/material.dart';
import 'receipt.dart';

class MedicineScreen extends StatefulWidget {
  const MedicineScreen({super.key});

  @override
  State<MedicineScreen> createState() => _MedicineScreenState();
}

class _MedicineScreenState extends State<MedicineScreen> {
  // Controllers for quantity inputs
  final TextEditingController _paraCtrl = TextEditingController();
  final TextEditingController _plasterCtrl = TextEditingController();
  final TextEditingController _antisepticCtrl = TextEditingController();
  final TextEditingController _vitaminCtrl = TextEditingController();

  // Prices per item
  static const double paraPrice = 25;
  static const double plasterPrice = 50;
  static const double antisepticPrice = 80;
  static const double vitaminPrice = 120;

  // Calculated values
  double subtotal = 0;
  double discount = 0;
  double discounted = 0;
  double vat = 0;
  double total = 0;

  // Calculate all values
  void _calculateTotals() {
    // Parse quantities (default to 0 if empty/invalid)
    int paraQty = int.tryParse(_paraCtrl.text) ?? 0;
    int plasterQty = int.tryParse(_plasterCtrl.text) ?? 0;
    int antisepticQty = int.tryParse(_antisepticCtrl.text) ?? 0;
    int vitaminQty = int.tryParse(_vitaminCtrl.text) ?? 0;

    setState(() {
      // Compute subtotal
      subtotal = (paraQty * paraPrice) +
                 (plasterQty * plasterPrice) +
                 (antisepticQty * antisepticPrice) +
                 (vitaminQty * vitaminPrice);

      // Compute other values
      discount = subtotal * 0.20;
      discounted = subtotal - discount;
      vat = discounted * 0.12;
      total = discounted + vat;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('MediCart')),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Medicine Items with Quantity Inputs
            _buildMedicineCard("Paracetamol", "₱25.00", _paraCtrl),
            _buildMedicineCard("Plaster Set", "₱50.00", _plasterCtrl),
            _buildMedicineCard("Antiseptic", "₱80.00", _antisepticCtrl),
            _buildMedicineCard("Vitamin C", "₱120.00", _vitaminCtrl),

            const SizedBox(height: 20),

            // Calculation Previews
            Text("Subtotal: ₱${subtotal.toStringAsFixed(2)}"),
            Text("Senior Discount (-20%): ₱${discount.toStringAsFixed(2)}"),
            Text("Discounted Amount: ₱${discounted.toStringAsFixed(2)}"),
            Text("VAT (12%): ₱${vat.toStringAsFixed(2)}"),
            Text("Total: ₱${total.toStringAsFixed(2)}", 
                style: const TextStyle(fontWeight: FontWeight.bold)),

            const SizedBox(height: 30),

            // Place Order Button
            Center(
              child: ElevatedButton(
                onPressed: () {
                  _calculateTotals(); // Ensure latest values are computed
                  // Navigate to Receipt Screen with all data
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (context) => ReceiptScreen(
                        paraQty: int.tryParse(_paraCtrl.text) ?? 0,
                        plasterQty: int.tryParse(_plasterCtrl.text) ?? 0,
                        antisepticQty: int.tryParse(_antisepticCtrl.text) ?? 0,
                        vitaminQty: int.tryParse(_vitaminCtrl.text) ?? 0,
                        subtotal: subtotal,
                        discount: discount,
                        discounted: discounted,
                        vat: vat,
                        total: total,
                      ),
                    ),
                  );
                },
                child: const Text('Place Order'),
              ),
            ),
          ],
        ),
      ),
    );
  }

  // Reusable widget for medicine cards
  Widget _buildMedicineCard(String name, String price, TextEditingController ctrl) {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(8.0),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [Text(name), Text(price)],
            ),
            SizedBox(
              width: 60,
              child: TextField(
                controller: ctrl,
                keyboardType: TextInputType.number,
                onChanged: (value) => _calculateTotals(), // Update on input change
                decoration: const InputDecoration(hintText: 'Qty'),
              ),
            ),
          ],
        ),
      ),
    );
  }

  @override
  void dispose() {
    // Clean up controllers
    _paraCtrl.dispose();
    _plasterCtrl.dispose();
    _antisepticCtrl.dispose();
    _vitaminCtrl.dispose();
    super.dispose();
  }
}