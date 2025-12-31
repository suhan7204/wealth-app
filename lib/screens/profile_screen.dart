import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:google_fonts/google_fonts.dart';
import '../services/auth_service.dart';
import '../services/navigation_service.dart';

class ProfileScreen extends StatefulWidget {
  final VoidCallback? onLogout;
  
  const ProfileScreen({super.key, this.onLogout});

  @override
  State<ProfileScreen> createState() => _ProfileScreenState();
}

class _ProfileScreenState extends State<ProfileScreen> {
  final String _userEmail = "suhan@hbits.co";
  final String _userName = "Suhan";

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF0A0A0A),
      body: SafeArea(
        child: SingleChildScrollView(
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 20),
            child: Column(
              children: [
                const SizedBox(height: 20),
                
                // Header
                _buildHeader(),
                
                const SizedBox(height: 30),
                
                // Profile Info Card
                _buildProfileCard(),
                
                const SizedBox(height: 30),
                
                // Menu Options
                _buildMenuOptions(),
                
                const SizedBox(height: 30),
                
                // Logout Button
                _buildLogoutButton(),
                
                const SizedBox(height: 40),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildHeader() {
    return Row(
      children: [
        Text(
          "Profile",
          style: GoogleFonts.inter(
            color: Colors.white,
            fontSize: 28,
            fontWeight: FontWeight.w700,
          ),
        ),
        const Spacer(),
        GestureDetector(
          onTap: () {
            // Show settings or edit profile
            _showEditProfileDialog();
          },
          child: Container(
            width: 40,
            height: 40,
            decoration: BoxDecoration(
              color: const Color(0xFF424242),
              borderRadius: BorderRadius.circular(12),
            ),
            child: const Icon(
              Icons.settings,
              color: Colors.white,
              size: 20,
            ),
          ),
        ),
      ],
    ).animate().fadeIn(duration: 400.ms).slideX(begin: -0.2, end: 0);
  }

  Widget _buildProfileCard() {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(24),
      decoration: BoxDecoration(
        color: const Color(0xFF1A1A1A),
        borderRadius: BorderRadius.circular(20),
        border: Border.all(
          color: Colors.lightBlueAccent.withValues(alpha: 0.2),
          width: 1,
        ),
      ),
      child: Column(
        children: [
          // Profile Avatar
          Container(
            width: 80,
            height: 80,
            decoration: BoxDecoration(
              color: Colors.lightBlueAccent,
              shape: BoxShape.circle,
            ),
            child: Center(
              child: Text(
                _userName[0].toUpperCase(),
                style: GoogleFonts.inter(
                  color: Colors.white,
                  fontSize: 32,
                  fontWeight: FontWeight.w700,
                ),
              ),
            ),
          ).animate().fadeIn(duration: 600.ms).scale(
            begin: const Offset(0.7, 0.7),
            end: const Offset(1.0, 1.0),
            curve: Curves.easeOutBack,
          ),
          
          const SizedBox(height: 16),
          
          // User Name
          Text(
            _userName,
            style: GoogleFonts.inter(
              color: Colors.white,
              fontSize: 24,
              fontWeight: FontWeight.w700,
            ),
          ).animate().fadeIn(duration: 600.ms, delay: 200.ms).slideY(
            begin: 0.3,
            end: 0,
            curve: Curves.easeOutCubic,
          ),
          
          const SizedBox(height: 8),
          
          // User Email
          Text(
            _userEmail,
            style: GoogleFonts.inter(
              color: Colors.grey[400],
              fontSize: 16,
              fontWeight: FontWeight.w400,
            ),
          ).animate().fadeIn(duration: 600.ms, delay: 400.ms).slideY(
            begin: 0.3,
            end: 0,
            curve: Curves.easeOutCubic,
          ),
          
          const SizedBox(height: 20),
          
          // Status Badge
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
            decoration: BoxDecoration(
              color: Colors.green.withValues(alpha: 0.2),
              borderRadius: BorderRadius.circular(20),
              border: Border.all(
                color: Colors.green.withValues(alpha: 0.5),
                width: 1,
              ),
            ),
            child: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                Container(
                  width: 8,
                  height: 8,
                  decoration: const BoxDecoration(
                    color: Colors.green,
                    shape: BoxShape.circle,
                  ),
                ),
                const SizedBox(width: 6),
                Text(
                  "Active",
                  style: GoogleFonts.inter(
                    color: Colors.green,
                    fontSize: 12,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ],
            ),
          ).animate().fadeIn(duration: 600.ms, delay: 600.ms).scale(
            begin: const Offset(0.8, 0.8),
            end: const Offset(1.0, 1.0),
            curve: Curves.easeOutBack,
          ),
        ],
      ),
    ).animate().fadeIn(duration: 600.ms).slideY(
      begin: 0.3,
      end: 0,
      curve: Curves.easeOutCubic,
    );
  }

  Widget _buildMenuOptions() {
    final menuItems = [
      MenuItem(
        icon: Icons.person_outline,
        title: "Personal Information",
        subtitle: "Update your personal details",
        onTap: () => _showComingSoon("Personal Information"),
      ),
      MenuItem(
        icon: Icons.security,
        title: "Security",
        subtitle: "Password, 2FA, and security settings",
        onTap: () => _showComingSoon("Security"),
      ),
      MenuItem(
        icon: Icons.notifications_outlined,
        title: "Notifications",
        subtitle: "Manage your notification preferences",
        onTap: () => _showComingSoon("Notifications"),
      ),
      MenuItem(
        icon: Icons.privacy_tip_outlined,
        title: "Privacy",
        subtitle: "Control your privacy settings",
        onTap: () => _showComingSoon("Privacy"),
      ),
      MenuItem(
        icon: Icons.help_outline,
        title: "Help & Support",
        subtitle: "Get help and contact support",
        onTap: () => _showComingSoon("Help & Support"),
      ),
      MenuItem(
        icon: Icons.info_outline,
        title: "About",
        subtitle: "App version and information",
        onTap: () => _showAboutDialog(),
      ),
    ];

    return Column(
      children: menuItems.asMap().entries.map((entry) {
        final index = entry.key;
        final item = entry.value;
        return _buildMenuItem(item, index);
      }).toList(),
    ).animate().fadeIn(duration: 600.ms, delay: 200.ms).slideY(
      begin: 0.3,
      end: 0,
      curve: Curves.easeOutCubic,
    );
  }

  Widget _buildMenuItem(MenuItem item, int index) {
    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      child: Material(
        color: Colors.transparent,
        child: InkWell(
          onTap: item.onTap,
          borderRadius: BorderRadius.circular(12),
          child: Container(
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              color: const Color(0xFF1A1A1A),
              borderRadius: BorderRadius.circular(12),
              border: Border.all(
                color: Colors.grey.withValues(alpha: 0.1),
                width: 1,
              ),
            ),
            child: Row(
              children: [
                Container(
                  width: 40,
                  height: 40,
                  decoration: BoxDecoration(
                    color: Colors.lightBlueAccent.withValues(alpha: 0.1),
                    borderRadius: BorderRadius.circular(10),
                  ),
                  child: Icon(
                    item.icon,
                    color: Colors.lightBlueAccent,
                    size: 20,
                  ),
                ),
                const SizedBox(width: 16),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        item.title,
                        style: GoogleFonts.inter(
                          color: Colors.white,
                          fontSize: 16,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                      const SizedBox(height: 2),
                      Text(
                        item.subtitle,
                        style: GoogleFonts.inter(
                          color: Colors.grey[400],
                          fontSize: 12,
                          fontWeight: FontWeight.w400,
                        ),
                      ),
                    ],
                  ),
                ),
                Icon(
                  Icons.arrow_forward_ios,
                  color: Colors.grey[400],
                  size: 16,
                ),
              ],
            ),
          ),
        ),
      ),
    ).animate().fadeIn(
      duration: 400.ms,
      delay: (200 + index * 100).ms,
    ).slideX(
      begin: -0.2,
      end: 0,
      curve: Curves.easeOutCubic,
    );
  }

  Widget _buildLogoutButton() {
    return SizedBox(
      width: double.infinity,
      child: ElevatedButton(
        onPressed: _handleLogout,
        style: ElevatedButton.styleFrom(
          backgroundColor: Colors.red.withValues(alpha: 0.1),
          foregroundColor: Colors.red,
          padding: const EdgeInsets.symmetric(vertical: 16),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(12),
            side: BorderSide(
              color: Colors.red.withValues(alpha: 0.3),
              width: 1,
            ),
          ),
          elevation: 0,
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Icon(Icons.logout, size: 20),
            const SizedBox(width: 8),
            Text(
              "Logout",
              style: GoogleFonts.inter(
                fontSize: 16,
                fontWeight: FontWeight.w600,
              ),
            ),
          ],
        ),
      ),
    ).animate().fadeIn(duration: 600.ms, delay: 800.ms).slideY(
      begin: 0.3,
      end: 0,
      curve: Curves.easeOutCubic,
    );
  }

  void _handleLogout() {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        backgroundColor: const Color(0xFF1A1A1A),
        title: Text(
          "Logout",
          style: GoogleFonts.inter(
            color: Colors.white,
            fontWeight: FontWeight.w600,
          ),
        ),
        content: Text(
          "Are you sure you want to logout?",
          style: GoogleFonts.inter(
            color: const Color(0xFFE0E0E0),
          ),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: Text(
              "Cancel",
              style: GoogleFonts.inter(
                color: Colors.grey[400],
              ),
            ),
          ),
          TextButton(
            onPressed: () {
              Navigator.pop(context); // Close dialog
              AuthService.setLoggedIn(false);
              // Use navigation service to handle logout
              NavigationService.logout();
            },
            child: Text(
              "Logout",
              style: GoogleFonts.inter(
                color: Colors.red,
                fontWeight: FontWeight.w600,
              ),
            ),
          ),
        ],
      ),
    );
  }

  void _showEditProfileDialog() {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        backgroundColor: const Color(0xFF1A1A1A),
        title: Text(
          "Edit Profile",
          style: GoogleFonts.inter(
            color: Colors.white,
            fontWeight: FontWeight.w600,
          ),
        ),
        content: Text(
          "This feature will be available soon!",
          style: GoogleFonts.inter(
            color: const Color(0xFFE0E0E0),
          ),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: Text(
              "OK",
              style: GoogleFonts.inter(
                color: Colors.lightBlueAccent,
              ),
            ),
          ),
        ],
      ),
    );
  }

  void _showComingSoon(String feature) {
    final memeMessages = {
      'Personal Information': [
        "Personal Information - Ruko zara sabar karo! 👤",
        "Personal Info - Thoda wait karo, personal touch add kar rahe hain! 🎨",
        "Personal Details - Profile me personalization ka maza aayega! ✨"
      ],
      'Security': [
        "Security - Security system ban raha hai! 🔒",
        "Security Settings - Password protection me thoda time lagega! 🛡️",
        "Security - Security feature super secure hoga! 🔐"
      ],
      'Notifications': [
        "Notifications - Notification bomb ready! 💣",
        "Notification Settings - Alert system setup ho raha hai! 🔔",
        "Notifications - Notification ka maza aayega! 📱"
      ],
      'Privacy': [
        "Privacy - Privacy settings me thoda time lagega! 🔒",
        "Privacy Controls - Personal data protection ban raha hai! 🛡️",
        "Privacy - Privacy feature super private hoga! 🤫"
      ],
      'Help & Support': [
        "Help & Support - Support system ban raha hai! 🆘",
        "Help Center - Customer support ready ho raha hai! 💬",
        "Help & Support - Help feature super helpful hoga! 🤝"
      ]
    };

    final messages = memeMessages[feature] ?? [
      "$feature - Ruko zara sabar karo! 🚀",
      "$feature - Feature ban raha hai! 🛠️",
      "$feature - Thoda patience, coming soon! ⏰"
    ];

    final randomMessage = messages[DateTime.now().millisecond % messages.length];

    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(
          randomMessage,
          style: GoogleFonts.inter(
            color: Colors.white,
            fontSize: 14,
            fontWeight: FontWeight.w500,
          ),
        ),
        backgroundColor: Colors.lightBlueAccent,
        behavior: SnackBarBehavior.floating,
        margin: const EdgeInsets.all(16),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(12),
        ),
        elevation: 8,
        duration: const Duration(seconds: 3),
      ),
    );
  }

  void _showAboutDialog() {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        backgroundColor: const Color(0xFF1A1A1A),
        title: Text(
          "About HexaWealth",
          style: GoogleFonts.inter(
            color: Colors.white,
            fontWeight: FontWeight.w600,
          ),
        ),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              "Version 1.0.0",
              style: GoogleFonts.inter(
                color: Colors.lightBlueAccent,
                fontSize: 16,
                fontWeight: FontWeight.w600,
              ),
            ),
            const SizedBox(height: 8),
            Text(
              "Track and monitor all your investments at one place. Built with Flutter for a seamless experience.",
              style: GoogleFonts.inter(
                color: const Color(0xFFE0E0E0),
                fontSize: 14,
              ),
            ),
          ],
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: Text(
              "Close",
              style: GoogleFonts.inter(
                color: Colors.lightBlueAccent,
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class MenuItem {
  final IconData icon;
  final String title;
  final String subtitle;
  final VoidCallback onTap;

  MenuItem({
    required this.icon,
    required this.title,
    required this.subtitle,
    required this.onTap,
  });
}
