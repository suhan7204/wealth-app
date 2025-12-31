import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:flutter_svg/flutter_svg.dart';
import '../services/navigation_service.dart';

class OnboardingScreen extends StatefulWidget {
  const OnboardingScreen({super.key});

  @override
  State<OnboardingScreen> createState() => _OnboardingScreenState();
}

class _OnboardingScreenState extends State<OnboardingScreen> {
  final TextEditingController _phoneController = TextEditingController();
  final GlobalKey<FormState> _formKey = GlobalKey<FormState>();
  bool _isPhoneValid = false;

  @override
  void initState() {
    super.initState();
    // Listen to phone number changes for real-time validation
    _phoneController.addListener(_validatePhone);
  }

  @override
  void dispose() {
    _phoneController.dispose();
    super.dispose();
  }

  // Phone number validation function
  void _validatePhone() {
    final phone = _phoneController.text;
    setState(() {
      _isPhoneValid = phone.length == 10;
    });
  }

  // Form validation function
  String? _validatePhoneField(String? value) {
    if (value == null || value.isEmpty) {
      return 'Please enter a phone number';
    }

    if (value.length != 10) {
      return 'Phone number must be 10 digits';
    }

    if (!value.startsWith('6') &&
        !value.startsWith('7') &&
        !value.startsWith('8') &&
        !value.startsWith('9')) {
      return 'Phone number must start with 6, 7, 8, or 9';
    }

    return null; // No error
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Column(
          children: [
            // Main scrollable content
            Expanded(
              child: SingleChildScrollView(
                physics: const BouncingScrollPhysics(),
                child: Column(
                  children: [
                    // App Branding
                    _buildAppBranding(),

                    // Holdings Summary Card
                    Image.asset('assets/holdings.png')
                        .animate()
                        .fadeIn(duration: 800.ms, delay: 200.ms)
                        .scale(
                          begin: const Offset(0.8, 0.8),
                          end: const Offset(1.0, 1.0),
                          curve: Curves.easeOutCubic,
                        )
                        .slideY(begin: 0.3, end: 0, curve: Curves.easeOutCubic),

                    // Call to Action Section
                    _buildCallToAction(),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  // ===== APP BRANDING SECTION =====
  Widget _buildAppBranding() {
    return Container(
          padding: const EdgeInsets.symmetric(vertical: 32),
          child: Column(
            children: [
              // Main brand text with typing animation
              _buildTypingText(),

              // Clean divider line
              const SizedBox(height: 16),
              Container(
                    width: 60,
                    height: 3,
                    decoration: BoxDecoration(
                      color: Colors.lightBlueAccent,
                      borderRadius: BorderRadius.circular(2),
                    ),
                  )
                  .animate()
                  .fadeIn(duration: 800.ms, delay: 1500.ms)
                  .scaleX(begin: 0.0, end: 1.0, curve: Curves.easeOutCubic),

              // Simple tagline
              const SizedBox(height: 12),
              Text(
                    "Investment made easier",
                    style: GoogleFonts.inter(
                      color: Colors.grey[400],
                      fontSize: 16,
                      fontWeight: FontWeight.w400,
                      letterSpacing: 0.5,
                    ),
                  )
                  .animate()
                  .fadeIn(duration: 600.ms, delay: 1800.ms)
                  .slideY(begin: 0.2, end: 0, curve: Curves.easeOutCubic),
            ],
          ),
        )
        .animate()
        .fadeIn(duration: 800.ms, delay: 100.ms)
        .slideY(begin: 0.3, end: 0, curve: Curves.easeOutCubic);
  }

  Widget _buildTypingText() {
    return LayoutBuilder(
      builder: (context, constraints) {
        // Calculate responsive image size based on screen width
        final screenWidth = constraints.maxWidth;
        // final imageWidth = screenWidth < 400 ? 250.0 : 300.0;
        // final imageHeight = screenWidth < 400 ? 75.0 : 90.0;

        final imageWidth = screenWidth < 400 ? 300.0 : 350.0;   // Even larger sizes
        final imageHeight = screenWidth < 400 ? 90.0 : 105.0;    // Even larger sizes

        return Container(
          constraints: BoxConstraints(maxWidth: screenWidth),
          child: Center(
            child: SvgPicture.asset(
              'assets/HexaWealth-Logo.svg',
              width: imageWidth,
              height: imageHeight,
              fit: BoxFit.contain,
              placeholderBuilder: (context) {
                return Container(
                  width: imageWidth,
                  height: imageHeight,
                  decoration: BoxDecoration(
                    color: Colors.grey[800],
                    borderRadius: BorderRadius.circular(8),
                    border: Border.all(
                      color: Colors.grey[600]!,
                      width: 1,
                    ),
                  ),
                  child: Center(
                    child: Text(
                      'HexaWealth Logo\n(Loading...)',
                      textAlign: TextAlign.center,
                      style: GoogleFonts.inter(
                        color: Colors.grey[400],
                        fontSize: 14,
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                  ),
                );
              },
            )
            .animate()
            .fadeIn(duration: 800.ms, delay: 400.ms)
            .slideY(begin: 0.3, end: 0, curve: Curves.easeOutCubic),
          ),
        );
      },
    );
  }

  // ===== CALL TO ACTION SECTION =====
  Widget _buildCallToAction() {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 20),
      margin: const EdgeInsets.only(bottom: 20),
      child: Column(
        children: [
          // Main headline
          Text(
                "Track and monitor all your investments at one place testing",
                style: GoogleFonts.inter(
                  color: Colors.white,
                  fontSize: 18,
                  fontWeight: FontWeight.w600,
                ),
                textAlign: TextAlign.center,
              )
              .animate()
              .fadeIn(duration: 1000.ms, delay: 400.ms)
              .slideY(begin: 0.4, end: 0, curve: Curves.easeOutCubic),
          const SizedBox(height: 24),

          // Phone number input form
          Form(
            key: _formKey,
            child: Column(
              children: [
                Container(
                      decoration: BoxDecoration(
                        color: const Color(0xFF2A2A2A),
                        borderRadius: BorderRadius.circular(16),
                      ),
                      child: Column(
                        children: [
                          // "Enter Phone Number" label
                          Container(
                            padding: const EdgeInsets.symmetric(
                              horizontal: 16,
                              vertical: 8,
                            ),
                            child: Row(
                              children: [
                                Text(
                                  "Enter Phone Number (10 digits)",
                                  style: GoogleFonts.inter(
                                    color: const Color(0xFF9E9E9E),
                                    fontSize: 12,
                                    fontWeight: FontWeight.w500,
                                  ),
                                ),
                              ],
                            ),
                          ),

                          // Phone number input field
                          Container(
                            padding: const EdgeInsets.symmetric(
                              horizontal: 16,
                              vertical: 12,
                            ),
                            child: Row(
                              children: [
                                // Fixed +91 prefix
                                Container(
                                  padding: const EdgeInsets.symmetric(
                                    horizontal: 12,
                                    vertical: 16,
                                  ),
                                  child: Text(
                                    "+91",
                                    style: GoogleFonts.inter(
                                      color: Colors.white,
                                      fontSize: 16,
                                      fontWeight: FontWeight.w500,
                                    ),
                                  ),
                                ),

                                // Phone number text field
                                Expanded(
                                  child: TextFormField(
                                    controller: _phoneController,
                                    keyboardType: TextInputType.phone,
                                    maxLength: 10, // Only 10 digits
                                    style: GoogleFonts.inter(
                                      color: Colors.white,
                                      fontSize: 16,
                                      fontWeight: FontWeight.w500,
                                    ),
                                    decoration: InputDecoration(
                                      border: InputBorder.none,
                                      counterText: "", // Hide character counter
                                      hintText: "7204832004",
                                      hintStyle: TextStyle(
                                        color: Color(0xFF9E9E9E),
                                      ),
                                      // Show validation error below the field
                                      errorStyle: TextStyle(
                                        color: Colors.red.shade400,
                                        fontSize: 12,
                                      ),
                                    ),
                                    // Input formatter to format phone number
                                    inputFormatters: [
                                      FilteringTextInputFormatter.digitsOnly,
                                      LengthLimitingTextInputFormatter(10),
                                    ],
                                    // Validation
                                    validator: _validatePhoneField,
                                    // Simple validation trigger
                                    onChanged: (value) {
                                      _validatePhone();
                                    },
                                  ),
                                ),

                                // Clear button
                                GestureDetector(
                                  onTap: () {
                                    setState(() {
                                      _phoneController.clear();
                                      _isPhoneValid = false;
                                    });
                                  },
                                  child: Container(
                                    width: 24,
                                    height: 24,
                                    decoration: BoxDecoration(
                                      color: const Color(0xFF424242),
                                      shape: BoxShape.circle,
                                    ),
                                    child: const Icon(
                                      Icons.close,
                                      color: Colors.white,
                                      size: 16,
                                    ),
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ],
                      ),
                    )
                    .animate()
                    .fadeIn(duration: 800.ms, delay: 600.ms)
                    .slideY(begin: 0.2, end: 0, curve: Curves.easeOutCubic),
              ],
            ),
          ),
          const SizedBox(height: 20),

          // Get Started button
          SizedBox(
                width: double.infinity,
                child: ElevatedButton(
                  onPressed: _isPhoneValid
                      ? () {
                          // Validate form before proceeding
                          if (_formKey.currentState!.validate()) {
                            NavigationService.goToOtp();
                          }
                        }
                      : null,
                  style: ElevatedButton.styleFrom(
                    backgroundColor: _isPhoneValid
                        ? const Color(0xFFE0E0E0)
                        : const Color(0xFF424242),
                    foregroundColor: _isPhoneValid ? Colors.black : Colors.grey,
                    padding: const EdgeInsets.symmetric(vertical: 16),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(16),
                    ),
                    elevation: 0,
                  ),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Text(
                        "Get Started",
                        style: GoogleFonts.inter(
                          fontSize: 16,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                      const SizedBox(width: 8),
                      const Icon(Icons.arrow_forward, size: 20),
                    ],
                  ),
                ),
              )
              .animate()
              .fadeIn(duration: 800.ms, delay: 800.ms)
              .slideY(begin: 0.2, end: 0, curve: Curves.easeOutCubic),
          const SizedBox(height: 16),

          // "See how it works" link
          GestureDetector(
                onTap: () {
                  // Show how it works
                },
                child: Text(
                  "See how it works",
                  style: GoogleFonts.inter(
                    color: const Color(0xFF9E9E9E),
                    fontSize: 14,
                    fontWeight: FontWeight.w500,
                    decoration: TextDecoration.underline,
                  ),
                ),
              )
              .animate()
              .fadeIn(duration: 800.ms, delay: 1000.ms)
              .slideY(begin: 0.2, end: 0, curve: Curves.easeOutCubic),

          const SizedBox(height: 40),
        ],
      ),
    );
  }
}
