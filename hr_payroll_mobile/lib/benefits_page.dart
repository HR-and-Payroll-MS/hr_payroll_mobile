import 'package:flutter/material.dart';
import 'benefits_detail_page.dart';
import 'app_colors.dart'; // Use your own colors

class BenefitsPage extends StatelessWidget {
  const BenefitsPage({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    // Sample list of benefits
    final List<Map<String, dynamic>> benefits = [
      {'name': 'Health Insurance', 'quantity': 1},
      {'name': 'Vacation Days', 'quantity': 15},
      {'name': 'Retirement Fund', 'quantity': 10000},
    ];

    return Scaffold(
      appBar: AppBar(
        title: const Text('Benefits'),
        backgroundColor: AppColors.primary,
      ),
      body: ListView.builder(
        itemCount: benefits.length,
        itemBuilder: (context, index) {
          final benefit = benefits[index];

          return Card(
            margin: const EdgeInsets.symmetric(vertical: 8, horizontal: 16),
            child: ListTile(
              title: Text(benefit['name']),
              subtitle: Text('Quantity: ${benefit['quantity']}'),
              onTap: () {
                // Navigate to the detail page
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) => BenefitsDetailPage(
                      itemName: benefit['name'],
                      quantity: benefit['quantity'],
                    ),
                  ),
                );
              },
            ),
          );
        },
      ),
    );
  }
}