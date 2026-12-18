import 'package:material_ui/material_ui.dart';

import '../../theme/app_colors.dart';
import '../../Widgets/client_bottom_nav.dart';
import 'client_notifications.dart';
import 'client_workflow.dart';
import 'inquiry.dart';
import 'project_progress.dart';
import 'room_upload.dart';

class MenuScreen extends StatefulWidget {
  final int initialIndex;
  final String displayName;

  const MenuScreen({
    super.key,
    this.initialIndex = 0,
    this.displayName = 'there',
  });

  @override
  State<MenuScreen> createState() => _MenuScreenState();
}

class _MenuScreenState extends State<MenuScreen> {
  late int _selectedIndex;

  @override
  void initState() {
    super.initState();
    _selectedIndex = widget.initialIndex >= 0 && widget.initialIndex < 4
        ? widget.initialIndex
        : 0;
  }

  void _onNavigationTap(int index) {
    Navigator.of(context).popUntil((route) => route.isFirst);
    setState(() {
      _selectedIndex = index;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.of(context).background,

      // Main screen content
      body: IndexedStack(
        index: _selectedIndex,
        children: [
          _HomeDashboard(
            displayName: widget.displayName,
            onNavigate: _onNavigationTap,
          ),
          RoomUploadScreen(onNavigate: _onNavigationTap),
          ProjectProgressScreen(onNavigate: _onNavigationTap),
          ClientNotificationsScreen(onNavigate: _onNavigationTap),
        ],
      ),

      // The selected destination owns its navigation bar; the dashboard
      // needs one here because its content is not a standalone screen.
      bottomNavigationBar: _selectedIndex == 0
          ? ClientBottomNav(
              currentIndex: _selectedIndex,
              onTap: _onNavigationTap,
            )
          : null,
    );
  }
}

// ======================================================
// HOME DASHBOARD
// ======================================================

class _HomeDashboard extends StatelessWidget {
  final String displayName;
  final ValueChanged<int> onNavigate;

  const _HomeDashboard({required this.displayName, required this.onNavigate});

  void _showComingSoon(BuildContext context, String feature) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text('$feature will be available soon.'),
        behavior: SnackBarBehavior.floating,
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      bottom: false,
      child: Column(
        children: [
          Padding(
            padding: const EdgeInsets.fromLTRB(15, 12, 15, 0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // Fixed dashboard header
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          'CLIENT WORKSPACE',
                          style: TextStyle(
                            color: AppColors.of(context).textSecondary,
                            fontSize: 9,
                            letterSpacing: 1.8,
                          ),
                        ),
                        SizedBox(height: 4),
                        Text(
                          'DND BuildAI',
                          style: TextStyle(
                            color: AppColors.of(context).text,
                            fontSize: 17,
                            fontWeight: FontWeight.w500,
                          ),
                        ),
                      ],
                    ),
                    IconButton(
                      onPressed: () {
                        _showComingSoon(context, 'Profile');
                      },
                      icon: Icon(
                        Icons.account_circle_outlined,
                        color: AppColors.of(context).text,
                        size: 23,
                      ),
                    ),
                  ],
                ),
                SizedBox(height: 13),
                Text(
                  'MONDAY, 09 NOVEMBER 2026',
                  style: TextStyle(
                    color: AppColors.of(context).textSecondary,
                    fontSize: 9,
                    letterSpacing: 0.7,
                  ),
                ),
                SizedBox(height: 6),
                Text(
                  'Good morning, $displayName.',
                  style: TextStyle(
                    color: AppColors.of(context).text,
                    fontSize: 20,
                    fontWeight: FontWeight.w600,
                  ),
                ),
                SizedBox(height: 5),
                Text(
                  "Here's where your project stands today.",
                  style: TextStyle(
                    color: AppColors.of(context).textSecondary,
                    fontSize: 11,
                  ),
                ),
              ],
            ),
          ),
          Expanded(
            child: SingleChildScrollView(
              physics: BouncingScrollPhysics(),
              padding: const EdgeInsets.fromLTRB(15, 17, 15, 25),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // ==========================================
                  // ACTIVE PROJECT
                  // ==========================================

                  InkWell(
                    onTap: () => Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (_) =>
                            ProjectProgressScreen(onNavigate: onNavigate),
                      ),
                    ),
                    borderRadius: BorderRadius.circular(15),
                    child: _buildProjectCard(context),
                  ),

                  SizedBox(height: 18),

                  // ==========================================
                  // WORKSPACE TITLE
                  // ==========================================
                  Text(
                    'Your workspace',
                    style: TextStyle(
                      color: AppColors.of(context).text,
                      fontSize: 13,
                      fontWeight: FontWeight.w600,
                    ),
                  ),

                  SizedBox(height: 12),

                  // ==========================================
                  // WORKSPACE GRID
                  // ==========================================
                  GridView.count(
                    crossAxisCount: 2,
                    shrinkWrap: true,
                    physics: NeverScrollableScrollPhysics(),
                    crossAxisSpacing: 9,
                    mainAxisSpacing: 9,
                    childAspectRatio: 2,

                    children: [
                      _workspaceCard(
                        context,
                        icon: Icons.add_box_outlined,
                        title: 'Submit Inquiry',
                        onTap: () {
                          Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder: (context) =>
                                  InquiryScreen(onNavigate: onNavigate),
                            ),
                          );
                        },
                      ),

                      _workspaceCard(
                        context,
                        icon: Icons.crop_free_rounded,
                        title: 'Design Visualization',
                        onTap: () => onNavigate(1),
                      ),

                      _workspaceCard(
                        context,
                        icon: Icons.calculate_outlined,
                        title: 'My Estimates & Quotations',
                        onTap: () => Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (_) =>
                                EstimateQuotationScreen(onNavigate: onNavigate),
                          ),
                        ),
                      ),

                      _workspaceCard(
                        context,
                        icon: Icons.edit_document,
                        title: 'Contracts',
                        onTap: () => Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (_) =>
                                ContractScreen(onNavigate: onNavigate),
                          ),
                        ),
                      ),

                      _workspaceCard(
                        context,
                        icon: Icons.calendar_month_outlined,
                        title: 'Project Schedule',
                        onTap: () => Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (_) =>
                                ProjectProgressScreen(onNavigate: onNavigate),
                          ),
                        ),
                      ),

                      _workspaceCard(
                        context,
                        icon: Icons.notifications_none,
                        title: 'Notifications',
                        onTap: () => onNavigate(3),
                      ),
                    ],
                  ),

                  SizedBox(height: 16),

                  // ==========================================
                  // LATEST NOTIFICATION
                  // ==========================================
                  InkWell(
                    onTap: () => Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (_) =>
                            EstimateQuotationScreen(onNavigate: onNavigate),
                      ),
                    ),
                    borderRadius: BorderRadius.circular(14),

                    child: Container(
                      padding: const EdgeInsets.all(13),

                      decoration: BoxDecoration(
                        color: AppColors.of(context).surface,
                        borderRadius: BorderRadius.circular(14),
                        border: Border.all(
                          color: AppColors.of(context).border.withOpacity(0.4),
                        ),
                      ),

                      child: Row(
                        children: [
                          Icon(
                            Icons.description_outlined,
                            color: AppColors.of(context).primary,
                            size: 21,
                          ),

                          SizedBox(width: 12),

                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  'Your materials estimate is ready',
                                  style: TextStyle(
                                    color: AppColors.of(context).text,
                                    fontSize: 11,
                                    fontWeight: FontWeight.w500,
                                  ),
                                ),

                                SizedBox(height: 5),

                                Text(
                                  'Revision 02 · 6 matched materials · View estimate',
                                  style: TextStyle(
                                    color: AppColors.of(context).textSecondary,
                                    fontSize: 9,
                                  ),
                                ),
                              ],
                            ),
                          ),

                          Icon(
                            Icons.chevron_right,
                            color: AppColors.of(context).textSecondary,
                            size: 19,
                          ),
                        ],
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  // ================================================
  // PROJECT CARD
  // ================================================

  Widget _buildProjectCard(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(14),

      decoration: BoxDecoration(
        color: AppColors.of(context).surface,
        borderRadius: BorderRadius.circular(15),
        border: Border.all(
          color: AppColors.of(context).border.withOpacity(0.4),
        ),
      ),

      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Project status
          Text(
            'ACTIVE PROJECT · PR-026',
            style: TextStyle(
              color: AppColors.of(context).textSecondary,
              fontSize: 8,
              letterSpacing: 0.5,
            ),
          ),

          SizedBox(height: 17),

          // Project name
          Text(
            'Rivera Residence',
            style: TextStyle(
              color: AppColors.of(context).text,
              fontSize: 15,
              fontWeight: FontWeight.w600,
            ),
          ),

          SizedBox(height: 4),

          Text(
            'Living room refresh · Mandaue City',
            style: TextStyle(
              color: AppColors.of(context).textSecondary,
              fontSize: 9,
            ),
          ),

          SizedBox(height: 20),

          // Progress percentage
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                'Interior finishes',
                style: TextStyle(
                  color: AppColors.of(context).textSecondary,
                  fontSize: 10,
                ),
              ),

              Text(
                '42%',
                style: TextStyle(
                  color: AppColors.of(context).primary,
                  fontSize: 21,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ],
          ),

          SizedBox(height: 8),

          // Progress bar
          ClipRRect(
            borderRadius: BorderRadius.circular(10),

            child: LinearProgressIndicator(
              value: 0.42,
              minHeight: 4,

              backgroundColor: AppColors.of(context).border,

              valueColor: AlwaysStoppedAnimation<Color>(
                AppColors.of(context).primary,
              ),
            ),
          ),

          SizedBox(height: 12),

          // Target completion
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                'Target completion',
                style: TextStyle(
                  color: AppColors.of(context).textSecondary,
                  fontSize: 9,
                ),
              ),

              Text(
                '20 Nov 2026',
                style: TextStyle(
                  color: AppColors.of(context).text,
                  fontSize: 9,
                  fontWeight: FontWeight.w500,
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  // ================================================
  // WORKSPACE CARD
  // ================================================

  Widget _workspaceCard(
    BuildContext context, {
    required IconData icon,
    required String title,
    VoidCallback? onTap,
  }) {
    return InkWell(
      onTap: onTap ?? () => _showComingSoon(context, title),

      borderRadius: BorderRadius.circular(13),

      child: Container(
        padding: const EdgeInsets.all(8),

        decoration: BoxDecoration(
          color: AppColors.of(context).surface,
          borderRadius: BorderRadius.circular(13),
          border: Border.all(
            color: AppColors.of(context).border.withOpacity(0.35),
          ),
        ),

        child: Row(
          children: [
            Icon(icon, color: AppColors.of(context).primary, size: 18),
            SizedBox(width: 8),
            Expanded(
              child: Text(
                title,
                style: TextStyle(
                  color: AppColors.of(context).text,
                  fontSize: 9,
                  height: 1.2,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
