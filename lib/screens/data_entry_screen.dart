import 'package:flutter/material.dart';
import 'package:webview_flutter/webview_flutter.dart';
import '../constants/colors.dart';

class DataEntryScreen extends StatefulWidget {
  final String selectedLGA;
  final String formUrl;

  const DataEntryScreen({
    required this.selectedLGA,
    required this.formUrl,
  });

  @override
  State<DataEntryScreen> createState() => _DataEntryScreenState();
}

class _DataEntryScreenState extends State<DataEntryScreen> {
  late final WebViewController controller;
  bool _isLoading = true;
  bool _hasError = false;

  @override
  void initState() {
    super.initState();
    controller = WebViewController()
      ..setJavaScriptMode(JavaScriptMode.unrestricted)
      ..setNavigationDelegate(
        NavigationDelegate(
          onPageStarted: (String url) {
            setState(() {
              _isLoading = true;
              _hasError = false;
            });
          },
          onPageFinished: (String url) {
            setState(() {
              _isLoading = false;
            });
          },
          onWebResourceError: (WebResourceError error) {
            setState(() {
              _isLoading = false;
              _hasError = true;
            });
          },
        ),
      )
      ..loadRequest(Uri.parse(widget.formUrl));
  }

  void _reloadPage() {
    setState(() {
      _isLoading = true;
      _hasError = false;
    });
    controller.reload();
  }

  @override
  Widget build(BuildContext context) {
    final screenHeight = MediaQuery.of(context).size.height;
    final screenWidth = MediaQuery.of(context).size.width;

    return Scaffold(
      appBar: AppBar(
        backgroundColor: Color(AppColors.primaryGreen),
        foregroundColor: Color(AppColors.textWhite),
        elevation: 4,
        title: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'Registration Form',
              style: TextStyle(
                fontSize: screenWidth * 0.045,
                fontWeight: FontWeight.w600,
              ),
            ),
            Text(
              'LGA: ${widget.selectedLGA}',
              style: TextStyle(
                fontSize: screenWidth * 0.03,
                fontWeight: FontWeight.normal,
              ),
            ),
          ],
        ),
        actions: [
          if (_hasError)
            IconButton(
              icon: Icon(Icons.refresh),
              onPressed: _reloadPage,
              tooltip: 'Reload',
            ),
        ],
      ),
      body: Stack(
        children: [
          // WebView
          WebViewWidget(controller: controller),

          // Loading Indicator
          if (_isLoading)
            Container(
              color: Colors.white,
              child: Center(
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    CircularProgressIndicator(
                      valueColor: AlwaysStoppedAnimation<Color>(
                          Color(AppColors.primaryGreen)),
                      strokeWidth: 3,
                    ),
                    SizedBox(height: screenHeight * 0.02),
                    Text(
                      'Loading Registration Form...',
                      style: TextStyle(
                        fontSize: screenWidth * 0.04,
                        color: Color(AppColors.textLight),
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                  ],
                ),
              ),
            ),

          // Error State
          if (_hasError && !_isLoading)
            Container(
              color: Colors.white,
              child: Center(
                child: Padding(
                  padding: EdgeInsets.all(screenWidth * 0.08),
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Icon(
                        Icons.error_outline,
                        size: screenWidth * 0.15,
                        color: Color(AppColors.errorRed),
                      ),
                      SizedBox(height: screenHeight * 0.03),
                      Text(
                        'Unable to Load Form',
                        style: TextStyle(
                          fontSize: screenWidth * 0.055,
                          fontWeight: FontWeight.bold,
                          color: Color(AppColors.textDark),
                        ),
                        textAlign: TextAlign.center,
                      ),
                      SizedBox(height: screenHeight * 0.02),
                      Text(
                        'Please check your internet connection and try again.',
                        style: TextStyle(
                          fontSize: screenWidth * 0.04,
                          color: Color(AppColors.textLight),
                          height: 1.5,
                        ),
                        textAlign: TextAlign.center,
                      ),
                      SizedBox(height: screenHeight * 0.04),
                      SizedBox(
                        width: screenWidth * 0.6,
                        height: screenHeight * 0.06,
                        child: ElevatedButton(
                          onPressed: _reloadPage,
                          style: ElevatedButton.styleFrom(
                            backgroundColor: Color(AppColors.primaryGreen),
                            foregroundColor: Color(AppColors.textWhite),
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(12),
                            ),
                          ),
                          child: Text(
                            'TRY AGAIN',
                            style: TextStyle(
                              fontSize: screenWidth * 0.04,
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),
        ],
      ),
      // Bottom Navigation for additional actions
      bottomNavigationBar: Container(
        height: screenHeight * 0.07,
        padding: EdgeInsets.symmetric(horizontal: screenWidth * 0.04),
        decoration: BoxDecoration(
          color: Color(AppColors.cardBackground),
          border: Border(top: BorderSide(color: Colors.grey[300]!)),
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text(
              'LGA: ${widget.selectedLGA}',
              style: TextStyle(
                fontSize: screenWidth * 0.035,
                color: Color(AppColors.textLight),
                fontWeight: FontWeight.w500,
              ),
            ),
            Text(
              'NSSIA Official Form',
              style: TextStyle(
                fontSize: screenWidth * 0.035,
                color: Color(AppColors.primaryGreen),
                fontWeight: FontWeight.w600,
              ),
            ),
          ],
        ),
      ),
    );
  }
}