import 'package:flutter/material.dart';
import '../constants/colors.dart';

class OnboardingPage extends StatelessWidget {
  final String title;
  final String content;
  final String? imagePath;
  final bool isLastPage;
  final VoidCallback onNext;
  final bool hasImageOnly;
  final bool hasWarningStyle;

  const OnboardingPage({
    required this.title,
    required this.content,
    this.imagePath,
    required this.isLastPage,
    required this.onNext,
    this.hasImageOnly = false,
    this.hasWarningStyle = false,
  });

  // Helper method to format bullet points
  List<Widget> _buildContentWithBullets(String text, BuildContext context) {
    final screenWidth = MediaQuery.of(context).size.width;
    final lines = text.split('\n');
    List<Widget> widgets = [];

    for (String line in lines) {
      if (line.trim().isEmpty) {
        widgets.add(SizedBox(height: 8));
        continue;
      }

      if (line.trim().startsWith('•')) {
        // Bullet point
        widgets.add(
          Padding(
            padding: EdgeInsets.symmetric(vertical: 4),
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  '• ',
                  style: TextStyle(
                    fontSize: screenWidth * 0.042,
                    color: hasWarningStyle ? Colors.orange[800] : Color(AppColors.textLight),
                    fontWeight: FontWeight.w600,
                  ),
                ),
                Expanded(
                  child: Text(
                    line.substring(1).trim(),
                    style: TextStyle(
                      fontSize: screenWidth * 0.042,
                      color: hasWarningStyle ? Colors.orange[800] : Color(AppColors.textLight),
                      height: 1.5,
                    ),
                    textAlign: TextAlign.left,
                  ),
                ),
              ],
            ),
          ),
        );
      } else {
        // Regular text
        widgets.add(
          Padding(
            padding: EdgeInsets.symmetric(vertical: 6),
            child: Text(
              line,
              style: TextStyle(
                fontSize: screenWidth * 0.042,
                color: hasWarningStyle ? Colors.orange[800] : Color(AppColors.textLight),
                height: 1.5,
                fontWeight: hasWarningStyle ? FontWeight.w600 : FontWeight.w400,
              ),
              textAlign: TextAlign.left,
            ),
          ),
        );
      }
    }
    return widgets;
  }

  @override
  Widget build(BuildContext context) {
    final screenHeight = MediaQuery.of(context).size.height;
    final screenWidth = MediaQuery.of(context).size.width;

    return Scaffold(
      backgroundColor: hasWarningStyle ? Color(0xFFFFF8E1) : Color(AppColors.backgroundColor),
      body: SafeArea(
        child: Column(
          children: [
            // Content Area - Fixed height to prevent movement
            Expanded(
              child: LayoutBuilder(
                builder: (context, constraints) {
                  return SingleChildScrollView(
                    padding: EdgeInsets.all(screenWidth * 0.06),
                    child: ConstrainedBox(
                      constraints: BoxConstraints(
                        minHeight: constraints.maxHeight,
                      ),
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Column(
                            children: [
                              if (imagePath != null) ...[
                                // Image Container
                              // Image Container with Aspect Ratio - Perfect for all screens
  Container(
    width: double.infinity,
    height: screenHeight * 0.3, // Fixed height but with aspect ratio
    margin: EdgeInsets.symmetric(
      horizontal: screenWidth * 0.02,
      vertical: screenHeight * 0.01,
    ),
    child: AspectRatio(
      aspectRatio: 4 / 3, // Change this to match your image proportions
      child: Container(
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(16),
          color: Color(AppColors.transparentGreen),
          boxShadow: [
            BoxShadow(
              color: Colors.black12,
              blurRadius: 8,
              offset: Offset(0, 2),
            ),
          ],
        ),
        child: ClipRRect(
          borderRadius: BorderRadius.circular(16),
          child: Image.asset(
            imagePath!,
            fit: BoxFit.cover, // No cropping, shows full image
            errorBuilder: (context, error, stackTrace) {
              return Container(
                color: Color(AppColors.lightGreen),
                child: Center(
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Icon(
                        Icons.image_not_supported,
                        size: screenWidth * 0.15,
                        color: Color(AppColors.textWhite),
                      ),
                      SizedBox(height: 10),
                      Text(
                        'Image not found',
                        style: TextStyle(
                          color: Color(AppColors.textWhite),
                          fontSize: screenWidth * 0.04,
                        ),
                      ),
                    ],
                  ),
                ),
              );
            },
          ),
        ),
      ),
    ),
  ),
  SizedBox(height: screenHeight * 0.02),
                              ],

                              if (!hasImageOnly) ...[
                                // Title
                                Container(
                                  width: double.infinity,
                                  padding: EdgeInsets.symmetric(horizontal: 8),
                                  child: Text(
                                    title,
                                    style: TextStyle(
                                      fontSize: screenWidth * 0.065,
                                      fontWeight: FontWeight.w700,
                                      color: hasWarningStyle ? Colors.orange[800] : Color(AppColors.textDark),
                                      height: 1.3,
                                    ),
                                    textAlign: TextAlign.center,
                                  ),
                                ),
                                SizedBox(height: screenHeight * 0.025),
                                
                                // Content Card with consistent height
                                Container(
                                  width: double.infinity,
                                  constraints: BoxConstraints(
                                    minHeight: screenHeight * 0.2,
                                    maxHeight: screenHeight * 0.4,
                                  ),
                                  padding: EdgeInsets.all(screenWidth * 0.05),
                                  decoration: BoxDecoration(
                                    color: hasWarningStyle ? Colors.orange[50] : Color(AppColors.cardBackground),
                                    borderRadius: BorderRadius.circular(16),
                                    boxShadow: [
                                      BoxShadow(
                                        color: Colors.black12,
                                        blurRadius: 8,
                                        offset: Offset(0, 2),
                                      ),
                                    ],
                                  ),
                                  child: SingleChildScrollView(
                                    child: Column(
                                      crossAxisAlignment: CrossAxisAlignment.start,
                                      children: _buildContentWithBullets(content, context),
                                    ),
                                  ),
                                ),
                              ] else if (title.isNotEmpty) ...[
                                // Title for image-only slides
                                Container(
                                  width: double.infinity,
                                  padding: EdgeInsets.symmetric(horizontal: 8),
                                  child: Text(
                                    title,
                                    style: TextStyle(
                                      fontSize: screenWidth * 0.055,
                                      fontWeight: FontWeight.w600,
                                      color: Color(AppColors.textDark),
                                    ),
                                    textAlign: TextAlign.center,
                                  ),
                                ),
                              ],
                            ],
                          ),
                          
                          // Spacer to push content up when keyboard appears
                          SizedBox(height: screenHeight * 0.02),
                        ],
                      ),
                    ),
                  );
                },
              ),
            ),

            // Fixed Bottom Button Section
            Container(
              width: double.infinity,
              padding: EdgeInsets.symmetric(
                horizontal: screenWidth * 0.06,
                vertical: screenHeight * 0.02,
              ),
              decoration: BoxDecoration(
                color: Color(AppColors.cardBackground),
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
                  backgroundColor: hasWarningStyle ? Colors.orange[700] : Color(AppColors.primaryGreen),
                  foregroundColor: Color(AppColors.textWhite),
                  elevation: 4,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                  padding: EdgeInsets.symmetric(
                    horizontal: 32,
                    vertical: screenHeight * 0.02,
                  ),
                  minimumSize: Size(double.infinity, screenHeight * 0.06),
                ),
                child: Text(
                  isLastPage ? 'GET STARTED' : 'CONTINUE',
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