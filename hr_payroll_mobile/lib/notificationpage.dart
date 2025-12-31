import 'package:flutter/material.dart';
import 'app_colors.dart'; // Make sure this exists and is correct

class NotificationPage extends StatelessWidget {
  const NotificationPage({Key? key}) : super(key: key); // Correct class name and constructor

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Notifications'),
        backgroundColor: AppColors.primary,
      ),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: List.generate(10, (index) {
          return Card(
            margin: const EdgeInsets.only(bottom: 12),
            child: ListTile(
              title: Text('Notification ${index + 1}'),
              subtitle: Text('This is a description of notification ${index + 1}.'),
              leading: Icon(Icons.notifications, color: AppColors.primary),
            ),
          );
        }),
      ),
    );
  }
}