import 'package:flutter/material.dart';
import '../constants/colors.dart';
import 'data_entry_screen.dart';
import 'login_screen.dart';

class DashboardScreen extends StatefulWidget {
  @override
  _DashboardScreenState createState() => _DashboardScreenState();
}

class _DashboardScreenState extends State<DashboardScreen> {
  String? _selectedLGA;
  bool _showLogoutDialog = false;

  // LGA to URL mapping
  final Map<String, String> _lgaUrls = {
    'Akwanga': 'https://docs.google.com/forms/d/e/AKWANGA_FORM_ID/viewform',
    'Awe': 'https://docs.google.com/forms/d/e/AWE_FORM_ID/viewform',
    'Doma': 'https://docs.google.com/forms/d/e/DOMA_FORM_ID/viewform',
    'Karu': 'https://docs.google.com/forms/d/e/KARU_FORM_ID/viewform',
    'Keana': 'https://docs.google.com/forms/d/e/KEANA_FORM_ID/viewform',
    'Keffi': 'https://docs.google.com/forms/d/e/KEFFI_FORM_ID/viewform',
    'Kokona': 'https://docs.google.com/forms/d/e/KOKONA_FORM_ID/viewform',
    'Lafia': 'https://docs.google.com/forms/d/e/LAFIA_FORM_ID/viewform',
    'Nasarawa': 'https://docs.google.com/forms/d/e/NASARAWA_FORM_ID/viewform',
    'Nasarawa Egon': 'https://docs.google.com/forms/d/e/NASARAWA_EGON_FORM_ID/viewform',
    'Obi': 'https://docs.google.com/forms/d/e/OBI_FORM_ID/viewform',
    'Toto': 'https://docs.google.com/forms/d/e/TOTO_FORM_ID/viewform',
    'Wamba': 'https://docs.google.com/forms/d/e/WAMBA_FORM_ID/viewform',
  };

  final List<String> _lgas = [
    'Akwanga', 'Awe', 'Doma', 'Karu', 'Keana',
    'Keffi', 'Kokona', 'Lafia', 'Nasarawa', 'Nasarawa Egon',
    'Obi', 'Toto', 'Wamba'
  ];

  @override
  void initState() {
    super.initState();
    _showWelcomeDialog();
  }

  void _showWelcomeDialog() {
    WidgetsBinding.instance.addPostFrameCallback((_) {
      showDialog(
        context: context,
        barrierDismissible: false,
        builder: (BuildContext context) {
          return AlertDialog(
            title: Text(
              'Important Notice',
              style: TextStyle(
                color: Color(AppColors.primaryGreen),
                fontWeight: FontWeight.bold,
              ),
            ),
            content: SingleChildScrollView(
              child: Text(
                'Note: Only click on your assigned Local Government as no name registered other than the local Government assigned will be considered please.',
                style: TextStyle(
                  fontSize: 16,
                  height: 1.5,
                ),
              ),
            ),
            actions: [
              TextButton(
                onPressed: () {
                  Navigator.of(context).pop();
                },
                child: Text(
                  'I UNDERSTAND',
                  style: TextStyle(
                    color: Color(AppColors.primaryGreen),
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ),
            ],
          );
        },
      );
    });
  }

  Future<bool> _onWillPop() async {
    final shouldLogout = await showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: Text('Confirm Logout'),
        content: Text('Are you sure you want to logout?'),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(context).pop(false),
            child: Text('NO', style: TextStyle(color: Color(AppColors.textLight))),
          ),
          TextButton(
            onPressed: () => Navigator.of(context).pop(true),
            child: Text('YES', style: TextStyle(color: Color(AppColors.primaryGreen))),
          ),
        ],
      ),
    );
    
    if (shouldLogout == true) {
      Navigator.pushReplacement(
        context,
        MaterialPageRoute(builder: (_) => LoginScreen()),
      );
    }
    return false;
  }

  void _logout() async {
    final shouldLogout = await showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: Text('Confirm Logout'),
        content: Text('Are you sure you want to logout from your session?'),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(context).pop(false),
            child: Text('CANCEL', style: TextStyle(color: Color(AppColors.textLight))),
          ),
          TextButton(
            onPressed: () => Navigator.of(context).pop(true),
            child: Text('LOGOUT', style: TextStyle(color: Color(AppColors.errorRed))),
          ),
        ],
      ),
    );
    
    if (shouldLogout == true) {
      Navigator.pushReplacement(
        context,
        MaterialPageRoute(builder: (_) => LoginScreen()),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    final screenHeight = MediaQuery.of(context).size.height;
    final screenWidth = MediaQuery.of(context).size.width;

    return WillPopScope(
      onWillPop: _onWillPop,
      child: Scaffold(
        backgroundColor: Color(AppColors.backgroundColor),
        appBar: AppBar(
          backgroundColor: Color(AppColors.primaryGreen),
          foregroundColor: Color(AppColors.textWhite),
          elevation: 4,
          title: Text(
            'NSSIA Dashboard',
            style: TextStyle(
              fontWeight: FontWeight.w600,
              fontSize: screenWidth * 0.045,
            ),
          ),
          centerTitle: true,
          actions: [
            PopupMenuButton<String>(
              icon: Icon(Icons.more_vert, color: Color(AppColors.textWhite)),
              onSelected: (value) {
                if (value == 'logout') {
                  _logout();
                }
              },
              itemBuilder: (BuildContext context) {
                return [
                  PopupMenuItem<String>(
                    value: 'logout',
                    child: Row(
                      children: [
                        Icon(Icons.logout, color: Color(AppColors.errorRed)),
                        SizedBox(width: 8),
                        Text('Logout'),
                      ],
                    ),
                  ),
                ];
              },
            ),
          ],
        ),
        body: SafeArea(
          child: Padding(
            padding: EdgeInsets.all(screenWidth * 0.05),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // Welcome Section
                Card(
                  elevation: 2,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: Padding(
                    padding: EdgeInsets.all(screenWidth * 0.04),
                    child: Row(
                      children: [
                        Icon(
                          Icons.account_circle,
                          size: screenWidth * 0.1,
                          color: Color(AppColors.primaryGreen),
                        ),
                        SizedBox(width: screenWidth * 0.04),
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                'Welcome Back!',
                                style: TextStyle(
                                  fontSize: screenWidth * 0.05,
                                  fontWeight: FontWeight.bold,
                                  color: Color(AppColors.textDark),
                                ),
                              ),
                              SizedBox(height: 4),
                              Text(
                                'Ready to start data collection',
                                style: TextStyle(
                                  fontSize: screenWidth * 0.035,
                                  color: Color(AppColors.textLight),
                                ),
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
                SizedBox(height: screenHeight * 0.03),

                // LGA Selection Section
                Text(
                  'Select Your Assigned LGA',
                  style: TextStyle(
                    fontSize: screenWidth * 0.05,
                    fontWeight: FontWeight.w600,
                    color: Color(AppColors.textDark),
                  ),
                ),
                SizedBox(height: screenHeight * 0.01),
                Text(
                  'Choose only the LGA assigned to you',
                  style: TextStyle(
                    fontSize: screenWidth * 0.035,
                    color: Color(AppColors.textLight),
                  ),
                ),
                SizedBox(height: screenHeight * 0.03),

                // LGA Dropdown
                Card(
                  elevation: 2,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: Padding(
                    padding: EdgeInsets.all(screenWidth * 0.04),
                    child: Column(
                      children: [
                        DropdownButtonFormField<String>(
                          value: _selectedLGA,
                          items: _lgas.map((lga) => DropdownMenuItem(
                            value: lga,
                            child: Text(
                              lga,
                              style: TextStyle(
                                fontSize: screenWidth * 0.04,
                                color: Color(AppColors.textDark),
                              ),
                            ),
                          )).toList(),
                          onChanged: (value) => setState(() => _selectedLGA = value),
                          decoration: InputDecoration(
                            labelText: 'Local Government Area',
                            border: OutlineInputBorder(
                              borderRadius: BorderRadius.circular(8),
                            ),
                            focusedBorder: OutlineInputBorder(
                              borderRadius: BorderRadius.circular(8),
                              borderSide: BorderSide(color: Color(AppColors.primaryGreen)),
                            ),
                            contentPadding: EdgeInsets.symmetric(
                              horizontal: screenWidth * 0.04,
                              vertical: screenHeight * 0.02,
                            ),
                          ),
                          icon: Icon(Icons.arrow_drop_down, color: Color(AppColors.primaryGreen)),
                        ),
                        SizedBox(height: screenHeight * 0.03),

                        // Start Registration Button
                        SizedBox(
                          width: double.infinity,
                          height: screenHeight * 0.065,
                          child: ElevatedButton(
                            onPressed: _selectedLGA == null ? null : () {
                              Navigator.push(
                                context,
                                MaterialPageRoute(
                                  builder: (_) => DataEntryScreen(
                                    selectedLGA: _selectedLGA!,
                                    formUrl: _lgaUrls[_selectedLGA]!,
                                  ),
                                ),
                              );
                            },
                            style: ElevatedButton.styleFrom(
                              backgroundColor: _selectedLGA == null 
                                  ? Colors.grey 
                                  : Color(AppColors.primaryGreen),
                              foregroundColor: Color(AppColors.textWhite),
                              elevation: 4,
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(12),
                              ),
                            ),
                            child: Text(
                              'START REGISTRATION',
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

                Spacer(),

                // Important Notice
                Card(
                  elevation: 2,
                  color: Color(0xFFFFF8E1),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: Padding(
                    padding: EdgeInsets.all(screenWidth * 0.04),
                    child: Row(
                      children: [
                        Icon(
                          Icons.warning_amber_rounded,
                          color: Colors.orange[800],
                          size: screenWidth * 0.06,
                        ),
                        SizedBox(width: screenWidth * 0.03),
                        Expanded(
                          child: Text(
                            'Only access your assigned LGA. Unauthorized access is prohibited.',
                            style: TextStyle(
                              fontSize: screenWidth * 0.033,
                              color: Colors.orange[800],
                              fontWeight: FontWeight.w500,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}