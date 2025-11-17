import 'package:flutter/material.dart';
import 'package:nssia/screens/data_entry_screen.dart';

class DashboardScreen extends StatefulWidget {
  @override
  _DashboardScreenState createState() => _DashboardScreenState();
}

class _DashboardScreenState extends State<DashboardScreen> {
  String? _selectedLGA;
  final List<String> _lgas = [
    'Akwanga', 'Awe', 'Doma', 'Karu', 'Keana',
    'Keffi', 'Kokona', 'Lafia', 'Nasarawa', 'Nasarawa Egon',
    'Obi', 'Toto', 'Wamba'
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('NSSIA Dashboard')),
      body: Padding(
        padding: EdgeInsets.all(20),
        child: Column(
          children: [
            Text('Select Your Assigned LGA', style: TextStyle(fontSize: 18)),
            SizedBox(height: 20),
            DropdownButtonFormField<String>(
              value: _selectedLGA,
              items: _lgas.map((lga) => DropdownMenuItem(value: lga, child: Text(lga))).toList(),
              onChanged: (value) => setState(() => _selectedLGA = value),
              decoration: InputDecoration(border: OutlineInputBorder()),
            ),
            SizedBox(height: 20),
            ElevatedButton(
              onPressed: _selectedLGA == null ? null : () {
                Navigator.push(context, MaterialPageRoute(
                  builder: (_) => DataEntryScreen(selectedLGA: _selectedLGA!)
                ));
              },
              child: Text('START REGISTRATION'),
            ),
          ],
        ),
      ),
    );
  }
}