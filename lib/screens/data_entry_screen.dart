import 'package:flutter/material.dart';
import 'package:webview_flutter/webview_flutter.dart';

class DataEntryScreen extends StatefulWidget {
  final String selectedLGA;

  const DataEntryScreen({required this.selectedLGA});

  @override
  State<DataEntryScreen> createState() => _DataEntryScreenState();
}

class _DataEntryScreenState extends State<DataEntryScreen> {
  late final WebViewController controller;

  @override
  void initState() {
    super.initState();
    controller = WebViewController()
      ..setJavaScriptMode(JavaScriptMode.unrestricted)
      ..loadRequest(Uri.parse('https://docs.google.com/forms/d/e/1FAIpQLSfYOUR_ACTUAL_FORM_ID/viewform'));
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text('Registration Form'),
            Text(
              'LGA: ${widget.selectedLGA}',
              style: TextStyle(fontSize: 12),
            ),
          ],
        ),
      ),
      body: WebViewWidget(controller: controller), // Fixed this line
    );
  }
}