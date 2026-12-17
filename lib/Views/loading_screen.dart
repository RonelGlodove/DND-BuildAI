
import 'dart:async';
import 'dart:io';
import 'package:flutter/material.dart';
import 'package:internet_connection_checker_plus/internet_connection_checker_plus.dart';

class LoadingScreen extends StatefulWidget {
  const LoadingScreen({super.key});

  @override
  State<LoadingScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<LoadingScreen>
    with SingleTickerProviderStateMixin {

  late AnimationController _loadingController;

  bool _isChecking = true;
  bool _hasInternet = false;

  @override
  void initState() {
    super.initState();

    _loadingController = AnimationController(
      vsync: this,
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

  @override
  void dispose() {
    _loadingController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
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
                        ),
                      ),
                    ],
                  ),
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
        ),
      ),
    );
  }
}

// 3D Construction Wireframe
class ConstructionLogoPainter extends CustomPainter {
  const ConstructionLogoPainter();

  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = Colors.white38
      ..strokeWidth = 0.8
      ..style = PaintingStyle.stroke;

    final cyanPaint = Paint()
      ..color = const Color(0xFF00C9AE)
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
  bool shouldRepaint(covariant CustomPainter oldDelegate) {
    return false;
  }
}
