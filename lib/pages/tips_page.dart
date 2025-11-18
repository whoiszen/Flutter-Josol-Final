import 'package:flutter/material.dart';

// Stateless widget for the Safety Tips page
class SafetyTipsPage extends StatelessWidget {
  final List<String> tips = [
    'Stay calm and find a safe location.',
    'Avoid using elevators during an earthquake.',
    'Have an emergency kit ready.',
    'Keep emergency numbers saved in your phone.',
    'Stay informed by listening to official updates.',
  ];

  SafetyTipsPage({super.key});

  @override
  Widget build(BuildContext context) {
    return ListView.builder(
      padding: EdgeInsets.all(10),
      itemCount: tips.length,
      itemBuilder: (context, index) {
        return Card(
          color: Colors.red[50],
          margin: EdgeInsets.symmetric(vertical: 8),
          child: ListTile(
            leading: Icon(Icons.check_circle, color: Colors.red),
            title: Text(tips[index], style: TextStyle(fontSize: 16)),
          ),
        );
      },
    );
  }
}