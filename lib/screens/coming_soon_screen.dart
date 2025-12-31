import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:google_fonts/google_fonts.dart';
import '../services/navigation_service.dart';


class ComingSoonScreen extends StatelessWidget {
  final String screenName;
  
  const ComingSoonScreen({super.key, required this.screenName});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Column(
          children: [
            // Navigation Bar with Back Button
            _buildNavigationBar(context),
            
            // Main Content
            Expanded(
              child: Center(
                child: Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 40),
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      // Icon
                      Container(
                        width: 100,
                        height: 100,
                        decoration: BoxDecoration(
                          color: Colors.lightBlueAccent.withValues(alpha: 0.1),
                          borderRadius: BorderRadius.circular(25),
                          border: Border.all(
                            color: Colors.lightBlueAccent.withValues(alpha: 0.3),
                            width: 2,
                          ),
                        ),
                        child: Icon(
                          _getIconForScreen(screenName),
                          color: Colors.lightBlueAccent,
                          size: 50,
                        ),
                      ).animate().fadeIn(duration: 800.ms).scale(begin: const Offset(0.5, 0.5), end: const Offset(1.0, 1.0), curve: Curves.easeOutBack),
                      
                      const SizedBox(height: 32),
                      
                      // Title
                      Text(
                        screenName,
                        style: GoogleFonts.inter(
                          color: Colors.white,
                          fontSize: 32,
                          fontWeight: FontWeight.w700,
                          letterSpacing: 1,
                        ),
                      ).animate().fadeIn(duration: 600.ms, delay: 200.ms).slideY(begin: 0.3, end: 0, curve: Curves.easeOutCubic),
                      
                      const SizedBox(height: 16),
                      
                      // Fun meme message
                      Text(
                        _getMemeMessage(screenName),
                        style: GoogleFonts.inter(
                          color: Colors.lightBlueAccent,
                          fontSize: 24,
                          fontWeight: FontWeight.w600,
                          letterSpacing: 1,
                        ),
                        textAlign: TextAlign.center,
                      ).animate().fadeIn(duration: 600.ms, delay: 400.ms).slideY(begin: 0.3, end: 0, curve: Curves.easeOutCubic),
                      
                      const SizedBox(height: 24),
                      
                      // Fun description
                      Text(
                        _getFunDescription(screenName),
                        style: GoogleFonts.inter(
                          color: Colors.grey[400],
                          fontSize: 16,
                          fontWeight: FontWeight.w400,
                          letterSpacing: 0.5,
                          height: 1.5,
                        ),
                        textAlign: TextAlign.center,
                      ).animate().fadeIn(duration: 600.ms, delay: 600.ms).slideY(begin: 0.3, end: 0, curve: Curves.easeOutCubic),
                      
                      const SizedBox(height: 40),
                      
                      // Progress indicator
                      Container(
                        width: 200,
                        height: 4,
                        decoration: BoxDecoration(
                          color: Colors.grey[800],
                          borderRadius: BorderRadius.circular(2),
                        ),
                        child: FractionallySizedBox(
                          alignment: Alignment.centerLeft,
                          widthFactor: 0.7,
                          child: Container(
                            decoration: BoxDecoration(
                              color: Colors.lightBlueAccent,
                              borderRadius: BorderRadius.circular(2),
                            ),
                          ),
                        ),
                      ).animate().fadeIn(duration: 800.ms, delay: 800.ms).scaleX(begin: 0.0, end: 1.0, curve: Curves.easeOutCubic),
                      
                      const SizedBox(height: 16),
                      
                      // Fun progress text
                      Text(
                        _getProgressText(screenName),
                        style: GoogleFonts.inter(
                          color: Colors.grey[500],
                          fontSize: 14,
                          fontWeight: FontWeight.w500,
                        ),
                      ).animate().fadeIn(duration: 600.ms, delay: 1000.ms).slideY(begin: 0.2, end: 0, curve: Curves.easeOutCubic),
                    ],
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildNavigationBar(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 16),
      child: Row(
        children: [
          GestureDetector(
            onTap: () => NavigationService.goToHome(),
            child: Container(
              width: 40,
              height: 40,
              decoration: BoxDecoration(
                color: const Color(0xFF424242),
                borderRadius: BorderRadius.circular(12),
              ),
              child: const Icon(
                Icons.arrow_back_ios,
                color: Colors.white,
                size: 20,
              ),
            ),
          ),
        ],
      ),
    ).animate().fadeIn(duration: 400.ms).slideX(begin: -0.2, end: 0);
  }

  IconData _getIconForScreen(String screenName) {
    switch (screenName.toLowerCase()) {
      case 'search':
        return Icons.search;
      case 'alerts':
        return Icons.notifications;
      case 'profile':
        return Icons.person;
      default:
        return Icons.construction;
    }
  }

  String _getMemeMessage(String screenName) {
    final memeMessages = {
      'search': [
        "Ruko zara sabar karo 🔍",
        "Dhund rahe hain... mil jayega! 🔎",
        "Search karne ka time aa raha hai! ⏰",
        "Thoda patience, feature aa raha hai! 😊"
      ],
      'alerts': [
        "Ruko zara sabar karo 🔔",
        "Alert system ban raha hai! 🚨",
        "Thoda ruk jao, notification aa raha hai! 📱",
        "Patience is key! Alerts coming soon! 🔔"
      ],
      'profile': [
        "Ruko zara sabar karo 👤",
        "Profile page ban raha hai! 🛠️",
        "Thoda wait karo, profile aa raha hai! ⏳",
        "Profile setup ho raha hai! 🎯"
      ]
    };

    final messages = memeMessages[screenName.toLowerCase()] ?? [
      "Ruko zara sabar karo 🚀",
      "Feature ban raha hai! 🛠️",
      "Thoda patience, coming soon! ⏰",
      "Development in progress! 💻"
    ];

    // Return a random message from the list
    return messages[DateTime.now().millisecond % messages.length];
  }

  String _getFunDescription(String screenName) {
    final descriptions = {
      'search': [
        "Abhi search engine ban raha hai! Google se competition dene ke liye 😄",
        "Search feature me thoda time lagega, but worth the wait! 🔍",
        "Dhundne ka feature ban raha hai... sab kuch mil jayega! 🎯",
        "Search karne ka maza aayega, bas thoda ruk jao! ⏳"
      ],
      'alerts': [
        "Alert system me coding ho rahi hai! Notification bomb ready! 💣",
        "Alerts ban rahe hain... ab tumhe koi important cheez miss nahi hogi! 📢",
        "Notification system setup ho raha hai! Stay tuned! 🔔",
        "Alert feature me thoda time lagega, but super useful hoga! 🚨"
      ],
      'profile': [
        "Profile page me personal touch add kar rahe hain! 👤",
        "Profile setup me time lagega, but awesome hoga! 🎨",
        "Profile feature ban raha hai... personalization ka maza aayega! ✨",
        "Profile page me thoda magic add kar rahe hain! 🪄"
      ]
    };

    final descList = descriptions[screenName.toLowerCase()] ?? [
      "Feature ban raha hai... thoda patience! 🚀",
      "Development in progress! Something awesome is coming! 💻",
      "Feature me thoda time lagega, but worth the wait! ⏰",
      "Coding ho rahi hai... amazing feature aa raha hai! 🛠️"
    ];

    // Return a random description from the list
    return descList[DateTime.now().second % descList.length];
  }

  String _getProgressText(String screenName) {
    final progressTexts = {
      'search': [
        "75% Complete - Search engine almost ready! 🔍",
        "80% Complete - Google se competition dene ke liye! 🚀",
        "70% Complete - Dhundne ka feature ban raha hai! 🎯",
        "85% Complete - Search karne ka maza aayega! ⏳"
      ],
      'alerts': [
        "90% Complete - Alert bomb ready to explode! 💣",
        "75% Complete - Notification system almost ready! 📢",
        "80% Complete - Alerts ban rahe hain! 🔔",
        "85% Complete - Alert feature super useful hoga! 🚨"
      ],
      'profile': [
        "70% Complete - Profile page me personal touch! 👤",
        "80% Complete - Profile setup awesome hoga! 🎨",
        "75% Complete - Personalization ka maza aayega! ✨",
        "85% Complete - Profile page me magic add kar rahe hain! 🪄"
      ]
    };

    final progressList = progressTexts[screenName.toLowerCase()] ?? [
      "70% Complete - Feature almost ready! 🚀",
      "80% Complete - Something awesome is coming! 💻",
      "75% Complete - Worth the wait! ⏰",
      "85% Complete - Amazing feature aa raha hai! 🛠️"
    ];

    // Return a random progress text from the list
    return progressList[DateTime.now().minute % progressList.length];
  }




}
