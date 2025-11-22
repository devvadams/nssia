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

  // LGA to URL mapping
  final Map<String, String> _lgaUrls = {
    'Akwanga': 'https://forms.gle/LMZtFT2v7VejNnv26',
    'Awe': 'https://forms.gle/THGH7Uq7YEKcYJBt9',
    'Doma': 'https://forms.gle/uuJXKZAFv967n9fw5',
    'Karu': 'https://forms.gle/TJrAL6Njw4HZeW7G6',
    'Keana': 'https://forms.gle/ouwuFhXLdJooRSnA9',
    'Keffi': 'https://forms.gle/S2Ym4ovZoDnjUC3aA',
    'Kokona': 'https://forms.gle/539S5wszynLykvdY6',
    'Lafia': 'https://docs.google.com/forms/d/e/1FAIpQLSc_-ploCDfKFO-F3Cd0z7D20GCl0yMrVsrjL2wEArGRwFjaMw/viewform',
    'Nasarawa': 'https://docs.google.com/forms/d/e/1FAIpQLScqdw03fI3uLcudq_P4HNHTgFDgsE15UYzGQ6JcOalClXmiww/viewform',
    'Nasarawa Egon': 'https://forms.gle/3gkTS5bpLRhR63vj7',
    'Obi': 'https://forms.gle/GTgNt3gwUtCcap557',
    'Toto': 'https://forms.gle/Aj8MoJYkEB6KoJa5A',
    'Wamba': 'https://forms.gle/AL1WgNs6fT9mtjuV8',
  };

  final List<String> _lgas = [
    'Akwanga', 'Awe', 'Doma', 'Karu', 'Keana',
    'Keffi', 'Kokona', 'Lafia', 'Nasarawa', 'Nasarawa Egon',
    'Obi', 'Toto', 'Wamba'
  ];

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      _showWelcomeDialog();
    });
  }

  void _showWelcomeDialog() {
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
          child: LayoutBuilder(
            builder: (context, constraints) {
              return SingleChildScrollView(
                child: ConstrainedBox(
                  constraints: BoxConstraints(
                    minHeight: constraints.maxHeight,
                  ),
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

                        // LGA Dropdown Card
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

                        // Flexible spacer that adapts to content
                        SizedBox(height: screenHeight * 0.04),

                        // Important Notice Card - Always at bottom
                        Container(
                          width: double.infinity,
                          margin: EdgeInsets.only(top: screenHeight * 0.02),
                          child: Card(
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
                        ),

                        // Bottom padding for better spacing
                        SizedBox(height: screenHeight * 0.02),
                      ],
                    ),
                  ),
                ),
              );
            },
          ),
        ),
      ),
    );
  }
}