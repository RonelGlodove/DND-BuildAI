
import 'package:material_ui/material_ui.dart';
import '../theme/app_colors.dart';

class RegistrationScreen extends StatefulWidget {
  const RegistrationScreen({super.key});

  @override
  State<RegistrationScreen> createState() =>
      _RegistrationScreenState();
}

class _RegistrationScreenState extends State<RegistrationScreen> {
  final _formKey = GlobalKey<FormState>();

  final _nameController = TextEditingController();
  final _emailController = TextEditingController();
  final _mobileController = TextEditingController();
  final _passwordController = TextEditingController();
  final _confirmPasswordController = TextEditingController();

  bool _obscurePassword = true;
  bool _obscureConfirmPassword = true;
  bool _agreeToTerms = false;

  @override
  void dispose() {
    _nameController.dispose();
    _emailController.dispose();
    _mobileController.dispose();
    _passwordController.dispose();
    _confirmPasswordController.dispose();
    super.dispose();
  }

  void _showMessage(String message) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(message),
        backgroundColor: AppColors.darkSurfaceLight,
        behavior: SnackBarBehavior.floating,
      ),
    );
  }

  void _registerAccount() {
    if (!_formKey.currentState!.validate()) {
      return;
    }

    if (!_agreeToTerms) {
      _showMessage(
        'Please agree to the Terms of Service and Privacy Policy.',
      );
      return;
    }

    // Connect client registration to Django backend here.
    _showMessage(
      'Registration is not connected to the backend yet.',
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.darkBackground,
      body: SafeArea(
        child: LayoutBuilder(
          builder: (context, constraints) {
            final screenWidth = constraints.maxWidth;

            return SingleChildScrollView(
              child: ConstrainedBox(
                constraints: BoxConstraints(
                  minHeight: constraints.maxHeight,
                ),
                child: Padding(
                  padding: EdgeInsets.symmetric(
                    horizontal: screenWidth * 0.037,
                    vertical: 12,
                  ),
                  child: Form(
                    key: _formKey,
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [

                        // Header
                        Row(
                          crossAxisAlignment: CrossAxisAlignment.center,
                          children: [
                            IconButton(
                              onPressed: () {
                                Navigator.maybePop(context);
                              },
                              icon: const Icon(
                                Icons.arrow_back,
                                color: AppColors.darkText,
                                size: 22,
                              ),
                              padding: EdgeInsets.zero,
                              constraints: const BoxConstraints(
                                minWidth: 32,
                                minHeight: 40,
                              ),
                            ),

                            const SizedBox(width: 8),

                            const Expanded(
                              child: Column(
                                crossAxisAlignment:
                                    CrossAxisAlignment.start,
                                children: [
                                  Text(
                                    'CLIENT REGISTRATION',
                                    style: TextStyle(
                                      color: AppColors.darkTextSecondary,
                                      fontSize: 9,
                                      letterSpacing: 1.7,
                                      fontWeight: FontWeight.w600,
                                    ),
                                  ),
                                  SizedBox(height: 3),
                                  Text(
                                    'Create your account',
                                    style: TextStyle(
                                      color: AppColors.darkText,
                                      fontSize: 19,
                                      fontWeight: FontWeight.w400,
                                    ),
                                  ),
                                ],
                              ),
                            ),

                            IconButton(
                              onPressed: () {
                                showAboutDialog(
                                  context: context,
                                  applicationName: 'DND BuildAI',
                                  applicationVersion: '1.0.0',
                                  applicationLegalese:
                                      'DND Construction and Services',
                                );
                              },
                              icon: const Icon(
                                Icons.more_horiz,
                                color: AppColors.darkText,
                              ),
                            ),
                          ],
                        ),

                        const SizedBox(height: 24),

                        // Hero section
                        Row(
                          crossAxisAlignment: CrossAxisAlignment.center,
                          children: [
                            Expanded(
                              flex: 6,
                              child: Column(
                                crossAxisAlignment:
                                    CrossAxisAlignment.start,
                                children: [
                                  Text(
                                    'A clearer way to build.',
                                    style: TextStyle(
                                      color: AppColors.darkText,
                                      fontSize: (screenWidth * 0.061)
                                          .clamp(20.0, 25.0),
                                      fontWeight: FontWeight.w700,
                                      height: 1.2,
                                      letterSpacing: -0.5,
                                    ),
                                  ),

                                  const SizedBox(height: 10),

                                  const Text(
                                    'Connect with DND from the first idea to the final finish.',
                                    style: TextStyle(
                                      color: AppColors.darkTextSecondary,
                                      fontSize: 11,
                                      height: 1.5,
                                    ),
                                  ),
                                ],
                              ),
                            ),

                            const SizedBox(width: 8),

                            // Construction logo
                            Expanded(
                              flex: 3,
                              child: Image.asset(
                                'assets/images/icon.png',
                                height: screenWidth * 0.27,
                                fit: BoxFit.contain,
                              ),
                            ),
                          ],
                        ),

                        const SizedBox(height: 22),

                        // Full name
                        _buildLabel('Full name'),

                        const SizedBox(height: 7),

                        TextFormField(
                          controller: _nameController,
                          textCapitalization:
                              TextCapitalization.words,
                          textInputAction: TextInputAction.next,
                          style: _fieldTextStyle(),
                          decoration: _inputDecoration(
                            hint: 'Enter your full name',
                          ),
                          validator: (value) {
                            if (value == null ||
                                value.trim().isEmpty) {
                              return 'Please enter your full name.';
                            }

                            if (value.trim().length < 2) {
                              return 'Please enter a valid name.';
                            }

                            return null;
                          },
                        ),

                        const SizedBox(height: 16),

                        // Email
                        _buildLabel('Email address'),

                        const SizedBox(height: 7),

                        TextFormField(
                          controller: _emailController,
                          keyboardType:
                              TextInputType.emailAddress,
                          textInputAction: TextInputAction.next,
                          style: _fieldTextStyle(),
                          decoration: _inputDecoration(
                            hint: 'Enter your email address',
                            icon: Icons.mail_outline,
                          ),
                          validator: (value) {
                            if (value == null ||
                                value.trim().isEmpty) {
                              return 'Please enter your email address.';
                            }

                            final emailRegex = RegExp(
                              r'^[^@\s]+@[^@\s]+\.[^@\s]+$',
                            );

                            if (!emailRegex.hasMatch(value.trim())) {
                              return 'Please enter a valid email address.';
                            }

                            return null;
                          },
                        ),

                        const SizedBox(height: 16),

                        // Mobile number
                        _buildLabel('Mobile number'),

                        const SizedBox(height: 7),

                        TextFormField(
                          controller: _mobileController,
                          keyboardType: TextInputType.phone,
                          textInputAction: TextInputAction.next,
                          style: _fieldTextStyle(),
                          decoration: _inputDecoration(
                            hint: '09XXXXXXXXX',
                          ),
                          validator: (value) {
                            if (value == null ||
                                value.trim().isEmpty) {
                              return 'Please enter your mobile number.';
                            }

                            final mobile = value.replaceAll(
                              RegExp(r'[\s-]'),
                              '',
                            );

                            if (!RegExp(r'^09\d{9}$')
                                .hasMatch(mobile)) {
                              return 'Enter a valid 11-digit mobile number.';
                            }

                            return null;
                          },
                        ),

                        const SizedBox(height: 7),

                        const Text(
                          'For your client record. No SMS alerts are sent.',
                          style: TextStyle(
                            color: AppColors.darkTextSecondary,
                            fontSize: 10,
                          ),
                        ),

                        const SizedBox(height: 18),

                        // Password
                        _buildLabel('Password'),

                        const SizedBox(height: 7),

                        TextFormField(
                          controller: _passwordController,
                          obscureText: _obscurePassword,
                          textInputAction: TextInputAction.next,
                          style: _fieldTextStyle(),
                          decoration: _inputDecoration(
                            hint: 'Create a password',
                            icon: _obscurePassword
                                ? Icons.visibility_off_outlined
                                : Icons.visibility_outlined,
                            onIconPressed: () {
                              setState(() {
                                _obscurePassword =
                                    !_obscurePassword;
                              });
                            },
                          ),
                          validator: (value) {
                            if (value == null || value.isEmpty) {
                              return 'Please create a password.';
                            }

                            if (value.length < 8) {
                              return 'Password must contain at least 8 characters.';
                            }

                            final hasLetter =
                                RegExp(r'[A-Za-z]').hasMatch(value);

                            final hasNumber =
                                RegExp(r'[0-9]').hasMatch(value);

                            if (!hasLetter || !hasNumber) {
                              return 'Use both letters and numbers.';
                            }

                            return null;
                          },
                        ),

                        const SizedBox(height: 7),

                        const Text(
                          'At least 8 characters, with letters and numbers.',
                          style: TextStyle(
                            color: AppColors.darkTextSecondary,
                            fontSize: 10,
                          ),
                        ),

                        const SizedBox(height: 18),

                        // Confirm password
                        _buildLabel('Confirm password'),

                        const SizedBox(height: 7),

                        TextFormField(
                          controller: _confirmPasswordController,
                          obscureText: _obscureConfirmPassword,
                          textInputAction: TextInputAction.done,
                          style: _fieldTextStyle(),
                          decoration: _inputDecoration(
                            hint: 'Confirm your password',
                            icon: _obscureConfirmPassword
                                ? Icons.visibility_off_outlined
                                : Icons.visibility_outlined,
                            onIconPressed: () {
                              setState(() {
                                _obscureConfirmPassword =
                                    !_obscureConfirmPassword;
                              });
                            },
                          ),
                          validator: (value) {
                            if (value == null || value.isEmpty) {
                              return 'Please confirm your password.';
                            }

                            if (value != _passwordController.text) {
                              return 'Passwords do not match.';
                            }

                            return null;
                          },
                        ),

                        const SizedBox(height: 16),

                        // Terms and privacy agreement
                        Row(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            SizedBox(
                              width: 23,
                              height: 23,
                              child: Checkbox(
                                value: _agreeToTerms,
                                activeColor: AppColors.primary,
                                checkColor: Colors.black,
                                side: const BorderSide(
                                  color: AppColors.primary,
                                  width: 1.5,
                                ),
                                shape: RoundedRectangleBorder(
                                  borderRadius:
                                      BorderRadius.circular(3),
                                ),
                                onChanged: (value) {
                                  setState(() {
                                    _agreeToTerms = value ?? false;
                                  });
                                },
                              ),
                            ),

                            const SizedBox(width: 7),

                            Expanded(
                              child: Wrap(
                                children: [
                                  const Text(
                                    'I agree to the ',
                                    style: TextStyle(
                                      color: AppColors.darkTextSecondary,
                                      fontSize: 10,
                                      height: 1.5,
                                    ),
                                  ),

                                  GestureDetector(
                                    onTap: () {
                                      _showMessage(
                                        'Terms of Service will be available soon.',
                                      );
                                    },
                                    child: const Text(
                                      'Terms of Service',
                                      style: TextStyle(
                                        color: AppColors.darkText,
                                        fontSize: 10,
                                        decoration:
                                            TextDecoration.underline,
                                      ),
                                    ),
                                  ),

                                  const Text(
                                    ' and ',
                                    style: TextStyle(
                                      color: AppColors.darkTextSecondary,
                                      fontSize: 10,
                                    ),
                                  ),

                                  GestureDetector(
                                    onTap: () {
                                      _showMessage(
                                        'Privacy Policy will be available soon.',
                                      );
                                    },
                                    child: const Text(
                                      'Privacy Policy',
                                      style: TextStyle(
                                        color: AppColors.darkText,
                                        fontSize: 10,
                                        decoration:
                                            TextDecoration.underline,
                                      ),
                                    ),
                                  ),

                                  const Text(
                                    ' of DND Construction and Services.',
                                    style: TextStyle(
                                      color: AppColors.darkTextSecondary,
                                      fontSize: 10,
                                      height: 1.5,
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          ],
                        ),

                        const SizedBox(height: 20),

                        // Create account button
                        SizedBox(
                          height: 45,
                          width: double.infinity,
                          child: ElevatedButton(
                            onPressed: _registerAccount,
                            style: ElevatedButton.styleFrom(
                              backgroundColor: AppColors.primary,
                              foregroundColor: Colors.black,
                              elevation: 0,
                              shape: RoundedRectangleBorder(
                                borderRadius:
                                    BorderRadius.circular(7),
                              ),
                            ),
                            child: const Text(
                              'Create client account',
                              style: TextStyle(
                                fontSize: 13,
                                fontWeight: FontWeight.w500,
                              ),
                            ),
                          ),
                        ),

                        const SizedBox(height: 20),

                        // Sign in link
                        Center(
                          child: Wrap(
                            alignment: WrapAlignment.center,
                            children: [
                              const Text(
                                'Already have an account? ',
                                style: TextStyle(
                                  color: AppColors.darkTextSecondary,
                                  fontSize: 11,
                                ),
                              ),

                              GestureDetector(
                                onTap: () {
                                  Navigator.maybePop(context);
                                },
                                child: const Text(
                                  'Sign in',
                                  style: TextStyle(
                                    color: AppColors.darkText,
                                    fontSize: 11,
                                    fontWeight: FontWeight.w500,
                                  ),
                                ),
                              ),
                            ],
                          ),
                        ),

                        const SizedBox(height: 15),
                      ],
                    ),
                  ),
                ),
              ),
            );
          },
        ),
      ),
    );
  }

  // Label widget
  Widget _buildLabel(String label) {
    return Text(
      label,
      style: const TextStyle(
        color: AppColors.darkText,
        fontSize: 11,
        fontWeight: FontWeight.w400,
      ),
    );
  }

  // Text field style
  TextStyle _fieldTextStyle() {
    return const TextStyle(
      color: AppColors.darkText,
      fontSize: 12,
    );
  }

  // Reusable input decoration
  InputDecoration _inputDecoration({
    required String hint,
    IconData? icon,
    VoidCallback? onIconPressed,
  }) {
    return InputDecoration(
      hintText: hint,
      hintStyle: const TextStyle(
        color: AppColors.darkTextSecondary,
        fontSize: 12,
      ),
      filled: true,
      fillColor: AppColors.darkSurface,
      contentPadding: const EdgeInsets.symmetric(
        horizontal: 12,
        vertical: 15,
      ),
      suffixIcon: icon != null
          ? IconButton(
              onPressed: onIconPressed,
              icon: Icon(
                icon,
                color: AppColors.darkTextSecondary,
                size: 19,
              ),
            )
          : null,
      enabledBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(9),
        borderSide: const BorderSide(
          color: AppColors.darkBorder,
          width: 1,
        ),
      ),
      focusedBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(9),
        borderSide: const BorderSide(
          color: AppColors.primary,
          width: 1.2,
        ),
      ),
      errorBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(9),
        borderSide: const BorderSide(
          color: AppColors.error,
          width: 1,
        ),
      ),
      focusedErrorBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(9),
        borderSide: const BorderSide(
          color: AppColors.error,
          width: 1.2,
        ),
      ),
    );
  }
}
