import 'package:flutter/material.dart';

// Import pages
import 'pages/alert_page.dart';
import 'pages/contacts_page.dart';
import 'pages/tips_page.dart';

void main() {
  runApp(MyApp());
}

class MyApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'DisasterHelp',
      home: HomePage(),
      theme: ThemeData(
        primarySwatch: Colors.red,
        fontFamily: 'Roboto',
      ),
    );
  }
}

class HomePage extends StatefulWidget {
  @override
  _HomePageState createState() => _HomePageState();
}

// Stateful widget to control the bottom navigation
class _HomePageState extends State<HomePage> {
  int _selectedIndex = 0;

  // Pages list calling the imported dart files
  static List<Widget> _pages = <Widget>[
    EmergencyAlertWidget(),
    ContactsPage(),
    SafetyTipsPage(),
  ];

  void _onItemTapped(int index) {
    setState(() {
      _selectedIndex = index;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('DisasterHelp'),
        centerTitle: true,
      ),
      body: _pages[_selectedIndex], // Show selected page
      bottomNavigationBar: BottomNavigationBar(
        items: const [
          BottomNavigationBarItem(icon: Icon(Icons.warning), label: 'Alert'),
          BottomNavigationBarItem(icon: Icon(Icons.contacts), label: 'Contacts'),
          BottomNavigationBarItem(icon: Icon(Icons.info), label: 'Tips'),
        ],
        currentIndex: _selectedIndex,
        selectedItemColor: Colors.red[700],
        onTap: _onItemTapped,
      ),
    );
  }
}