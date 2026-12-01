import 'package:flutter/material.dart';
import 'dart:ui';
import 'package:provider/provider.dart';
import 'widgets/user_type_toggle.dart';
import 'widgets/auth_input_field.dart';
import 'widgets/gradient_button.dart';
import '../../main_screen.dart';
import '../../models/app_user.dart';
import '../../providers/user_provider.dart';

class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen>
    with TickerProviderStateMixin {
  // Mode toggles
  UserType _selectedType = UserType.user;
  bool _isSignUp = false;
  bool _isLoading = false;
  bool _obscurePassword = true;
  bool _obscureConfirmPassword = true;
  bool _agreeToTerms = false;

  // User Login controllers
  final _phoneController = TextEditingController();
  final _passwordController = TextEditingController();

  // User Signup additional controllers
  final _fullNameController = TextEditingController();
  final _emailController = TextEditingController();
  final _confirmPasswordController = TextEditingController();

  // Company controllers
  final _companyNameController = TextEditingController();
  final _businessEmailController = TextEditingController();
  final _companyPhoneController = TextEditingController();
  final _registrationNumberController = TextEditingController();
  final _companyPasswordController = TextEditingController();
  final _companyConfirmPasswordController = TextEditingController();
  final _taxIdController = TextEditingController();

  // Animation
  late AnimationController _fadeController;
  late Animation<double> _fadeAnimation;
  late AnimationController _logoController;
  late Animation<double> _logoScale;

  @override
  void initState() {
    super.initState();
    _fadeController = AnimationController(
      duration: const Duration(milliseconds: 600),
      vsync: this,
    );
    _fadeAnimation = CurvedAnimation(
      parent: _fadeController,
      curve: Curves.easeOut,
    );
    _fadeController.forward();

    _logoController = AnimationController(
      duration: const Duration(milliseconds: 800),
      vsync: this,
    );
    _logoScale = Tween<double>(begin: 0.0, end: 1.0).animate(
      CurvedAnimation(parent: _logoController, curve: Curves.elasticOut),
    );
    _logoController.forward();
  }

  @override
  void dispose() {
    _fadeController.dispose();
    _logoController.dispose();
    _phoneController.dispose();
    _passwordController.dispose();
    _fullNameController.dispose();
    _emailController.dispose();
    _confirmPasswordController.dispose();
    _companyNameController.dispose();
    _businessEmailController.dispose();
    _companyPhoneController.dispose();
    _registrationNumberController.dispose();
    _companyPasswordController.dispose();
    _companyConfirmPasswordController.dispose();
    _taxIdController.dispose();
    super.dispose();
  }

  void _showError(String message) {
    if (!mounted) return;
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(message),
        backgroundColor: const Color(0xFFFF6B6B),
        behavior: SnackBarBehavior.floating,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
        margin: const EdgeInsets.all(16),
      ),
    );
  }

  void _showSuccess(String message) {
    if (!mounted) return;
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(message),
        backgroundColor: const Color(0xFF4CAF50),
        behavior: SnackBarBehavior.floating,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
        margin: const EdgeInsets.all(16),
      ),
    );
  }

  Future<void> _handleLogin() async {
    if (_selectedType == UserType.user) {
      // User login validation
      if (_phoneController.text.isEmpty) {
        _showError('Please enter phone number');
        return;
      }
      if (_phoneController.text.length != 10) {
        _showError('Phone number must be 10 digits');
        return;
      }
      if (_passwordController.text.isEmpty) {
        _showError('Please enter password');
        return;
      }
      if (_passwordController.text.length < 6) {
        _showError('Password must be at least 6 characters');
        return;
      }
    } else {
      // Company login validation
      if (_companyNameController.text.isEmpty) {
        _showError('Please enter company name');
        return;
      }
      if (_businessEmailController.text.isEmpty) {
        _showError('Please enter business email');
        return;
      }
      if (!_businessEmailController.text.contains('@')) {
        _showError('Please enter a valid email');
        return;
      }
      if (_companyPhoneController.text.isEmpty) {
        _showError('Please enter phone number');
        return;
      }
      if (_companyPasswordController.text.isEmpty) {
        _showError('Please enter password');
        return;
      }
      if (_companyPasswordController.text.length < 6) {
        _showError('Password must be at least 6 characters');
        return;
      }
    }

    setState(() => _isLoading = true);

    // Simulate API call
    await Future.delayed(const Duration(seconds: 2));

    if (!mounted) return;

    // Create user based on selected type and store in provider
    final user = AppUser(
      id: DateTime.now().millisecondsSinceEpoch.toString(),
      name: _selectedType == UserType.company
          ? _companyNameController.text
          : (_fullNameController.text.isNotEmpty
              ? _fullNameController.text
              : _phoneController.text),
      phone: _selectedType == UserType.company
          ? _companyPhoneController.text
          : _phoneController.text,
      email: _selectedType == UserType.company
          ? _businessEmailController.text
          : (_emailController.text.isNotEmpty ? _emailController.text : null),
      role: _selectedType == UserType.company
          ? UserRole.company
          : UserRole.user,
      companyName: _selectedType == UserType.company
          ? _companyNameController.text
          : null,
      businessRegistration: _selectedType == UserType.company
          ? _registrationNumberController.text
          : null,
    );

    if (!mounted) return;
    Provider.of<UserProvider>(context, listen: false).login(user);

    _navigateToHome(guestMode: false);
  }

  Future<void> _handleSignUp() async {
    if (_selectedType == UserType.user) {
      if (_fullNameController.text.isEmpty) {
        _showError('Please enter your full name');
        return;
      }
      if (_phoneController.text.isEmpty) {
        _showError('Please enter phone number');
        return;
      }
      if (_phoneController.text.length != 10) {
        _showError('Phone number must be 10 digits');
        return;
      }
      if (_passwordController.text.isEmpty) {
        _showError('Please enter password');
        return;
      }
      if (_passwordController.text.length < 6) {
        _showError('Password must be at least 6 characters');
        return;
      }
      if (_confirmPasswordController.text != _passwordController.text) {
        _showError('Passwords do not match');
        return;
      }
    } else {
      if (_companyNameController.text.isEmpty) {
        _showError('Please enter company name');
        return;
      }
      if (_businessEmailController.text.isEmpty) {
        _showError('Please enter business email');
        return;
      }
      if (!_businessEmailController.text.contains('@')) {
        _showError('Please enter a valid email');
        return;
      }
      if (_companyPhoneController.text.isEmpty) {
        _showError('Please enter phone number');
        return;
      }
      if (_companyPasswordController.text.isEmpty) {
        _showError('Please enter password');
        return;
      }
      if (_companyPasswordController.text.length < 6) {
        _showError('Password must be at least 6 characters');
        return;
      }
      if (_companyConfirmPasswordController.text !=
          _companyPasswordController.text) {
        _showError('Passwords do not match');
        return;
      }
      if (!_agreeToTerms) {
        _showError('Please agree to Terms & Conditions');
        return;
      }
    }

    setState(() => _isLoading = true);

    await Future.delayed(const Duration(seconds: 2));

    if (!mounted) return;

    _showSuccess('Account created successfully!');
    setState(() {
      _isLoading = false;
      _isSignUp = false;
    });
  }

  void _navigateToHome({required bool guestMode}) {
    Navigator.pushReplacement(
      context,
      PageRouteBuilder(
        pageBuilder: (context, animation, secondaryAnimation) =>
            MainScreen(guestMode: guestMode),
        transitionsBuilder: (context, animation, secondaryAnimation, child) {
          return FadeTransition(
            opacity: CurvedAnimation(
              parent: animation,
              curve: Curves.easeInOut,
            ),
            child: child,
          );
        },
        transitionDuration: const Duration(milliseconds: 500),
      ),
    );
  }

  void _handleSkip() {
    Provider.of<UserProvider>(context, listen: false).setGuestMode();
    _navigateToHome(guestMode: true);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF0A0E27),
      body: Stack(
        children: [
          // Background gradient orbs for depth
          Positioned(
            top: -100,
            right: -80,
            child: Container(
              width: 300,
              height: 300,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                gradient: RadialGradient(
                  colors: [
                    const Color(0xFFFF9966).withValues(alpha: 0.08),
                    Colors.transparent,
                  ],
                ),
              ),
            ),
          ),
          Positioned(
            bottom: -50,
            left: -100,
            child: Container(
              width: 250,
              height: 250,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                gradient: RadialGradient(
                  colors: [
                    const Color(0xFFFF6B9D).withValues(alpha: 0.06),
                    Colors.transparent,
                  ],
                ),
              ),
            ),
          ),

          // Main content
          SafeArea(
            child: FadeTransition(
              opacity: _fadeAnimation,
              child: SingleChildScrollView(
                physics: const BouncingScrollPhysics(),
                padding: const EdgeInsets.symmetric(horizontal: 24),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: [
                    const SizedBox(height: 60),

                    // Logo
                    _buildLogo(),
                    const SizedBox(height: 28),

                    // Heading
                    Text(
                      _isSignUp ? 'Create Account' : 'Welcome Back',
                      style: const TextStyle(
                        color: Colors.white,
                        fontSize: 32,
                        fontWeight: FontWeight.bold,
                        letterSpacing: -0.5,
                      ),
                    ),
                    const SizedBox(height: 10),

                    // Subtitle
                    Text(
                      _isSignUp
                          ? 'Join Event-X and start exploring events in Dhaka.'
                          : 'Sign in to access your tickets and explore events in Dhaka.',
                      textAlign: TextAlign.center,
                      style: const TextStyle(
                        color: Color(0xFF9E9E9E),
                        fontSize: 15,
                        height: 1.5,
                      ),
                    ),
                    const SizedBox(height: 24),

                    // User Type Toggle
                    UserTypeToggle(
                      selectedType: _selectedType,
                      onTypeChanged: (type) {
                        setState(() => _selectedType = type);
                      },
                    ),
                    const SizedBox(height: 28),

                    // Dynamic form fields
                    AnimatedSwitcher(
                      duration: const Duration(milliseconds: 300),
                      switchInCurve: Curves.easeOut,
                      switchOutCurve: Curves.easeIn,
                      child: _isSignUp ? _buildSignUpFields() : _buildLoginFields(),
                    ),

                    const SizedBox(height: 32),

                    // Action button
                    GradientButton(
                      text: _isSignUp
                          ? (_selectedType == UserType.company
                              ? 'Create Company Account'
                              : 'Create Account')
                          : 'Log In',
                      isLoading: _isLoading,
                      onTap: _isSignUp ? _handleSignUp : _handleLogin,
                    ),

                    // Forgot password (only in login mode)
                    if (!_isSignUp) ...[
                      const SizedBox(height: 16),
                      TextButton(
                        onPressed: () {
                          _showError('Password reset coming soon!');
                        },
                        child: const Text(
                          'Forgot Password?',
                          style: TextStyle(
                            color: Color(0xFF9E9E9E),
                            fontSize: 14,
                          ),
                        ),
                      ),
                    ],

                    const SizedBox(height: 24),

                    // Sign up / Log in toggle
                    _buildBottomToggle(),

                    const SizedBox(height: 40),
                  ],
                ),
              ),
            ),
          ),

          // Skip button (glassmorphism)
          _buildSkipButton(),
        ],
      ),
    );
  }

  Widget _buildLogo() {
    return ScaleTransition(
      scale: _logoScale,
      child: Container(
        width: 120,
        height: 120,
        decoration: BoxDecoration(
          gradient: const LinearGradient(
            colors: [Color(0xFFFF9966), Color(0xFFFFB088)],
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
          ),
          borderRadius: BorderRadius.circular(30),
          boxShadow: [
            BoxShadow(
              color: const Color(0xFFFF9966).withValues(alpha: 0.3),
              blurRadius: 30,
              offset: const Offset(0, 12),
            ),
          ],
        ),
        child: const Center(
          child: Text(
            'E-X',
            style: TextStyle(
              color: Colors.white,
              fontSize: 36,
              fontWeight: FontWeight.w900,
              letterSpacing: 1,
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildSkipButton() {
    return Positioned(
      top: MediaQuery.of(context).padding.top + 16,
      right: 16,
      child: ClipRRect(
        borderRadius: BorderRadius.circular(20),
        child: BackdropFilter(
          filter: ImageFilter.blur(sigmaX: 10, sigmaY: 10),
          child: Container(
            width: 80,
            height: 40,
            decoration: BoxDecoration(
              color: Colors.white.withValues(alpha: 0.1),
              borderRadius: BorderRadius.circular(20),
              border: Border.all(
                color: Colors.white.withValues(alpha: 0.2),
                width: 1,
              ),
            ),
            child: Material(
              color: Colors.transparent,
              child: InkWell(
                onTap: _handleSkip,
                borderRadius: BorderRadius.circular(20),
                child: const Center(
                  child: Text(
                    'Skip',
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 14,
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }

  // ========================
  // LOGIN FIELDS
  // ========================

  Widget _buildLoginFields() {
    if (_selectedType == UserType.user) {
      return Column(
        key: const ValueKey('user_login'),
        children: [
          _buildPhoneField(_phoneController),
          const SizedBox(height: 16),
          _buildPasswordField(
            controller: _passwordController,
            obscure: _obscurePassword,
            onToggle: () =>
                setState(() => _obscurePassword = !_obscurePassword),
          ),
        ],
      );
    } else {
      return Column(
        key: const ValueKey('company_login'),
        children: [
          AuthInputField(
            label: 'Company Name',
            placeholder: 'Enter your company name',
            controller: _companyNameController,
          ),
          const SizedBox(height: 16),
          AuthInputField(
            label: 'Business Email',
            placeholder: 'company@example.com',
            controller: _businessEmailController,
            keyboardType: TextInputType.emailAddress,
          ),
          const SizedBox(height: 16),
          _buildPhoneField(_companyPhoneController),
          const SizedBox(height: 16),
          AuthInputField(
            label: 'Registration Number',
            placeholder: 'XXXXXXXXX',
            controller: _registrationNumberController,
            optional: true,
          ),
          const SizedBox(height: 16),
          _buildPasswordField(
            controller: _companyPasswordController,
            obscure: _obscurePassword,
            onToggle: () =>
                setState(() => _obscurePassword = !_obscurePassword),
          ),
        ],
      );
    }
  }

  // ========================
  // SIGNUP FIELDS
  // ========================

  Widget _buildSignUpFields() {
    if (_selectedType == UserType.user) {
      return Column(
        key: const ValueKey('user_signup'),
        children: [
          AuthInputField(
            label: 'Full Name',
            placeholder: 'Enter your full name',
            controller: _fullNameController,
          ),
          const SizedBox(height: 16),
          _buildPhoneField(_phoneController),
          const SizedBox(height: 16),
          AuthInputField(
            label: 'Email',
            placeholder: 'your@email.com',
            controller: _emailController,
            keyboardType: TextInputType.emailAddress,
            optional: true,
          ),
          const SizedBox(height: 16),
          _buildPasswordField(
            controller: _passwordController,
            obscure: _obscurePassword,
            onToggle: () =>
                setState(() => _obscurePassword = !_obscurePassword),
          ),
          const SizedBox(height: 16),
          _buildPasswordField(
            controller: _confirmPasswordController,
            obscure: _obscureConfirmPassword,
            onToggle: () => setState(
                () => _obscureConfirmPassword = !_obscureConfirmPassword),
            label: 'Confirm Password',
          ),
        ],
      );
    } else {
      return Column(
        key: const ValueKey('company_signup'),
        children: [
          AuthInputField(
            label: 'Company Name',
            placeholder: 'Enter your company name',
            controller: _companyNameController,
          ),
          const SizedBox(height: 16),
          AuthInputField(
            label: 'Business Email',
            placeholder: 'company@example.com',
            controller: _businessEmailController,
            keyboardType: TextInputType.emailAddress,
          ),
          const SizedBox(height: 16),
          _buildPhoneField(_companyPhoneController),
          const SizedBox(height: 16),
          AuthInputField(
            label: 'Registration Number',
            placeholder: 'XXXXXXXXX',
            controller: _registrationNumberController,
          ),
          const SizedBox(height: 16),
          AuthInputField(
            label: 'Tax ID',
            placeholder: 'Enter Tax ID',
            controller: _taxIdController,
            optional: true,
          ),
          const SizedBox(height: 16),
          _buildPasswordField(
            controller: _companyPasswordController,
            obscure: _obscurePassword,
            onToggle: () =>
                setState(() => _obscurePassword = !_obscurePassword),
          ),
          const SizedBox(height: 16),
          _buildPasswordField(
            controller: _companyConfirmPasswordController,
            obscure: _obscureConfirmPassword,
            onToggle: () => setState(
                () => _obscureConfirmPassword = !_obscureConfirmPassword),
            label: 'Confirm Password',
          ),
          const SizedBox(height: 16),
          // Terms & Conditions checkbox
          Row(
            children: [
              GestureDetector(
                onTap: () => setState(() => _agreeToTerms = !_agreeToTerms),
                child: AnimatedContainer(
                  duration: const Duration(milliseconds: 200),
                  width: 22,
                  height: 22,
                  decoration: BoxDecoration(
                    gradient: _agreeToTerms
                        ? const LinearGradient(
                            colors: [Color(0xFFFF9966), Color(0xFFFF6B9D)],
                          )
                        : null,
                    color: _agreeToTerms ? null : Colors.transparent,
                    border: _agreeToTerms
                        ? null
                        : Border.all(color: const Color(0xFF616161), width: 1.5),
                    borderRadius: BorderRadius.circular(6),
                  ),
                  child: _agreeToTerms
                      ? const Icon(Icons.check, size: 16, color: Colors.white)
                      : null,
                ),
              ),
              const SizedBox(width: 10),
              Expanded(
                child: RichText(
                  text: const TextSpan(
                    text: 'I agree to ',
                    style: TextStyle(color: Color(0xFF9E9E9E), fontSize: 13),
                    children: [
                      TextSpan(
                        text: 'Terms & Conditions',
                        style: TextStyle(
                          color: Color(0xFFFF9966),
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ],
          ),
        ],
      );
    }
  }

  // ========================
  // SHARED FIELD BUILDERS
  // ========================

  Widget _buildPhoneField(TextEditingController controller) {
    return AuthInputField(
      label: 'Phone Number',
      placeholder: 'Enter number',
      controller: controller,
      keyboardType: TextInputType.phone,
      maxLength: 10,
      prefixWidget: Container(
        padding: const EdgeInsets.only(left: 16, right: 8),
        child: const Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Text(
              '+880',
              style: TextStyle(
                color: Colors.white,
                fontSize: 15,
                fontWeight: FontWeight.bold,
              ),
            ),
            SizedBox(width: 8),
            SizedBox(
              height: 24,
              child: VerticalDivider(
                color: Color(0xFF2A2F4A),
                thickness: 1,
                width: 1,
              ),
            ),
            SizedBox(width: 8),
          ],
        ),
      ),
    );
  }

  Widget _buildPasswordField({
    required TextEditingController controller,
    required bool obscure,
    required VoidCallback onToggle,
    String label = 'Password',
  }) {
    return AuthInputField(
      label: label,
      placeholder: 'Enter password',
      controller: controller,
      obscureText: obscure,
      suffixIcon: IconButton(
        onPressed: onToggle,
        icon: Icon(
          obscure ? Icons.visibility_off_rounded : Icons.visibility_rounded,
          color: const Color(0xFF616161),
          size: 22,
        ),
      ),
    );
  }

  Widget _buildBottomToggle() {
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        Text(
          _isSignUp ? 'Already have an account? ' : "Don't have an account? ",
          style: const TextStyle(
            color: Color(0xFF9E9E9E),
            fontSize: 14,
          ),
        ),
        GestureDetector(
          onTap: () {
            setState(() {
              _isSignUp = !_isSignUp;
              _isLoading = false;
            });
          },
          child: ShaderMask(
            shaderCallback: (bounds) => const LinearGradient(
              colors: [Color(0xFFFF9966), Color(0xFFFF6B9D)],
            ).createShader(bounds),
            child: Text(
              _isSignUp ? 'Log In' : 'Sign Up',
              style: const TextStyle(
                color: Colors.white,
                fontSize: 14,
                fontWeight: FontWeight.bold,
              ),
            ),
          ),
        ),
      ],
    );
  }
}
