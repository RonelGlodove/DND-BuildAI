import 'package:material_ui/material_ui.dart';

import '../../Widgets/client_bottom_nav.dart';
import '../../Widgets/client_widgets.dart';
import '../../Widgets/design_widgets.dart';
import '../../theme/app_colors.dart';
import 'client_workflow.dart';
import 'inquiry_status.dart';
import 'project_progress.dart';

class ClientNotificationsScreen extends StatelessWidget {
  final ValueChanged<int>? onNavigate;

  const ClientNotificationsScreen({super.key, this.onNavigate});

  @override
  Widget build(BuildContext context) {
    final c = AppColors.of(context);

    return Scaffold(
      backgroundColor: c.background,
      body: Column(
        children: [
          const ScreenHeader(
            eyebrow: 'CLIENT · INBOX',
            title: 'Notifications',
          ),
          Expanded(
            child: ListView(
              physics: const BouncingScrollPhysics(),
              padding: const EdgeInsets.fromLTRB(15, 16, 15, 20),
              children: [
                Text(
                  'Recent updates',
                  style: TextStyle(
                    color: c.text,
                    fontSize: 13,
                    fontWeight: FontWeight.w600,
                  ),
                ),
                const SizedBox(height: 12),
                _notification(
                  context,
                  icon: Icons.mark_email_unread_outlined,
                  title: 'Your inquiry is being reviewed',
                  detail: 'INQ-026-014 · Today',
                  onTap: () => Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (_) =>
                          InquiryStatusScreen(onNavigate: onNavigate),
                    ),
                  ),
                ),
                const SizedBox(height: 9),
                _notification(
                  context,
                  icon: Icons.receipt_long_outlined,
                  title: 'Your quotation is ready',
                  detail: 'Rivera Residence · Revision 02',
                  onTap: () => Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (_) =>
                          EstimateQuotationScreen(onNavigate: onNavigate),
                    ),
                  ),
                ),
                const SizedBox(height: 9),
                _notification(
                  context,
                  icon: Icons.construction_outlined,
                  title: 'A new site progress update is available',
                  detail: 'Rivera Residence · 09 Nov',
                  onTap: () => Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (_) =>
                          ProjectProgressScreen(onNavigate: onNavigate),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
      bottomNavigationBar: ClientBottomNav(
        currentIndex: 3,
        onTap: onNavigate ??
            (_) => Navigator.of(context).popUntil((route) => route.isFirst),
      ),
    );
  }

  Widget _notification(
    BuildContext context, {
    required IconData icon,
    required String title,
    required String detail,
    required VoidCallback onTap,
  }) {
    final c = AppColors.of(context);

    return AppCard(
      onTap: onTap,
      padding: const EdgeInsets.all(13),
      child: Row(
        children: [
          Icon(icon, size: 18, color: c.primary),
          const SizedBox(width: 11),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: TextStyle(
                    color: c.text,
                    fontSize: 9,
                    fontWeight: FontWeight.w500,
                  ),
                ),
                const SizedBox(height: 5),
                Text(
                  detail,
                  style: TextStyle(color: c.textSecondary, fontSize: 8),
                ),
              ],
            ),
          ),
          Icon(Icons.chevron_right, size: 17, color: c.textSecondary),
        ],
      ),
    );
  }
}
