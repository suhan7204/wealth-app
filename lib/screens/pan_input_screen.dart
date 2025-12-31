import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:google_fonts/google_fonts.dart';
import '../services/navigation_service.dart';

class PanInputScreen extends StatefulWidget {
  const PanInputScreen({super.key});

  @override
  State<PanInputScreen> createState() => _PanInputScreenState();
}

class _PanInputScreenState extends State<PanInputScreen> {
  final TextEditingController _panController = TextEditingController();
  final GlobalKey<FormState> _formKey = GlobalKey<FormState>();
  bool _isAuthorized = true;
  bool _isLoading = false;
  bool _isPanValid = false;

  @override
  void initState() {
    super.initState();
    // Listen to PAN changes for real-time validation
    _panController.addListener(_validatePan);
  }

  @override
  void dispose() {
    _panController.dispose();
    super.dispose();
  }

  // PAN validation function
  void _validatePan() {
    final pan = _panController.text.toUpperCase();
    setState(() {
      _isPanValid = pan.length == 10 && _isValidPanFormat(pan);
    });
  }

  // Check if PAN format is valid
  bool _isValidPanFormat(String pan) {
    if (pan.length != 10) return false;
    
    // PAN format: ABCDE1234F (5 letters + 4 digits + 1 letter)
    final panRegex = RegExp(r'^[A-Z]{5}[0-9]{4}[A-Z]{1}$');
    return panRegex.hasMatch(pan);
  }

  // Form validation function
  String? _validatePanField(String? value) {
    if (value == null || value.isEmpty) {
      return 'Please enter your PAN number';
    }
    
    final pan = value.toUpperCase();
    
    if (pan.length != 10) {
      return 'PAN must be exactly 10 characters';
    }
    
    if (!_isValidPanFormat(pan)) {
      return 'Invalid PAN format. Use format: ABCDE1234F';
    }
    
    return null; // No error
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
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          const SizedBox(height: 40),
                          
                          // Title and Description
                          _buildTitleSection(),
                          
                          const SizedBox(height: 40),
                          
                          // PAN Input Field
                          _buildPanInputField(),
                          
                          const SizedBox(height: 32),
                          
                          // Authorization Section
                          _buildAuthorizationSection(),
                          
                          const Spacer(),
                          
                          // Continue Button
                          _buildContinueButton(),
                          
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
    );
  }

  Widget _buildTitleSection() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          "Enter your PAN",
          style: GoogleFonts.inter(
            color: Colors.white,
            fontSize: 28,
            fontWeight: FontWeight.w700,
          ),
        ).animate().fadeIn(duration: 400.ms).slideX(begin: -0.2, end: 0, curve: Curves.easeOut),
        
        const SizedBox(height: 12),
        
        Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Expanded(
              child: Text(
                "All investments linked to your PAN & mobile will be fetched",
                style: GoogleFonts.inter(
                  color: Colors.white,
                  fontSize: 16,
                  fontWeight: FontWeight.w400,
                ),
              ),
            ),
            const SizedBox(width: 16),
            GestureDetector(
              onTap: () {
                // Show why PAN is needed
                _showWhyPanDialog();
              },
              child: Text(
                "Why PAN?",
                style: GoogleFonts.inter(
                  color: const Color(0xFFFF9800),
                  fontSize: 14,
                  fontWeight: FontWeight.w600,
                ),
              ),
            ),
          ],
        ).animate().fadeIn(duration: 400.ms, delay: 100.ms).slideX(begin: -0.2, end: 0, curve: Curves.easeOut),
      ],
    );
  }

  Widget _buildPanInputField() {
    return Form(
      key: _formKey,
      child: Container(
        decoration: BoxDecoration(
          color: const Color(0xFF2A2A2A),
          borderRadius: BorderRadius.circular(16),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    "Enter your PAN Number",
                    style: GoogleFonts.inter(
                      color: Colors.white,
                      fontSize: 16,
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                  const SizedBox(height: 8),
                  Text(
                    "eg: CYSPS4495G",
                    style: GoogleFonts.inter(
                      color: const Color(0xFF9E9E9E),
                      fontSize: 14,
                      fontWeight: FontWeight.w400,
                    ),
                  ),
                ],
              ),
            ),
            
            // PAN Input Field
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 12),
              child: Row(
                children: [
                  // PAN input field
                  Expanded(
                    child: TextFormField(
                      controller: _panController,
                      keyboardType: TextInputType.text,
                      textCapitalization: TextCapitalization.characters,
                      maxLength: 10,
                      style: GoogleFonts.inter(
                        color: Colors.white,
                        fontSize: 16,
                        fontWeight: FontWeight.w500,
                        letterSpacing: 1.2,
                      ),
                      decoration: InputDecoration(
                        border: InputBorder.none,
                        counterText: "", // Hide character counter
                        hintText: "CYSPS4495G",
                        hintStyle: TextStyle(
                          color: Color(0xFF9E9E9E),
                          letterSpacing: 1.2,
                        ),
                        errorStyle: TextStyle(
                          color: Colors.red.shade400,
                          fontSize: 12,
                        ),
                      ),
                      // Input formatter to allow only letters and numbers
                      inputFormatters: [
                        FilteringTextInputFormatter.allow(RegExp(r'[A-Za-z0-9]')),
                        LengthLimitingTextInputFormatter(10),
                      ],
                      // Validation
                      validator: _validatePanField,
                      // Auto-format and validate
                      onChanged: (value) {
                        // Convert to uppercase
                        final upperValue = value.toUpperCase();
                        if (upperValue != value) {
                          _panController.value = TextEditingValue(
                            text: upperValue,
                            selection: TextSelection.collapsed(offset: upperValue.length),
                          );
                        }
                        
                        // Trigger validation
                        _validatePan();
                      },
                    ),
                  ),
                  
                  // Clear button
                  GestureDetector(
                    onTap: () {
                      setState(() {
                        _panController.clear();
                        _isPanValid = false;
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
      ),
    ).animate().fadeIn(duration: 400.ms, delay: 200.ms).slideY(begin: 0.2, end: 0, curve: Curves.easeOut);
  }

  Widget _buildAuthorizationSection() {
    return Column(
      children: [
        Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            GestureDetector(
              onTap: () {
                setState(() {
                  _isAuthorized = !_isAuthorized;
                });
              },
              child: Container(
                width: 24,
                height: 24,
                decoration: BoxDecoration(
                  color: _isAuthorized ? Colors.black : Colors.transparent,
                  border: Border.all(
                    color: _isAuthorized ? Colors.black : const Color(0xFF9E9E9E),
                    width: 2,
                  ),
                  borderRadius: BorderRadius.circular(6),
                ),
                child: _isAuthorized
                    ? const Icon(
                        Icons.check,
                        color: Colors.white,
                        size: 16,
                      )
                    : null,
              ),
            ),
            const SizedBox(width: 16),
            Expanded(
              child: RichText(
                text: TextSpan(
                  style: GoogleFonts.inter(
                    color: Colors.white,
                    fontSize: 14,
                    fontWeight: FontWeight.w400,
                    height: 1.5,
                  ),
                  children: [
                    const TextSpan(
                      text: "I authorise Hexawealth entities (DIPL & DDSPL) to fetch data from Account Aggregator & MF Central respectively & share the analysis between each other. ",
                    ),
                    WidgetSpan(
                      child: GestureDetector(
                        onTap: () {
                          // Show more information
                          _showKnowMoreDialog();
                        },
                        child: Text(
                          "Know more",
                          style: GoogleFonts.inter(
                            color: const Color(0xFFFF9800),
                            fontSize: 14,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ],
    ).animate().fadeIn(duration: 400.ms, delay: 300.ms).slideY(begin: 0.2, end: 0, curve: Curves.easeOut);
  }

  Widget _buildContinueButton() {
    return SizedBox(
      width: double.infinity,
      child: ElevatedButton(
        onPressed: (_isAuthorized && _isPanValid) ? _handleContinue : null,
        style: ElevatedButton.styleFrom(
          backgroundColor: (_isAuthorized && _isPanValid) ? const Color(0xFF2A2A2A) : const Color(0xFF424242),
          foregroundColor: Colors.white,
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
    ).animate().fadeIn(duration: 400.ms, delay: 400.ms).slideY(begin: 0.2, end: 0, curve: Curves.easeOut);
  }

  void _handleContinue() async {
    // Validate form before proceeding
    if (!_formKey.currentState!.validate()) {
      return;
    }
    
    setState(() {
      _isLoading = true;
    });

    // Simulate API call delay
    await Future.delayed(const Duration(seconds: 2));

    if (mounted) {
      setState(() {
        _isLoading = false;
      });

      // Navigate to final screen after PAN validation
      NavigationService.goToNoFunds();
    }
  }

  void _showWhyPanDialog() {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        backgroundColor: const Color(0xFF1A1A1A),
        title: Text(
          "Why PAN?",
          style: GoogleFonts.inter(
            color: Colors.white,
            fontWeight: FontWeight.w600,
          ),
        ),
        content: Text(
          "PAN (Permanent Account Number) is required to fetch your investment data from various financial institutions and provide you with a consolidated view of your portfolio.",
          style: GoogleFonts.inter(
            color: const Color(0xFFE0E0E0),
          ),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: Text(
              "Got it",
              style: GoogleFonts.inter(
                color: const Color(0xFFFF9800),
              ),
            ),
          ),
        ],
      ),
    );
  }

  void _showKnowMoreDialog() {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        backgroundColor: const Color(0xFF1A1A1A),
        title: Text(
          "Authorization Details",
          style: GoogleFonts.inter(
            color: Colors.white,
            fontWeight: FontWeight.w600,
          ),
        ),
        content: Text(
          "This authorization allows Hexawealth to securely fetch your financial data from Account Aggregator and MF Central to provide you with comprehensive investment insights and portfolio analysis.",
          style: GoogleFonts.inter(
            color: const Color(0xFFE0E0E0),
          ),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: Text(
              "Understand",
              style: GoogleFonts.inter(
                color: const Color(0xFFFF9800),
              ),
            ),
          ),
        ],
      ),
    );
  }


} 