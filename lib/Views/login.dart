
import 'package:material_ui/material_ui.dart';
import '../theme/app_colors.dart';
import './client/menu.dart';
import 'register.dart';

class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  final TextEditingController _emailController =
      TextEditingController();

  final TextEditingController _passwordController =
      TextEditingController();

  bool _isClient = true;
  bool _rememberMe = true;
  bool _obscurePassword = true;

  @override
  void dispose() {
    _emailController.dispose();
    _passwordController.dispose();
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
                    horizontal: screenWidth * 0.043,
                    vertical: 18,
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: [

                      const SizedBox(height: 12),

                      // Company name - Top
                      const Text(
                        'DND CONSTRUCTION AND SERVICES',
                        textAlign: TextAlign.center,
                        style: TextStyle(
                          color: AppColors.darkTextSecondary,
                          fontSize: 9,
                          letterSpacing: 1.8,
                          fontWeight: FontWeight.w500,
                        ),
                      ),

                      const SizedBox(height: 28),

                      // Construction Logo
                      Center(
                        child: Image.asset(
                          'assets/images/icon.png',
                          width: screenWidth * 0.36,
                          height: screenWidth * 0.36,
                          fit: BoxFit.contain,
                        ),
                      ),

                      const SizedBox(height: 12),

                      // DND BuildAI
                      Center(
                        child: RichText(
                          text: const TextSpan(
                            style: TextStyle(
                              fontSize: 23,
                              fontWeight: FontWeight.w400,
                              letterSpacing: -0.8,
                            ),
                            children: [
                              TextSpan(
                                text: 'DND Build',
                                style: TextStyle(
                                  color: AppColors.darkText,
                                ),
                              ),
                              TextSpan(
                                text: 'AI',
                                style: TextStyle(
                                  color: AppColors.primary,
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),

                      const SizedBox(height: 7),

                      // Company subtitle
                      const Text(
                        'DND CONSTRUCTION AND SERVICES',
                        textAlign: TextAlign.center,
                        style: TextStyle(
                          color: AppColors.darkTextSecondary,
                          fontSize: 9,
                          letterSpacing: 1.7,
                        ),
                      ),

                      const SizedBox(height: 16),

                      // Tagline
                      const Text(
                        'Your space. Your project. All in one place.',
                        textAlign: TextAlign.center,
                        style: TextStyle(
                          color: AppColors.darkTextSecondary,
                          fontSize: 12,
                        ),
                      ),

                      const SizedBox(height: 26),

                      // Client / Administrator selector
                      Container(
                        height: 43,
                        padding: const EdgeInsets.all(4),
                        decoration: BoxDecoration(
                          color: AppColors.darkSurface,
                          borderRadius: BorderRadius.circular(9),
                        ),
                        child: Row(
                          children: [
                            _buildRoleButton(
                              title: 'Client',
                              isClient: true,
                            ),
                            _buildRoleButton(
                              title: 'Administrator',
                              isClient: false,
                            ),
                          ],
                        ),
                      ),

                      const SizedBox(height: 25),

                      // Email label
                      const Text(
                        'Email address',
                        style: TextStyle(
                          color: AppColors.darkText,
                          fontSize: 11,
                        ),
                      ),

                      const SizedBox(height: 7),

                      // Email field
                      TextField(
                        controller: _emailController,
                        keyboardType: TextInputType.emailAddress,
                        textInputAction: TextInputAction.next,
                        style: const TextStyle(
                          color: AppColors.darkText,
                          fontSize: 13,
                        ),
                        decoration: _inputDecoration(
                          hint: 'Email',
                          icon: Icons.mail_outline,
                        ),
                      ),

                      const SizedBox(height: 16),

                      // Password label
                      const Text(
                        'Password',
                        style: TextStyle(
                          color: AppColors.darkText,
                          fontSize: 11,
                        ),
                      ),

                      const SizedBox(height: 7),

                      // Password field
                      TextField(
                        controller: _passwordController,
                        obscureText: _obscurePassword,
                        textInputAction: TextInputAction.done,
                        style: const TextStyle(
                          color: AppColors.darkText,
                          fontSize: 13,
                        ),
                        decoration: _inputDecoration(
                          hint: 'Password',
                          icon: _obscurePassword
                              ? Icons.visibility_off_outlined
                              : Icons.visibility_outlined,
                          onIconPressed: () {
                            setState(() {
                              _obscurePassword = !_obscurePassword;
                            });
                          },
                        ),
                      ),

                      const SizedBox(height: 12),

                      // Remember me / Forgot password
                      Row(
                        children: [
                          SizedBox(
                            width: 24,
                            height: 24,
                            child: Checkbox(
                              value: _rememberMe,
                              activeColor: AppColors.primary,
                              checkColor: Colors.black,
                              side: const BorderSide(
                                color: AppColors.primary,
                                width: 1.5,
                              ),
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(3),
                              ),
                              onChanged: (value) {
                                setState(() {
                                  _rememberMe = value ?? false;
                                });
                              },
                            ),
                          ),

                          const SizedBox(width: 5),

                          const Text(
                            'Remember me',
                            style: TextStyle(
                              color: AppColors.darkTextSecondary,
                              fontSize: 11,
                            ),
                          ),

                          const Spacer(),

                          TextButton(
                            onPressed: () {
                              _showMessage(
                                'Forgot password feature coming soon.',
                              );
                            },
                            style: TextButton.styleFrom(
                              padding: EdgeInsets.zero,
                              minimumSize: Size.zero,
                              tapTargetSize:
                                  MaterialTapTargetSize.shrinkWrap,
                            ),
                            child: const Text(
                              'Forgot password?',
                              style: TextStyle(
                                color: AppColors.primary,
                                fontSize: 11,
                              ),
                            ),
                          ),
                        ],
                      ),

                      const SizedBox(height: 18),

                      // Sign in button
                      SizedBox(
                        height: 45,
                        child: ElevatedButton(
                          onPressed: _handleLogin,
                          style: ElevatedButton.styleFrom(
                            backgroundColor: AppColors.primary,
                            foregroundColor: Colors.black,
                            elevation: 0,
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(7),
                            ),
                          ),
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              const Icon(
                                Icons.arrow_forward,
                                size: 19,
                              ),
                              const SizedBox(width: 10),
                              Text(
                                'Sign in as ${_isClient ? 'client' : 'administrator'}',
                                style: const TextStyle(
                                  fontSize: 13,
                                  fontWeight: FontWeight.w500,
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),

                      const SizedBox(height: 22),

                      // Registration link
                      Center(
                        child: Wrap(
                          alignment: WrapAlignment.center,
                          children: [
                            const Text(
                              'New to DND? ',
                              style: TextStyle(
                                color: AppColors.darkTextSecondary,
                                fontSize: 11,
                              ),
                            ),

                            GestureDetector(
                              onTap: () {
                                Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) => const RegistrationScreen(),
      ),
    );
                              },
                              child: const Text(
                                'Create a client account',
                                style: TextStyle(
                                  color: AppColors.darkText,
                                  fontSize: 11,
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),

                      const SizedBox(height: 20),
                    ],
                  ),
                ),
              ),
            );
          },
        ),
      ),
    );
  }

  // Role selector button
  Widget _buildRoleButton({
    required String title,
    required bool isClient,
  }) {
    final isSelected = _isClient == isClient;

    return Expanded(
      child: GestureDetector(
        onTap: () {
          setState(() {
            _isClient = isClient;
          });
        },
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 180),
          alignment: Alignment.center,
          decoration: BoxDecoration(
            color: isSelected
                ? AppColors.darkSurfaceLight
                : Colors.transparent,
            borderRadius: BorderRadius.circular(7),
          ),
          child: Text(
            title,
            style: TextStyle(
              color: isSelected
                  ? AppColors.primary
                  : AppColors.darkTextSecondary,
              fontSize: 12,
              fontWeight: isSelected
                  ? FontWeight.w600
                  : FontWeight.w400,
            ),
          ),
        ),
      ),
    );
  }

  // Reusable text field decoration
  InputDecoration _inputDecoration({
    required String hint,
    required IconData icon,
    VoidCallback? onIconPressed,
  }) {
    return InputDecoration(
      hintText: hint,
      hintStyle: const TextStyle(
        color: AppColors.darkTextSecondary,
        fontSize: 13,
      ),
      filled: true,
      fillColor: AppColors.darkSurface,
      contentPadding: const EdgeInsets.symmetric(
        horizontal: 13,
        vertical: 14,
      ),
      suffixIcon: IconButton(
        onPressed: onIconPressed,
        icon: Icon(
          icon,
          color: AppColors.darkTextSecondary,
          size: 19,
        ),
      ),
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
    );
  }

  void _handleLogin() {
    Navigator.pushReplacement(
      context,
      MaterialPageRoute(
        builder: (context) => const MenuScreen(),
      ),
    );
  }
}
