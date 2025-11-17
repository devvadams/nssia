import 'package:flutter/material.dart';
import '../constants/colors.dart';
import 'onboarding_screen.dart';

class SplashScreen extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    final screenHeight = MediaQuery.of(context).size.height;
    final screenWidth = MediaQuery.of(context).size.width;

    Future.delayed(Duration(seconds: 2), () {
      Navigator.pushReplacement(
        context, 
        MaterialPageRoute(builder: (_) => OnboardingScreen())
      );
    });

    return Scaffold(
      backgroundColor: Color(AppColors.primaryGreen),
      body: SafeArea(
        child: Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Icon(
                Icons.people_alt_rounded, 
                size: screenWidth * 0.25,
                color: Color(AppColors.textWhite),
              ),
              SizedBox(height: screenHeight * 0.03),
              Text(
                'NSSIA', 
                style: TextStyle(
                  fontSize: screenWidth * 0.12,
                  color: Color(AppColors.textWhite), 
                  fontWeight: FontWeight.bold,
                  letterSpacing: 1.5,
                ),
              ),
              SizedBox(height: screenHeight * 0.015),
              Text(
                'SOCIAL INVESTMENT AGENCY', 
                style: TextStyle(
                  fontSize: screenWidth * 0.045,
                  color: Color(AppColors.textWhite),
                  fontWeight: FontWeight.w500,
                  letterSpacing: 1.2,
                ),
                textAlign: TextAlign.center,
              ),
              SizedBox(height: screenHeight * 0.05),
              CircularProgressIndicator(
                color: Color(AppColors.textWhite),
                strokeWidth: 2,
              ),
            ],
          ),
        ),
      ),
    );
  }
}