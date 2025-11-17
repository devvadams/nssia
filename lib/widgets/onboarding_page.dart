import 'package:flutter/material.dart';
import '../constants/colors.dart';

class OnboardingPage extends StatelessWidget {
  final String title;
  final String content;
  final bool isLastPage;
  final VoidCallback onNext;

  const OnboardingPage({
    required this.title,
    required this.content,
    required this.isLastPage,
    required this.onNext,
  });

  @override
  Widget build(BuildContext context) {
    final screenHeight = MediaQuery.of(context).size.height;
    final screenWidth = MediaQuery.of(context).size.width;

    return Scaffold(
      backgroundColor:Color(AppColors.backgroundColor),
      body: SafeArea(
        child: Column(
          children: [
            // Content Area (Scrollable)
            Expanded(
              child: SingleChildScrollView(
                padding: EdgeInsets.all(24),
                child: Column(
                  children: [
                    SizedBox(height: screenHeight * 0.05),
                    // Title
                    Text(
                      title,
                      style: TextStyle(
                        fontSize: screenWidth * 0.065,
                        fontWeight: FontWeight.bold,
                        color:Color(AppColors.textDark),
                        height: 1.3,
                      ),
                      textAlign: TextAlign.center,
                    ),
                    SizedBox(height: screenHeight * 0.04),
                    
                    // Content
                    Text(
                      content,
                      style: TextStyle(
                        fontSize: screenWidth * 0.045,
                        color: Color(AppColors.textLight),
                        height: 1.6,
                      ),
                      textAlign: TextAlign.center,
                    ),
                  ],
                ),
              ),
            ),
            
            // Fixed Bottom Section
            Container(
              width: double.infinity,
              padding: EdgeInsets.symmetric(
                horizontal: 24,
                vertical: 20,
              ),
              decoration: BoxDecoration(
                color: Colors.white,
                boxShadow: [
                  BoxShadow(
                    color: Colors.black12,
                    blurRadius: 8,
                    offset: Offset(0, -2),
                  ),
                ],
              ),
              child: ElevatedButton(
                onPressed: onNext,
                style: ElevatedButton.styleFrom(
                  backgroundColor: Color(AppColors.primaryGreen),
                  foregroundColor:Color( AppColors.textWhite),
                  elevation: 4,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                  padding: EdgeInsets.symmetric(
                    horizontal: 32,
                    vertical: 16,
                  ),
                ),
                child: Text(
                  isLastPage ? 'GET STARTED' : 'NEXT',
                  style: TextStyle(
                    fontSize: screenWidth * 0.045,
                    fontWeight: FontWeight.w600,
                    letterSpacing: 0.5,
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}