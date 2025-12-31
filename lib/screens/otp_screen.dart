import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:google_fonts/google_fonts.dart';
import '../services/navigation_service.dart';

class OtpScreen extends StatefulWidget {
  const OtpScreen({super.key});

  @override
  State<OtpScreen> createState() => _OtpScreenState();
}

class _OtpScreenState extends State<OtpScreen> {
  final TextEditingController _otpController1 = TextEditingController();
  final TextEditingController _otpController2 = TextEditingController();
  final FocusNode _focusNode1 = FocusNode();
  final FocusNode _focusNode2 = FocusNode();

  bool _isLoading = false;
  bool _isOtpValid = false;
  static const String _correctOtp = "123456";

  // Track which characters are animating
  final List<bool> _animatingChars1 = List.generate(3, (index) => false);
  final List<bool> _animatingChars2 = List.generate(3, (index) => false);

  // Previous text lengths to detect new characters
  int _prevLength1 = 0;
  int _prevLength2 = 0;

  @override
  void initState() {
    super.initState();

    // Add listeners to OTP controllers
    _otpController1.addListener(() {
      _validateOtp();
      _handleTextChange(_otpController1, _animatingChars1, _prevLength1, 1);
      _prevLength1 = _otpController1.text.length;
    });
    _otpController2.addListener(() {
      _validateOtp();
      _handleTextChange(_otpController2, _animatingChars2, _prevLength2, 2);
      _prevLength2 = _otpController2.text.length;
    });
  }

  void _handleTextChange(
    TextEditingController controller,
    List<bool> animatingChars,
    int prevLength,
    int fieldIndex,
  ) {
    final currentLength = controller.text.length;

    // If a new character was added
    if (currentLength > prevLength) {
      final newCharIndex = currentLength - 1;
      if (newCharIndex < 3) {
        // Start animation immediately
        setState(() {
          animatingChars[newCharIndex] = true;
        });

        // Stop animation after a short delay to show the popup effect
        Future.delayed(const Duration(milliseconds: 50), () {
          if (mounted) {
            setState(() {
              animatingChars[newCharIndex] = false;
            });
          }
        });
      }
    }
  }

  @override
  void dispose() {
    _otpController1.dispose();
    _otpController2.dispose();
    _focusNode1.dispose();
    _focusNode2.dispose();
    super.dispose();
  }

  void _validateOtp() {
    final otp1 = _otpController1.text;
    final otp2 = _otpController2.text;
    setState(() {
      _isOtpValid = otp1.length == 3 && otp2.length == 3;
    });
  }

  void _onOtpChanged(String value, int fieldIndex) {
    if (value.length == 3 && fieldIndex == 1) {
      // Move to second field when first field is complete
      _focusNode2.requestFocus();
    }

    _validateOtp();
  }

  void _handleContinue() async {
    final otp = _otpController1.text + _otpController2.text;

    if (otp != _correctOtp) {
      // Show error for wrong OTP
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(
            'Invalid OTP. Please enter 123456',
            style: GoogleFonts.inter(
              color: Colors.white,
              fontSize: 14,
              fontWeight: FontWeight.w500,
            ),
          ),
          backgroundColor: Colors.red.shade600,
          behavior: SnackBarBehavior.floating,
          margin: const EdgeInsets.all(16),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(12),
          ),
          elevation: 8,
          duration: const Duration(seconds: 3),
        ),
      );
      return;
    }

    setState(() {
      _isLoading = true;
    });

    // Simulate API call delay
    await Future.delayed(const Duration(seconds: 1));

    if (mounted) {
      setState(() {
        _isLoading = false;
      });

      // Navigate to PAN input screen on successful OTP validation
      NavigationService.goToPan();
    }
  }

    @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: SingleChildScrollView(
          child: ConstrainedBox(
            constraints: BoxConstraints(
              minHeight: MediaQuery.of(context).size.height - MediaQuery.of(context).padding.top - MediaQuery.of(context).padding.bottom,
            ),
            child: IntrinsicHeight(
              child: Column(
                children: [
                  // Navigation Bar with Back Button
                  _buildNavigationBar(),
                  
                  // Main Content
                  Expanded(
                    child: Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 20),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.center,
                        children: [
                          const SizedBox(height: 40),
                          
                          // Paper Airplane Icon
                          _buildPaperAirplaneIcon(),
                          
                          const SizedBox(height: 32),
                          
                          // Title and Description
                          _buildTitleSection(),
                          
                          const SizedBox(height: 40),
                          
                          // OTP Input Fields (2 fields, 3 digits each)
                          _buildOtpInputFields(),
                          
                          const Spacer(),
                          
                          // Continue Button
                          _buildContinueButton(),
                          
                          const SizedBox(height: 32),
                          
                          // Resend Code Section
                          _buildResendSection(),
                          
                          const SizedBox(height: 40),
                        ],
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildNavigationBar() {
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

  Widget _buildPaperAirplaneIcon() {
    return Container(
          width: 80,
          height: 80,
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(20),
          ),
          child: Icon(Icons.send, color: Colors.black, size: 40),
        )
        .animate()
        .fadeIn(duration: 500.ms)
        .scale(begin: const Offset(0.7, 0.7), curve: Curves.easeOutBack);
  }

  Widget _buildTitleSection() {
    return Column(
      children: [
        Text(
              "Enter your code",
              style: GoogleFonts.inter(
                color: Colors.white,
                fontSize: 28,
                fontWeight: FontWeight.w700,
              ),
            )
            .animate()
            .fadeIn(duration: 400.ms)
            .slideY(begin: 0.2, end: 0, curve: Curves.easeOut),

        const SizedBox(height: 16),

        Text(
              "We sent a 6-digit code to your email.",
              style: GoogleFonts.inter(
                color: Theme.of(context).hintColor,
                fontSize: 16,
                fontWeight: FontWeight.w400,
              ),
            )
            .animate()
            .fadeIn(duration: 400.ms, delay: 100.ms)
            .slideY(begin: 0.2, end: 0, curve: Curves.easeOut),

        const SizedBox(height: 8),

        Text(
              "Enter it below to access your purchase.",
              style: GoogleFonts.inter(
                color: Theme.of(context).hintColor,
                fontSize: 16,
                fontWeight: FontWeight.w400,
              ),
            )
            .animate()
            .fadeIn(duration: 400.ms, delay: 200.ms)
            .slideY(begin: 0.2, end: 0, curve: Curves.easeOut),
      ],
    );
  }

  Widget _buildOtpInputFields() {
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        // First OTP field (3 digits)
        _buildOtpField(
          controller: _otpController1,
          focusNode: _focusNode1,
          animatingChars: _animatingChars1,
          fieldIndex: 1,
        ),

        const SizedBox(width: 24), // Increased spacing between boxes
        // Second OTP field (3 digits)
        _buildOtpField(
          controller: _otpController2,
          focusNode: _focusNode2,
          animatingChars: _animatingChars2,
          fieldIndex: 2,
        ),
      ],
    );
  }

  Widget _buildOtpField({
    required TextEditingController controller,
    required FocusNode focusNode,
    required List<bool> animatingChars,
    required int fieldIndex,
  }) {
    final hasContent = controller.text.isNotEmpty;
    final isFocused = focusNode.hasFocus;

    return GestureDetector(
      onTap: () {
        // Focus the field when anywhere on the box is tapped
        focusNode.requestFocus();
      },
      child: Container(
        width: 140, // Slightly wider for better spacing
        height: 70,
        decoration: BoxDecoration(
          color: hasContent ? Theme.of(context).cardColor : Colors.transparent,
          borderRadius: BorderRadius.circular(16),
          border: Border.all(
            color: isFocused
                ? Theme.of(context)
                      .primaryColor // Use theme primary color when focused
                : (hasContent
                      ? Theme.of(context).dividerColor
                      : Theme.of(context).primaryColor.withValues(
                          alpha: 0.3,
                        )), // Light primary color for empty boxes
            width: isFocused ? 3 : 2, // Thicker border when focused
          ),
          // Add subtle glow when focused
          boxShadow: isFocused
              ? [
                  BoxShadow(
                    color: Theme.of(
                      context,
                    ).primaryColor.withValues(alpha: 0.2),
                    blurRadius: 8,
                    spreadRadius: 0,
                  ),
                ]
              : null,
        ),
        child: Stack(
          children: [
            // Hidden TextField for input - covers the entire area
            Positioned.fill(
              child: TextField(
                controller: controller,
                focusNode: focusNode,
                keyboardType: TextInputType.number,
                textAlign: TextAlign.center,
                maxLength: 3,
                style: const TextStyle(color: Colors.transparent),
                cursorWidth: 0, // Hide the cursor
                showCursor: false, // Completely disable cursor
                decoration: const InputDecoration(
                  border: InputBorder.none,
                  counterText: "",
                  contentPadding: EdgeInsets.zero,
                ),
                inputFormatters: [
                  FilteringTextInputFormatter.digitsOnly,
                  LengthLimitingTextInputFormatter(3),
                ],
                onChanged: (value) => _onOtpChanged(value, fieldIndex),
              ),
            ),

            // Visible content - positioned above but doesn't block input
            Positioned.fill(
              child: Center(
                child: hasContent
                    ? _buildFilledContent(controller, animatingChars)
                    : _buildEmptyPlaceholder(),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildFilledContent(
    TextEditingController controller,
    List<bool> animatingChars,
  ) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      mainAxisSize: MainAxisSize.min,
      children: List.generate(3, (index) {
        final char = index < controller.text.length
            ? controller.text[index]
            : '';

        if (char.isEmpty) {
          return const SizedBox(width: 28, height: 40);
        }

        return AnimatedScale(
          duration: const Duration(milliseconds: 300),
          curve: Curves.easeOutBack,
          scale: animatingChars[index] ? 0.0 : 1.0,
          child: Container(
            width: 28,
            height: 40,
            alignment: Alignment.center,
            child: Text(
              char,
              style: GoogleFonts.inter(
                color: Colors.white,
                fontSize: 32,
                fontWeight: FontWeight.w600,
              ),
              textAlign: TextAlign.center,
            ),
          ),
        );
      }),
    );
  }

  Widget _buildEmptyPlaceholder() {
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      mainAxisSize: MainAxisSize.min,
      children: List.generate(3, (index) {
        return Container(
          width: 28,
          height: 40,
          margin: const EdgeInsets.symmetric(horizontal: 2),
          alignment: Alignment.center,
          child: Text(
            "0",
            style: GoogleFonts.inter(
              color: Theme.of(context).hintColor.withValues(
                alpha: 0.5,
              ), // Use theme hint color with fading effect
              fontSize: 32,
              fontWeight: FontWeight.w400,
            ),
            textAlign: TextAlign.center,
          ),
        );
      }),
    );
  }

  Widget _buildContinueButton() {
    return SizedBox(
          width: double.infinity,
          child: ElevatedButton(
            onPressed: _isOtpValid ? _handleContinue : null,
            style: ElevatedButton.styleFrom(
              backgroundColor: _isOtpValid
                  ? Colors.white
                  : Theme.of(context).disabledColor,
              foregroundColor: Colors.black,
              padding: const EdgeInsets.symmetric(vertical: 18),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(16),
              ),
              elevation: 0,
            ),
            child: _isLoading
                ? const SizedBox(
                    height: 20,
                    width: 20,
                    child: CircularProgressIndicator(
                      strokeWidth: 2,
                      valueColor: AlwaysStoppedAnimation<Color>(Colors.white),
                    ),
                  )
                : Text(
                    "Continue",
                    style: GoogleFonts.inter(
                      fontSize: 16,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
          ),
        )
        .animate()
        .fadeIn(duration: 400.ms, delay: 500.ms)
        .slideY(begin: 0.3, end: 0, curve: Curves.easeOut);
  }

  Widget _buildResendSection() {
    return Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text(
              "Didn't receive a code? ",
              style: GoogleFonts.inter(
                color: Theme.of(context).hintColor,
                fontSize: 14,
                fontWeight: FontWeight.w400,
              ),
            ),
            GestureDetector(
              onTap: () {
                // Show resend functionality
                ScaffoldMessenger.of(context).showSnackBar(
                  SnackBar(
                    content: Text(
                      'Resend code functionality would be implemented here',
                      style: GoogleFonts.inter(
                        color: Colors.white,
                        fontSize: 14,
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                    backgroundColor: Theme.of(context).primaryColor,
                    behavior: SnackBarBehavior.floating,
                    margin: const EdgeInsets.all(16),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12),
                    ),
                    elevation: 8,
                    duration: const Duration(seconds: 2),
                  ),
                );
              },
              child: Text(
                "Resend",
                style: GoogleFonts.inter(
                  color: Theme.of(context).primaryColor,
                  fontSize: 14,
                  fontWeight: FontWeight.w600,
                ),
              ),
            ),
          ],
        )
        .animate()
        .fadeIn(duration: 400.ms, delay: 600.ms)
        .slideY(begin: 0.3, end: 0, curve: Curves.easeOut);
  }


}
