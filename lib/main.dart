import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:curved_navigation_bar/curved_navigation_bar.dart';
import 'screens/onboarding_screen.dart';
import 'screens/otp_screen.dart';
import 'screens/pan_input_screen.dart';
import 'screens/no_funds_found_screen.dart';
import 'screens/login_screen.dart';
import 'screens/profile_screen.dart';
import 'screens/charts_screen.dart';
import 'screens/portfolio_screen.dart';
import 'services/navigation_service.dart';
import 'services/auth_service.dart';

void main() {
  runApp(const HexaWealth());
}

class HexaWealth extends StatelessWidget {
  const HexaWealth({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'HexaWealth',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        primarySwatch: Colors.blue,
        brightness: Brightness.dark,
        scaffoldBackgroundColor: const Color(0xFF0A0A0A),
        textTheme: GoogleFonts.interTextTheme(ThemeData.dark().textTheme),
        useMaterial3: true,
      ),
      home: const MainAppScreen(),
    );
  }
}

class MainAppScreen extends StatefulWidget {
  const MainAppScreen({super.key});

  @override
  State<MainAppScreen> createState() => _MainAppScreenState();
}

class _MainAppScreenState extends State<MainAppScreen> {
  int _currentIndex = 0;
  final PageController _pageController = PageController();
  
  // Track the current screen for proper navigation
  Widget _currentScreen = const OnboardingScreen();
  
  // Track the intended destination for post-login navigation
  int? _intendedDestination;

  @override
  void initState() {
    super.initState();
    // Set up navigation callbacks
    NavigationService.setNavigationCallbacks(
      navigateToOtp: navigateToOtp,
      navigateToPan: navigateToPan,
      navigateToNoFunds: navigateToNoFunds,
      navigateToHome: () {
        setState(() {
          _currentIndex = 0;
          _currentScreen = const OnboardingScreen();
        });
      },
      handleLogout: _handleLogout,
    );
  }

  void _onNavigationTap(int index) {
    setState(() {
      _currentIndex = index;
    });
    
    // Handle navigation based on index
    switch (index) {
      case 0:
        // Home - show onboarding screen (no login required)
        setState(() {
          _currentScreen = const OnboardingScreen();
          _intendedDestination = null; // Clear intended destination
        });
        break;
      case 1:
        // Charts/Analytics - requires login
        if (AuthService.isLoggedIn) {
          setState(() {
            _currentScreen = const ChartsScreen();
            _intendedDestination = null; // Clear intended destination
          });
        } else {
          _intendedDestination = index; // Store intended destination
          _navigateToLogin();
        }
        break;
      case 2:
        // Portfolio - requires login
        if (AuthService.isLoggedIn) {
          setState(() {
            _currentScreen = const PortfolioScreen();
            _intendedDestination = null; // Clear intended destination
          });
        } else {
          _intendedDestination = index; // Store intended destination
          _navigateToLogin();
        }
        break;
      case 3:
        // Profile - requires login
        if (AuthService.isLoggedIn) {
          setState(() {
            _currentScreen = ProfileScreen(onLogout: _handleLogout);
            _intendedDestination = null; // Clear intended destination
          });
        } else {
          _intendedDestination = index; // Store intended destination
          _navigateToLogin();
        }
        break;
    }
  }

  void _navigateToLogin() {
    // Get the destination name for display
    String? destinationName;
    if (_intendedDestination != null) {
      switch (_intendedDestination!) {
        case 1:
          destinationName = "Analytics";
          break;
        case 2:
          destinationName = "Portfolio";
          break;
        case 3:
          destinationName = "Profile";
          break;
      }
    }
    
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) => LoginScreen(intendedDestination: destinationName),
      ),
    ).then((_) {
      // After returning from login, check if user is now logged in
      if (AuthService.isLoggedIn) {
        // Navigate to the intended destination if there was one
        if (_intendedDestination != null) {
          _navigateToIntendedDestination(_intendedDestination!);
        } else {
          // Just refresh the current screen
          setState(() {});
        }
      } else {
        // User didn't log in, just refresh
        setState(() {});
      }
    });
  }

  void _navigateToIntendedDestination(int destinationIndex) {
    setState(() {
      _currentIndex = destinationIndex;
      _intendedDestination = null; // Clear the intended destination
    });
    
    // Navigate to the intended destination
    switch (destinationIndex) {
      case 1:
        setState(() {
          _currentScreen = const ChartsScreen();
        });
        break;
      case 2:
        setState(() {
          _currentScreen = const PortfolioScreen();
        });
        break;
      case 3:
        setState(() {
          _currentScreen = ProfileScreen(onLogout: _handleLogout);
        });
        break;
    }
  }

  void _handleLogout() {
    setState(() {
      AuthService.setLoggedIn(false);
      _currentIndex = 0;
      _currentScreen = const OnboardingScreen();
      _intendedDestination = null; // Clear intended destination on logout
    });
  }

  // Method to navigate to OTP screen (called from onboarding)
  void navigateToOtp() {
    setState(() {
      _currentScreen = const OtpScreen();
    });
  }

  // Method to navigate to PAN screen (called from OTP)
  void navigateToPan() {
    setState(() {
      _currentScreen = const PanInputScreen();
    });
  }

  // Method to navigate to No Funds screen (called from PAN)
  void navigateToNoFunds() {
    setState(() {
      _currentScreen = const NoFundsFoundScreen();
    });
  }

  @override
  void dispose() {
    _pageController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: AnimatedSwitcher(
        duration: const Duration(milliseconds: 300),
        child: _currentScreen,
      ),
      bottomNavigationBar: CurvedNavigationBar(
        index: _currentIndex,
        color: const Color(0xFF1A1A1A),
        buttonBackgroundColor: Colors.lightBlueAccent,
        backgroundColor: Colors.transparent,
        items: [
          Icon(Icons.home, size: 30, color: Colors.white),
          Icon(Icons.analytics, size: 30, color: Colors.white),
          Icon(Icons.account_balance_wallet, size: 30, color: Colors.white),
          Icon(Icons.person, size: 30, color: Colors.white),
        ],
        onTap: _onNavigationTap,
      ),
    );
  }
}
