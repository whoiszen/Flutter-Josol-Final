import 'package:flutter/material.dart';

class ContactsPage extends StatelessWidget {
  final List<Map<String, dynamic>> contacts = const[
    {
      'name': 'Fire Department', 
      'phone': '911', 
      'image': 'assets/images/fired.jpg'
    },
    {
      'name': 'Police', 
      'phone': '911', 
      'image': 'assets/images/police.png'
    },
    {
      'name': 'Local Hospital', 
      'phone': '123-456-7890', 
      'image': 'assets/images/hospt.png'
    },
    {
      'name': 'Emergency Services', 
      'phone': '911', 
      'image': 'assets/images/911.jpg'
    },
  ];

  const ContactsPage({super.key});

  void _callNumber(BuildContext context, String number) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text('Calling $number...'),
        duration: Duration(seconds: 2),
      )
    );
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
            leading: CircleAvatar(
              radius: 25,
              backgroundColor: Colors.red[50],
              child: Image.asset(
                contact['image'],
                width: 25,
                height: 25,
                fit: BoxFit.contain,
              ),
            ),
            title: Text(
              contact['name']!, 
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)
            ),
            subtitle: Text('Phone: ${contact['phone']}'),
            trailing: Container(
              padding: EdgeInsets.all(8),
              decoration: BoxDecoration(
                color: Colors.green,
                borderRadius: BorderRadius.circular(20),
              ),
              child: Icon(Icons.call, color: Colors.white, size: 20),
            ),
            onTap: () => _callNumber(context, contact['phone']!),
          ),
        );
      },
    );
  }
}