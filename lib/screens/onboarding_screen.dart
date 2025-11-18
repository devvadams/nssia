import 'package:flutter/material.dart';
import 'login_screen.dart';
import '../widgets/onboarding_page.dart';
import '../constants/colors.dart';

class OnboardingScreen extends StatefulWidget {
  @override
  _OnboardingScreenState createState() => _OnboardingScreenState();
}

class _OnboardingScreenState extends State<OnboardingScreen> {
  final PageController _pageController = PageController();
  int _currentPage = 0;

  final List<Map<String, dynamic>> pages = [
    {
      'title': 'Welcome to Nasarawa State\nSocial Investment Agency',
      'content': 'Our mission is to:\n\n• Tackle poverty across the state\n• Ensure equitable resource distribution\n• Support vulnerable populations\n• Improve socio-economic conditions\n• Promote grassroots development',
      'imagePath': null,
      'hasImageOnly': false,
      'hasWarningStyle': false,
    },
    {
      'title': 'Government of Nasarawa State',
      'content': '',
      'imagePath': 'assets/images/nasarawa_government.png',
      'hasImageOnly': true,
      'hasWarningStyle': false,
    },
    {
      'title': 'Social Investment Initiative',
      'content': '',
      'imagePath': 'assets/images/social_investment.png',
      'hasImageOnly': true,
      'hasWarningStyle': false,
    },
    {
      'title': 'Director General',
      'content': 'Nasarawa State Social Investment Agency',
      'imagePath': 'assets/images/director_general.png',
      'hasImageOnly': false,
      'hasWarningStyle': false,
    },
    {
      'title': 'Registration Exercise',
      'content': 'This exercise aims to:\n\n• Enumerate citizens aged 75+\n• Register elderly population\n• Verify beneficiary details\n• Cover all 13 LGAs\n• Follow Governor\'s directives',
      'imagePath': 'assets/images/aged_care.png',
      'hasImageOnly': false,
      'hasWarningStyle': false,
    },
    {
      'title': 'Secure Access Portal',
      'content': '',
      'imagePath': 'assets/images/security.png',
      'hasImageOnly': true,
      'hasWarningStyle': false,
    },
    {
      'title': 'Authorization Required',
      'content': 'Important Security Notice:\n\n• Authorized users only\n• Use approved passwords\n• Access assigned LGAs only\n• Unauthorized access prohibited\n• Compliance mandatory',
      'imagePath': null,
      'hasImageOnly': false,
      'hasWarningStyle': true,
    },
  ];

  void _nextPage() {
    if (_currentPage == pages.length - 1) {
      Navigator.pushReplacement(
        context, 
        MaterialPageRoute(builder: (_) => LoginScreen())
      );
    } else {
      _pageController.nextPage(
        duration: Duration(milliseconds: 500), 
        curve: Curves.easeInOut
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    final screenHeight = MediaQuery.of(context).size.height;
    final screenWidth = MediaQuery.of(context).size.width;

    return Scaffold(
      backgroundColor: Color(AppColors.backgroundColor),
      appBar: AppBar(
        backgroundColor: Color(AppColors.primaryGreen),
        foregroundColor: Color(AppColors.textWhite),
        elevation: 0,
        title: Text(
          'NSSIA Registration',
          style: TextStyle(
            fontWeight: FontWeight.w600,
            fontSize: screenWidth * 0.045,
          ),
        ),
        centerTitle: true,
        actions: [
          if (_currentPage < pages.length - 1)
            Padding(
              padding: EdgeInsets.only(right: 16),
              child: TextButton(
                onPressed: () {
                  Navigator.pushReplacement(
                    context, 
                    MaterialPageRoute(builder: (_) => LoginScreen())
                  );
                },
                child: Text(
                  'Skip',
                  style: TextStyle(
                    color: Color(AppColors.textWhite),
                    fontWeight: FontWeight.w500,
                    fontSize: screenWidth * 0.04,
                  ),
                ),
              ),
            ),
        ],
      ),
      body: Column(
        children: [
          // Progress Section
          Container(
            padding: EdgeInsets.symmetric(horizontal: 24, vertical: 12),
            child: Column(
              children: [
                // Progress Bar
                Container(
                  height: 6,
                  decoration: BoxDecoration(
                    color: Colors.grey[200],
                    borderRadius: BorderRadius.circular(3),
                  ),
                  child: Row(
                    children: List.generate(
                      pages.length,
                      (index) => Expanded(
                        child: AnimatedContainer(
                          duration: Duration(milliseconds: 300),
                          decoration: BoxDecoration(
                            color: _currentPage >= index 
                                ? Color(AppColors.primaryGreen) 
                                : Colors.transparent,
                            borderRadius: BorderRadius.circular(3),
                          ),
                        ),
                      ),
                    ),
                  ),
                ),
                SizedBox(height: 12),
                
                // Page Counter
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      'Step ${_currentPage + 1} of ${pages.length}',
                      style: TextStyle(
                        fontSize: screenWidth * 0.038,
                        color: Color(AppColors.textLight),
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                    Text(
                      'Nasarawa State',
                      style: TextStyle(
                        fontSize: screenWidth * 0.035,
                        color: Color(AppColors.primaryGreen),
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
          
          // Page View
          Expanded(
            child: PageView.builder(
              controller: _pageController,
              itemCount: pages.length,
              onPageChanged: (page) => setState(() => _currentPage = page),
              itemBuilder: (context, index) {
                return OnboardingPage(
                  title: pages[index]['title'],
                  content: pages[index]['content'],
                  imagePath: pages[index]['imagePath'],
                  isLastPage: index == pages.length - 1,
                  onNext: _nextPage,
                  hasImageOnly: pages[index]['hasImageOnly'],
                  hasWarningStyle: pages[index]['hasWarningStyle'],
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}