
import 'package:material_ui/material_ui.dart';
import '../theme/app_colors.dart';
import 'login.dart';


class LoadingScreen extends StatefulWidget {
  const LoadingScreen({super.key});

  @override
  State<LoadingScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<LoadingScreen>
    with SingleTickerProviderStateMixin {

  late AnimationController _loadingController;

  @override
  void initState() {
    super.initState();

    _loadingController = AnimationController(
      vsync: this,
      duration: const Duration(seconds: 3),
    );

    _loadingController.forward().whenComplete(() {
      if (!mounted) return;
      Navigator.pushReplacement(
        context,
        MaterialPageRoute(
          builder: (context) => const LoginScreen(),
        ),
      );
    });
  }

  @override
  void dispose() {
    _loadingController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.darkBackground,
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
                const Spacer(flex: 3),

                // Construction wireframe logo
                SizedBox(
                  height: logoHeight,
                  width: logoWidth,
                  child: const CustomPaint(
                    painter: ConstructionLogoPainter(),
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
                    children: const [
                      TextSpan(
                        text: 'DND Build',
                        style: TextStyle(color: AppColors.darkText),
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

                const SizedBox(height: 8),

                const Text(
                  'DND CONSTRUCTION AND SERVICES',
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    color: AppColors.darkTextSecondary,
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
                      color: AppColors.darkTextSecondary,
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
                              color: AppColors.darkSurfaceLight,
                              borderRadius: BorderRadius.circular(10),
                            ),
                          ),
                          FractionallySizedBox(
                            widthFactor: _loadingController.value,
                            child: Container(
                              decoration: BoxDecoration(
                                color: AppColors.primary,
                                borderRadius: BorderRadius.circular(10),
                              ),
                            ),
                          ),
                        ],
                      ),
                    );
                  },
                ),

                const SizedBox(height: 20),

                const Text(
                  'Loading...',
                  style: TextStyle(
                    color: AppColors.darkTextSecondary,
                    fontSize: 12,
                  ),
                ),

                const Spacer(flex: 3),

                const Padding(
                  padding: EdgeInsets.symmetric(horizontal: 12),
                  child: Text(
                    'BUILT FOR DND. DESIGNED AROUND YOU.',
                    textAlign: TextAlign.center,
                    style: TextStyle(
                      color: AppColors.darkTextSecondary,
                      fontSize: 10,
                      letterSpacing: 0.8,
                    ),
                  ),
                ),

                const SizedBox(height: 20),
              ],
            ),
          );
          },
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
      ..color = AppColors.darkTextSecondary
      ..strokeWidth = 0.8
      ..style = PaintingStyle.stroke;

    final cyanPaint = Paint()
      ..color = AppColors.primary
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
