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

  final List<Map<String, String>> pages = [
    {
      'title': 'Welcome to Nasarawa State Social Investment Agency',
      'content': 'The Agency whose clear and concise mission statement is to:\n\n• Tackle poverty in the State\n• Ensure equitable distribution of resources to vulnerable population\n• Improve socio-economic condition of the populace'
    },
    {
      'title': 'Registration Exercise',
      'content': 'This exercise is to enumerate, register and verify aged persons from 75 years and above across the 13 Local Government areas of the State as assigned by the Governor.'
    },
    {
      'title': 'Authorized Access Only',
      'content': 'Only authorised Users will have access to the link for registration using the approved password as required therein.\n\nNote: Only click on your assigned Local Government as no name registered other than the local Government assigned will be considered please.'
    },
    {
      'title': 'Login Required',
      'content': 'Director General,\nNasarawa State Social Investment Agency\n\nPlease enter your password to continue.'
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
        duration: Duration(milliseconds: 400), 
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
        foregroundColor:Color(AppColors.textWhite),
        elevation: 0,
        title: Text(
          'NSSIA',
          style: TextStyle(
            fontWeight: FontWeight.bold,
            fontSize: screenWidth * 0.05,
          ),
        ),
        centerTitle: true,
      ),
      body: Column(
        children: [
          // Progress Indicator at Top
          Container(
            height: 4,
            margin: EdgeInsets.symmetric(horizontal: 24),
            child: Row(
              children: List.generate(
                pages.length,
                (index) => Expanded(
                  child: Container(
                    margin: EdgeInsets.symmetric(horizontal: 2),
                    decoration: BoxDecoration(
                      color: _currentPage >= index 
                          ? Color(AppColors.primaryGreen) 
                          : Colors.grey[300],
                      borderRadius: BorderRadius.circular(2),
                    ),
                  ),
                ),
              ),
            ),
          ),
          
          SizedBox(height: 16),
          
          // Page Counter
          Padding(
            padding: EdgeInsets.symmetric(horizontal: 24),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  'Step ${_currentPage + 1} of ${pages.length}',
                  style: TextStyle(
                    fontSize: screenWidth * 0.04,
                    color: Color(AppColors.textLight),
                    fontWeight: FontWeight.w500,
                  ),
                ),
                if (_currentPage < pages.length - 1)
                  TextButton(
                    onPressed: () {
                      Navigator.pushReplacement(
                        context, 
                        MaterialPageRoute(builder: (_) => LoginScreen())
                      );
                    },
                    child: Text(
                      'Skip',
                      style: TextStyle(
                        color: Color( AppColors.primaryGreen),
                        fontWeight: FontWeight.w500,
                      ),
                    ),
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
                  title: pages[index]['title']!,
                  content: pages[index]['content']!,
                  isLastPage: index == pages.length - 1,
                  onNext: _nextPage,
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}