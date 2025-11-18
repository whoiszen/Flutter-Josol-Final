import 'package:flutter/material.dart';

// Stateless widget for the Emergency Alert Page
class EmergencyAlertWidget extends StatelessWidget {
  // Function simulates sending an emergency alert
  void _sendAlert(BuildContext context) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: Text('Alert Sent'),
        content: Text('Your emergency alert has been sent to local authorities.'),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: Text('OK'),
          )
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(20),
      child: Center(
          child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(Icons.warning, size: 100, color: Colors.red),
          SizedBox(height: 20),
          Text('Emergency Alert', style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold)),
          SizedBox(height: 10),
          Text(
            'In case of an emergency, quickly notify the authorities by pressing the button below.',
            textAlign: TextAlign.center,
            style: TextStyle(fontSize: 16),
          ),
          SizedBox(height: 30),
          ElevatedButton.icon(
            icon: Icon(Icons.send),
            label: Text('Send Alert'),
            style: ElevatedButton.styleFrom(
              backgroundColor: Colors.red,      // updated here
              padding: EdgeInsets.symmetric(horizontal: 40, vertical: 15),
              textStyle: TextStyle(fontSize: 18),
            ),
            onPressed: () => _sendAlert(context),
          ),
        ],
      )),
    );
  }
}

