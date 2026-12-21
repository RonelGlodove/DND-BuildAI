
<<<<<<< HEAD
import 'dart:async';
import 'dart:io';
import 'package:flutter/material.dart';
import 'package:internet_connection_checker_plus/internet_connection_checker_plus.dart';

class LoadingScreen extends StatefulWidget {
  const LoadingScreen({super.key});
=======
import 'package:material_ui/material_ui.dart';
import 'package:internet_connection_checker_plus/internet_connection_checker_plus.dart';

import '../theme/app_colors.dart';
import 'login.dart';


class LoadingScreen extends StatefulWidget {
  final Future<bool> Function()? internetCheck;

  LoadingScreen({
    super.key,
    this.internetCheck,
  });
>>>>>>> origin/master

  @override
  State<LoadingScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<LoadingScreen>
    with SingleTickerProviderStateMixin {

  late AnimationController _loadingController;
<<<<<<< HEAD

  bool _isChecking = true;
  bool _hasInternet = false;
=======
  bool _isCheckingInternet = true;
  bool _hasInternet = false;
  String? _connectionError;
>>>>>>> origin/master

  @override
  void initState() {
    super.initState();

    _loadingController = AnimationController(
      vsync: this,
<<<<<<< HEAD
      duration: const Duration(milliseconds: 1200),
    )..repeat();

    _checkInternet();
  }

  Future<bool> _hasConnection() async {
    try {
      final result = await InternetAddress.lookup(
        'google.com',
      ).timeout(const Duration(seconds: 5));

      return result.isNotEmpty &&
          result.first.rawAddress.isNotEmpty;
    } on SocketException {
      return false;
    } on TimeoutException {
      return false;
    }
  }

Future<void> _checkInternet() async {
  if (!mounted) return;

  setState(() {
    _isChecking = true;
    _hasInternet = false;
  });

  final connected =
      await InternetConnection().hasInternetAccess;

  if (!mounted) return;

  setState(() {
    _isChecking = false;
    _hasInternet = connected;
  });

  if (connected) {
    await Future.delayed(
      const Duration(milliseconds: 1200),
    );

    if (!mounted) return;

    // Check user authentication here.
    // Logged in     -> MenuScreen
    // Not logged in -> LoginScreen
  }
}
=======
      duration: Duration(seconds: 3),
    );

    _checkInternet(isInitial: true);
  }

  Future<void> _checkInternet({bool isInitial = false}) async {
    if (_isCheckingInternet && !isInitial) return;

    if (!isInitial) {
      setState(() {
        _isCheckingInternet = true;
        _hasInternet = false;
        _connectionError = null;
      });
    }

    final loadingAnimation = _loadingController.forward(from: 0);

    try {
      final checkInternet = widget.internetCheck;
      final hasInternet = checkInternet == null
          ? await InternetConnection().hasInternetAccess
          : await checkInternet();

      if (!mounted) return;

      setState(() {
        _isCheckingInternet = false;
        _hasInternet = hasInternet;
      });

      if (!hasInternet) {
        _loadingController.stop();
        return;
      }

      await loadingAnimation;
      if (!mounted) return;

      Navigator.pushReplacement(
        context,
        MaterialPageRoute(
          builder: (context) => LoginScreen(),
        ),
      );
    } on Exception catch (error) {
      if (!mounted) return;
      _loadingController.stop();
      setState(() {
        _isCheckingInternet = false;
        _hasInternet = false;
        _connectionError = error.toString();
      });
    }
  }
>>>>>>> origin/master

  @override
  void dispose() {
    _loadingController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
<<<<<<< HEAD
    return Scaffold(
      backgroundColor: Colors.black,
      body: SafeArea(
        child: Column(
          children: [
            const Spacer(flex: 3),

            // Construction wireframe logo
            const SizedBox(
              height: 190,
              width: 230,
              child: CustomPaint(
                painter: ConstructionLogoPainter(),
              ),
            ),

            const SizedBox(height: 30),

            // App name
            RichText(
              text: const TextSpan(
                style: TextStyle(
                  fontSize: 32,
                  fontWeight: FontWeight.w400,
                  letterSpacing: -1,
                ),
                children: [
                  TextSpan(
                    text: 'DND Build',
                    style: TextStyle(color: Colors.white),
                  ),
                  TextSpan(
                    text: 'AI',
                    style: TextStyle(color: Color(0xFF00C9AE)),
                  ),
                ],
              ),
            ),

            const SizedBox(height: 7),

            const Text(
              'DND CONSTRUCTION AND SERVICES',
              style: TextStyle(
                color: Colors.white60,
                fontSize: 9,
                letterSpacing: 2.2,
              ),
            ),

            const SizedBox(height: 22),

            const Text(
              'AI-Powered Construction Management',
              style: TextStyle(
                color: Colors.white70,
                fontSize: 13,
              ),
            ),

            const SizedBox(height: 38),

            // Animated loading bar
            AnimatedBuilder(
              animation: _loadingController,
              builder: (context, child) {
                return SizedBox(
                  width: 100,
                  height: 3,
                  child: Stack(
                    children: [
                      Container(
                        decoration: BoxDecoration(
                          color: Colors.white24,
                          borderRadius: BorderRadius.circular(5),
                        ),
                      ),
                      FractionallySizedBox(
                        widthFactor: _isChecking
                            ? 0.5
                            : _hasInternet
                                ? 1.0
                                : 0.35 +
                                    (_loadingController.value * 0.15),
                        child: Container(
                          decoration: BoxDecoration(
                            color: const Color(0xFF00C9AE),
                            borderRadius: BorderRadius.circular(5),
                          ),
=======
    final colors = AppColors.of(context);
    return Scaffold(
      backgroundColor: colors.background,
      body: SafeArea(
        child: LayoutBuilder(
          builder: (context, constraints) {
            final screenWidth = constraints.maxWidth;
            final screenHeight = constraints.maxHeight;

          final logoWidth = (screenWidth * 0.58).clamp(190.0, 280.0);
          final logoHeight = logoWidth * 0.83;
          final barWidth = screenWidth * 0.65;

          return SizedBox(
            width: double.infinity,
            height: double.infinity,
            child: Column(
              children: [
                Spacer(flex: 3),

                // Construction wireframe logo
                SizedBox(
                  height: logoHeight,
                  width: logoWidth,
                  child: CustomPaint(
                    painter: ConstructionLogoPainter(colors),
                  ),
                ),

                SizedBox(height: screenHeight * 0.035),

                // App name
                RichText(
                  text: TextSpan(
                    style: TextStyle(
                      fontSize: (screenWidth * 0.09).clamp(30.0, 40.0),
                      fontWeight: FontWeight.w400,
                      letterSpacing: -1,
                    ),
                    children: [
                      TextSpan(
                        text: 'DND Build',
                        style: TextStyle(color: colors.text),
                      ),
                      TextSpan(
                        text: 'AI',
                        style: TextStyle(
                          color: colors.primary,
>>>>>>> origin/master
                        ),
                      ),
                    ],
                  ),
<<<<<<< HEAD
                );
              },
            ),

            const SizedBox(height: 18),

            // Internet connection message
            if (!_isChecking && !_hasInternet)
              GestureDetector(
                onTap: _checkInternet,
                child: const Text(
                  'Check your Internet Connection',
                  style: TextStyle(
                    color: Color(0xFF00C9AE),
                    fontSize: 12,
                    letterSpacing: 0.3,
                  ),
                ),
              ),

            const Spacer(flex: 3),

            const Text(
              'BUILT FOR DND. DESIGNED AROUND YOU.',
              style: TextStyle(
                color: Colors.white38,
                fontSize: 9,
                letterSpacing: 0.7,
              ),
            ),

            const SizedBox(height: 25),
          ],
=======
                ),

                SizedBox(height: 8),

                Text(
                  'DND CONSTRUCTION AND SERVICES',
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    color: colors.textSecondary,
                    fontSize: 10,
                    letterSpacing: 2.2,
                  ),
                ),

                SizedBox(height: screenHeight * 0.035),

                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 16),
                  child: Text(
                    'AI-Powered Construction Management',
                    textAlign: TextAlign.center,
                    style: TextStyle(
                      color: colors.textSecondary,
                      fontSize: (screenWidth * 0.037).clamp(13.0, 17.0),
                    ),
                  ),
                ),

                SizedBox(height: screenHeight * 0.045),

                // Responsive animated loading bar
                AnimatedBuilder(
                  animation: _loadingController,
                  builder: (context, child) {
                    return SizedBox(
                      width: barWidth,
                      height: 5,
                      child: Stack(
                        children: [
                          Container(
                            decoration: BoxDecoration(
                              color: colors.surfaceLight,
                              borderRadius: BorderRadius.circular(10),
                            ),
                          ),
                          FractionallySizedBox(
                            widthFactor: _loadingController.value,
                            child: Container(
                              decoration: BoxDecoration(
                                color: colors.primary,
                                borderRadius: BorderRadius.circular(10),
                              ),
                            ),
                          ),
                        ],
                      ),
                    );
                  },
                ),

                SizedBox(height: 20),

                if (_isCheckingInternet)
                  Text(
                    'Checking internet connection...',
                    style: TextStyle(
                      color: colors.textSecondary,
                      fontSize: 12,
                    ),
                  )
                else if (_hasInternet)
                  Text(
                    'Internet connected. Opening login...',
                    style: TextStyle(
                      color: colors.textSecondary,
                      fontSize: 12,
                    ),
                  )
                else
                  GestureDetector(
                    onTap: () => _checkInternet(),
                    child: Text(
                      _connectionError == null
                          ? 'No internet connection. Tap to retry.'
                          : 'Could not check internet: $_connectionError. Tap to retry.',
                      textAlign: TextAlign.center,
                      style: TextStyle(
                        color: colors.primary,
                        fontSize: 12,
                      ),
                    ),
                  ),

                Spacer(flex: 3),

                Padding(
                  padding: EdgeInsets.symmetric(horizontal: 12),
                  child: Text(
                    'BUILT FOR DND. DESIGNED AROUND YOU.',
                    textAlign: TextAlign.center,
                    style: TextStyle(
                      color: colors.textSecondary,
                      fontSize: 10,
                      letterSpacing: 0.8,
                    ),
                  ),
                ),

                SizedBox(height: 20),
              ],
            ),
          );
          },
>>>>>>> origin/master
        ),
      ),
    );
  }
}

// 3D Construction Wireframe
class ConstructionLogoPainter extends CustomPainter {
<<<<<<< HEAD
  const ConstructionLogoPainter();
=======
  final AppPalette colors;

  const ConstructionLogoPainter(this.colors);
>>>>>>> origin/master

  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
<<<<<<< HEAD
      ..color = Colors.white38
=======
      ..color = colors.textSecondary
>>>>>>> origin/master
      ..strokeWidth = 0.8
      ..style = PaintingStyle.stroke;

    final cyanPaint = Paint()
<<<<<<< HEAD
      ..color = const Color(0xFF00C9AE)
=======
      ..color = colors.primary
>>>>>>> origin/master
      ..strokeWidth = 1.1
      ..style = PaintingStyle.stroke;

    final path = Path()
      ..moveTo(size.width * 0.50, size.height * 0.03)
      ..lineTo(size.width * 0.06, size.height * 0.25)
      ..lineTo(size.width * 0.06, size.height * 0.83)
      ..lineTo(size.width * 0.50, size.height * 0.99)
      ..lineTo(size.width * 0.94, size.height * 0.83)
      ..lineTo(size.width * 0.94, size.height * 0.25)
      ..close();

    canvas.drawPath(path, paint);

    canvas.drawLine(
      Offset(size.width * 0.50, size.height * 0.03),
      Offset(size.width * 0.50, size.height * 0.62),
      paint,
    );

    canvas.drawLine(
      Offset(size.width * 0.06, size.height * 0.83),
      Offset(size.width * 0.50, size.height * 0.62),
      paint,
    );

    canvas.drawLine(
      Offset(size.width * 0.94, size.height * 0.83),
      Offset(size.width * 0.50, size.height * 0.62),
      paint,
    );

    // Door / construction opening
    final door = Path()
      ..moveTo(size.width * 0.15, size.height * 0.70)
      ..lineTo(size.width * 0.15, size.height * 0.44)
      ..lineTo(size.width * 0.36, size.height * 0.34)
      ..lineTo(size.width * 0.36, size.height * 0.59);

    canvas.drawPath(door, paint);

    // 360-degree cyan circular outline
    canvas.drawOval(
      Rect.fromCenter(
        center: Offset(size.width * 0.50, size.height * 0.72),
        width: size.width * 0.92,
        height: size.height * 0.26,
      ),
      cyanPaint,
    );
  }

  @override
<<<<<<< HEAD
  bool shouldRepaint(covariant CustomPainter oldDelegate) {
    return false;
=======
  bool shouldRepaint(covariant ConstructionLogoPainter oldDelegate) {
    return colors.primary != oldDelegate.colors.primary ||
        colors.textSecondary != oldDelegate.colors.textSecondary;
>>>>>>> origin/master
  }
}
