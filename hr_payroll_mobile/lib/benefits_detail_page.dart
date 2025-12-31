import 'package:flutter/material.dart';

class BenefitsDetailPage extends StatelessWidget {
  final String itemName;
  final int quantity;

  const BenefitsDetailPage({
    Key? key,
    required this.itemName,
    required this.quantity,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(itemName),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text(
              'Benefit: $itemName',
              style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 20),
            Text(
              'Quantity: $quantity',
              style: TextStyle(fontSize: 20),
            ),
          ],
        ),
      ),
    );
  }
}