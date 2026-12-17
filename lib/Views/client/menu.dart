import 'package:material_ui/material_ui.dart';

import '../../theme/app_colors.dart';
import '../../Widgets/client_bottom_nav.dart';
import 'inquiry.dart';

class MenuScreen extends StatefulWidget {
  const MenuScreen({super.key});

  @override
  State<MenuScreen> createState() => _MenuScreenState();
}

class _MenuScreenState extends State<MenuScreen> {
  int _selectedIndex = 0;

  final List<Widget> _pages = const [
    _HomeDashboard(),
    _PlaceholderPage(title: 'Design Visualization'),
    _PlaceholderPage(title: 'My Projects'),
    _PlaceholderPage(title: 'Inbox'),
  ];

  void _onNavigationTap(int index) {
    setState(() {
      _selectedIndex = index;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.darkBackground,

      // Main screen content
      body: IndexedStack(index: _selectedIndex, children: _pages),

      // Fixed reusable bottom navigation
      bottomNavigationBar: ClientBottomNav(
        currentIndex: _selectedIndex,
        onTap: _onNavigationTap,
      ),
    );
  }
}

// ======================================================
// HOME DASHBOARD
// ======================================================

class _HomeDashboard extends StatelessWidget {
  const _HomeDashboard();

  void _showComingSoon(BuildContext context, String feature) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text('$feature will be available soon.'),
        backgroundColor: AppColors.darkSurfaceLight,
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
                    const Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          'CLIENT WORKSPACE',
                          style: TextStyle(
                            color: AppColors.darkTextSecondary,
                            fontSize: 9,
                            letterSpacing: 1.8,
                          ),
                        ),
                        SizedBox(height: 4),
                        Text(
                          'DND BuildAI',
                          style: TextStyle(
                            color: AppColors.darkText,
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
                      icon: const Icon(
                        Icons.account_circle_outlined,
                        color: AppColors.darkText,
                        size: 23,
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 13),
                const Text(
                  'MONDAY, 09 NOVEMBER 2026',
                  style: TextStyle(
                    color: AppColors.darkTextSecondary,
                    fontSize: 9,
                    letterSpacing: 0.7,
                  ),
                ),
                const SizedBox(height: 6),
                const Text(
                  'Good morning, Ana.',
                  style: TextStyle(
                    color: AppColors.darkText,
                    fontSize: 20,
                    fontWeight: FontWeight.w600,
                  ),
                ),
                const SizedBox(height: 5),
                const Text(
                  "Here's where your project stands today.",
                  style: TextStyle(
                    color: AppColors.darkTextSecondary,
                    fontSize: 11,
                  ),
                ),
              ],
            ),
          ),
          Expanded(
            child: SingleChildScrollView(
              physics: const BouncingScrollPhysics(),
              padding: const EdgeInsets.fromLTRB(15, 17, 15, 25),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // ==========================================
                  // ACTIVE PROJECT
                  // ==========================================

                  _buildProjectCard(),

                  const SizedBox(height: 18),

                  // ==========================================
                  // WORKSPACE TITLE
                  // ==========================================
                  const Text(
                    'Your workspace',
                    style: TextStyle(
                      color: AppColors.darkText,
                      fontSize: 13,
                      fontWeight: FontWeight.w600,
                    ),
                  ),

                  const SizedBox(height: 12),

                  // ==========================================
                  // WORKSPACE GRID
                  // ==========================================
                  GridView.count(
                    crossAxisCount: 2,
                    shrinkWrap: true,
                    physics: const NeverScrollableScrollPhysics(),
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
                              builder: (context) => const InquiryScreen(),
                            ),
                          );
                        },
                      ),

                      _workspaceCard(
                        context,
                        icon: Icons.crop_free_rounded,
                        title: 'Design Visualization',
                      ),

                      _workspaceCard(
                        context,
                        icon: Icons.calculate_outlined,
                        title: 'My Estimates & Quotations',
                      ),

                      _workspaceCard(
                        context,
                        icon: Icons.edit_document,
                        title: 'Contracts',
                      ),

                      _workspaceCard(
                        context,
                        icon: Icons.calendar_month_outlined,
                        title: 'Project Schedule',
                      ),

                      _workspaceCard(
                        context,
                        icon: Icons.notifications_none,
                        title: 'Notifications',
                      ),
                    ],
                  ),

                  const SizedBox(height: 16),

                  // ==========================================
                  // LATEST NOTIFICATION
                  // ==========================================
                  InkWell(
                    onTap: () {
                      _showComingSoon(context, 'Estimate details');
                    },
                    borderRadius: BorderRadius.circular(14),

                    child: Container(
                      padding: const EdgeInsets.all(13),

                      decoration: BoxDecoration(
                        color: AppColors.darkSurface,
                        borderRadius: BorderRadius.circular(14),
                        border: Border.all(
                          color: AppColors.darkBorder.withOpacity(0.4),
                        ),
                      ),

                      child: Row(
                        children: [
                          const Icon(
                            Icons.description_outlined,
                            color: AppColors.primary,
                            size: 21,
                          ),

                          const SizedBox(width: 12),

                          const Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  'Your materials estimate is ready',
                                  style: TextStyle(
                                    color: AppColors.darkText,
                                    fontSize: 11,
                                    fontWeight: FontWeight.w500,
                                  ),
                                ),

                                SizedBox(height: 5),

                                Text(
                                  'Revision 02 · 6 matched materials · View estimate',
                                  style: TextStyle(
                                    color: AppColors.darkTextSecondary,
                                    fontSize: 9,
                                  ),
                                ),
                              ],
                            ),
                          ),

                          const Icon(
                            Icons.chevron_right,
                            color: AppColors.darkTextSecondary,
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

  Widget _buildProjectCard() {
    return Container(
      padding: const EdgeInsets.all(14),

      decoration: BoxDecoration(
        color: AppColors.darkSurface,
        borderRadius: BorderRadius.circular(15),
        border: Border.all(color: AppColors.darkBorder.withOpacity(0.4)),
      ),

      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Project status
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              const Text(
                'ACTIVE PROJECT · PR-026',
                style: TextStyle(
                  color: AppColors.darkTextSecondary,
                  fontSize: 8,
                  letterSpacing: 0.5,
                ),
              ),

              Container(
                padding: const EdgeInsets.symmetric(horizontal: 9, vertical: 4),

                decoration: BoxDecoration(
                  color: AppColors.success.withOpacity(0.10),
                  borderRadius: BorderRadius.circular(20),
                ),

                child: const Text(
                  '● On track',
                  style: TextStyle(color: AppColors.success, fontSize: 8),
                ),
              ),
            ],
          ),

          const SizedBox(height: 17),

          // Project name
          const Text(
            'Rivera Residence',
            style: TextStyle(
              color: AppColors.darkText,
              fontSize: 15,
              fontWeight: FontWeight.w600,
            ),
          ),

          const SizedBox(height: 4),

          const Text(
            'Living room refresh · Mandaue City',
            style: TextStyle(color: AppColors.darkTextSecondary, fontSize: 9),
          ),

          const SizedBox(height: 20),

          // Progress percentage
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              const Text(
                'Interior finishes',
                style: TextStyle(
                  color: AppColors.darkTextSecondary,
                  fontSize: 10,
                ),
              ),

              const Text(
                '42%',
                style: TextStyle(
                  color: AppColors.primary,
                  fontSize: 21,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ],
          ),

          const SizedBox(height: 8),

          // Progress bar
          ClipRRect(
            borderRadius: BorderRadius.circular(10),

            child: const LinearProgressIndicator(
              value: 0.42,
              minHeight: 4,

              backgroundColor: AppColors.darkBorder,

              valueColor: AlwaysStoppedAnimation<Color>(AppColors.primary),
            ),
          ),

          const SizedBox(height: 12),

          // Target completion
          const Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                'Target completion',
                style: TextStyle(
                  color: AppColors.darkTextSecondary,
                  fontSize: 9,
                ),
              ),

              Text(
                '20 Nov 2026',
                style: TextStyle(
                  color: AppColors.darkText,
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
          color: AppColors.darkSurface,
          borderRadius: BorderRadius.circular(13),
          border: Border.all(color: AppColors.darkBorder.withOpacity(0.35)),
        ),

        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          mainAxisAlignment: MainAxisAlignment.center,

          children: [
            Icon(icon, color: AppColors.primary, size: 16),

            const SizedBox(height: 5),

            Text(
              title,
              style: const TextStyle(
                color: AppColors.darkText,
                fontSize: 9,
                height: 1.2,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

// ======================================================
// TEMPORARY DESTINATION PAGES
// ======================================================

class _PlaceholderPage extends StatelessWidget {
  final String title;

  const _PlaceholderPage({required this.title});

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      bottom: false,
      child: Center(
        child: Text(
          title,
          style: const TextStyle(
            color: AppColors.darkText,
            fontSize: 20,
            fontWeight: FontWeight.w600,
          ),
        ),
      ),
    );
  }
}
