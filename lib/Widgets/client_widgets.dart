import 'package:material_ui/material_ui.dart';

import '../../theme/app_colors.dart';

// Replace with your real assets (declare them in pubspec.yaml).
// RoomImage shows a placeholder icon when an asset is missing.
const String kSiteUpdateAsset = 'assets/images/site_flooring.jpg';
const String kOakLvpAsset = 'assets/images/oak_lvp.jpg';
const String kWarmPaintAsset = 'assets/images/warm_paint.jpg';
const String kOakSlatAsset = 'assets/images/oak_slat.jpg';
const String kLedDownlightAsset = 'assets/images/led_downlight.jpg';

/// 46048 -> ₱46,048.00
String formatPeso(double v) {
  final parts = v.toStringAsFixed(2).split('.');
  final whole = parts[0].replaceAllMapped(
    RegExp(r'\B(?=(\d{3})+(?!\d))'),
    (m) => ',',
  );
  return '₱$whole.${parts[1]}';
}

// ======================================================
// CARD
// ======================================================

class AppCard extends StatelessWidget {
  final Widget child;
  final EdgeInsetsGeometry padding;
  final Color? borderColor;
  final Color? color;
  final VoidCallback? onTap;
  final double radius;

  const AppCard({
    super.key,
    required this.child,
    this.padding = const EdgeInsets.all(14),
    this.borderColor,
    this.color,
    this.onTap,
    this.radius = 12,
  });

  @override
  Widget build(BuildContext context) {
    final c = AppColors.of(context);

    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(radius),
      child: Container(
        width: double.infinity,
        padding: padding,
        decoration: BoxDecoration(
          color: color ?? c.surface,
          borderRadius: BorderRadius.circular(radius),
          border: Border.all(color: borderColor ?? c.border.withOpacity(0.4)),
        ),
        child: child,
      ),
    );
  }
}

// ======================================================
// PILL / TAG
// ======================================================

class AppPill extends StatelessWidget {
  final String label;
  final Color color;
  final bool dot;

  const AppPill({
    super.key,
    required this.label,
    required this.color,
    this.dot = true,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
      decoration: BoxDecoration(
        color: color.withOpacity(0.15),
        borderRadius: BorderRadius.circular(20),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          if (dot) ...[
            Container(
              width: 4,
              height: 4,
              decoration: BoxDecoration(color: color, shape: BoxShape.circle),
            ),
            const SizedBox(width: 4),
          ],
          Text(label, style: TextStyle(color: color, fontSize: 8)),
        ],
      ),
    );
  }
}

// ======================================================
// KEY / VALUE ROW
// ======================================================

class KeyValueRow extends StatelessWidget {
  final String label;
  final String value;
  final Color? valueColor;
  final bool bold;
  final bool last;

  const KeyValueRow({
    super.key,
    required this.label,
    required this.value,
    this.valueColor,
    this.bold = false,
    this.last = false,
  });

  @override
  Widget build(BuildContext context) {
    final c = AppColors.of(context);

    return Padding(
      padding: EdgeInsets.only(bottom: last ? 0 : 10),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(label, style: TextStyle(color: c.textSecondary, fontSize: 9)),
          const SizedBox(width: 12),
          Flexible(
            child: Text(
              value,
              textAlign: TextAlign.right,
              style: TextStyle(
                color: valueColor ?? c.text,
                fontSize: 9,
                fontWeight: bold ? FontWeight.w600 : FontWeight.w500,
              ),
            ),
          ),
        ],
      ),
    );
  }
}

// ======================================================
// NOTE BOX  (neutral info line with leading icon)
// ======================================================

class NoteBox extends StatelessWidget {
  final String text;
  final IconData icon;
  final Color? iconColor;

  const NoteBox({
    super.key,
    required this.text,
    this.icon = Icons.info_outline,
    this.iconColor,
  });

  @override
  Widget build(BuildContext context) {
    final c = AppColors.of(context);

    return AppCard(
      padding: const EdgeInsets.all(12),
      radius: 10,
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Icon(icon, size: 14, color: iconColor ?? c.textSecondary),
          const SizedBox(width: 10),
          Expanded(
            child: Text(
              text,
              style: TextStyle(
                color: c.textSecondary,
                fontSize: 8,
                height: 1.4,
              ),
            ),
          ),
        ],
      ),
    );
  }
}

// ======================================================
// PROGRESS BAR
// ======================================================

class AppProgressBar extends StatelessWidget {
  final double value; // 0..1

  const AppProgressBar({super.key, required this.value});

  @override
  Widget build(BuildContext context) {
    final c = AppColors.of(context);

    return ClipRRect(
      borderRadius: BorderRadius.circular(10),
      child: LinearProgressIndicator(
        value: value,
        minHeight: 4,
        backgroundColor: c.border,
        valueColor: AlwaysStoppedAnimation<Color>(c.primary),
      ),
    );
  }
}

/// Shows the "coming soon" snackbar used across the client screens.
void showComingSoon(BuildContext context, String feature) {
  final c = AppColors.of(context);
  ScaffoldMessenger.of(context).showSnackBar(
    SnackBar(
      content: Text('$feature will be available soon.'),
      backgroundColor: c.surfaceLight,
      behavior: SnackBarBehavior.floating,
    ),
  );
}
