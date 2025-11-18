import 'package:flutter/material.dart';

// Stateless widget for Contacts Page
class ContactsPage extends StatelessWidget {
  final List<Map<String, String>> contacts = [
    {'name': 'Fire Department', 'phone': '911', 'icon': 'fire'},
    {'name': 'Police', 'phone': '911', 'icon': 'security'},
    {'name': 'Local Hospital', 'phone': '123-456-7890', 'icon': 'healing'},
  ];

  // Simulates calling a number with SnackBar
  void _callNumber(BuildContext context, String number) {
    ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text('Calling $number...')));
  }

  @override
  Widget build(BuildContext context) {
    return ListView.builder(
      padding: EdgeInsets.all(8),
      itemCount: contacts.length,
      itemBuilder: (context, index) {
        var contact = contacts[index];
        return Card(
          elevation: 3,
          margin: EdgeInsets.symmetric(vertical: 8, horizontal: 10),
          child: ListTile(
            contentPadding: EdgeInsets.symmetric(vertical: 10, horizontal: 20),
            leading: Icon(
              contact['icon'] == 'fire'
                  ? Icons.local_fire_department
                  : (contact['icon'] == 'security' ? Icons.security : Icons.healing),
              color: Colors.red,
              size: 40,
            ),
            title: Text(contact['name']!, style: TextStyle(fontSize: 18)),
            subtitle: Text('Phone: ${contact['phone']}'),
            trailing: Icon(Icons.call, color: Colors.green),
            onTap: () => _callNumber(context, contact['phone']!),
          ),
        );
      },
    );
  }
}

