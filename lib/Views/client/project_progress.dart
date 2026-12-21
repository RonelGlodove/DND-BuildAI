import 'package:material_ui/material_ui.dart';

import '../../theme/app_colors.dart';
import '../../Widgets/client_bottom_nav.dart';
import '../../Widgets/client_widgets.dart';
import '../../Widgets/design_widgets.dart';
import 'project_schedule.dart';

class _Phase {
  final String name;
  final int percent;

  const _Phase(this.name, this.percent);
}

class ProjectProgressScreen extends StatelessWidget {
  final ValueChanged<int>? onNavigate;

  const ProjectProgressScreen({super.key, this.onNavigate});

  static const List<_Phase> _phases = [
    _Phase('Room preparation', 100),
    _Phase('Flooring', 65),
    _Phase('Wall finishes', 20),
    _Phase('Panels & lighting', 0),
  ];

  @override
  Widget build(BuildContext context) {
    final c = AppColors.of(context);

    return Scaffold(
      backgroundColor: c.background,
      body: Column(
        children: [
          const ScreenHeader(
            eyebrow: 'CLIENT · PRJ-026',
            title: 'Project overview',
          ),
          Expanded(
            child: SingleChildScrollView(
              physics: const BouncingScrollPhysics(),
              padding: const EdgeInsets.fromLTRB(15, 14, 15, 16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(
                        'RIVERA RESIDENCE',
                        style: TextStyle(
                          color: c.textSecondary,
                          fontSize: 8,
                          letterSpacing: 0.6,
                        ),
                      ),
                      AppPill(label: 'On track', color: c.success),
                    ],
                  ),
                  const SizedBox(height: 10),
                  Text(
                    'Living room refresh',
                    style: TextStyle(
                      color: c.text,
                      fontSize: 20,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    'Bel-Air, Makati City · Ana Rivera',
                    style: TextStyle(color: c.textSecondary, fontSize: 9),
                  ),
                  const SizedBox(height: 16),
                  _overallCard(c),
                  const SizedBox(height: 20),
                  const SectionLabel('Work breakdown'),
                  const SizedBox(height: 12),
                  ..._phases.map((p) => _phaseRow(c, p)),
                  const SizedBox(height: 2),
                  Text(
                    'Overall progress uses DND’s weighted work schedule.',
                    style: TextStyle(color: c.textSecondary, fontSize: 7),
                  ),
                  const SizedBox(height: 20),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      const SectionLabel('Latest site update'),
                      Text(
                        '09 Nov',
                        style: TextStyle(color: c.primary, fontSize: 9),
                      ),
                    ],
                  ),
                  const SizedBox(height: 10),
                  const RoomImage(height: 150),
                  const SizedBox(height: 10),
                  Text(
                    'Flooring is progressing as planned. The team has '
                    'completed the living area and is preparing the doorway '
                    'edges.',
                    style: TextStyle(
                      color: c.textSecondary,
                      fontSize: 9,
                      height: 1.45,
                    ),
                  ),
                  const SizedBox(height: 14),
                  _coordinatorCard(context, c),
                ],
              ),
            ),
          ),
          Padding(
            padding: const EdgeInsets.fromLTRB(15, 0, 15, 12),
            child: AppOutlineButton(
              label: 'View full schedule',
              icon: Icons.calendar_month_outlined,
              onPressed: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (_) =>
                        ProjectScheduleScreen(onNavigate: onNavigate),
                  ),
                );
              },
            ),
          ),
        ],
      ),
      bottomNavigationBar: ClientBottomNav(
        currentIndex: 2,
        onTap: onNavigate ??
            (_) => Navigator.of(context).popUntil((r) => r.isFirst),
      ),
    );
  }

  Widget _overallCard(AppPalette c) {
    return AppCard(
      borderColor: c.primary,
      color: c.primary.withOpacity(0.05),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            crossAxisAlignment: CrossAxisAlignment.end,
            children: [
              Text(
                'Overall progress',
                style: TextStyle(color: c.text, fontSize: 10),
              ),
              Text(
                '42%',
                style: TextStyle(
                  color: c.primary,
                  fontSize: 30,
                  fontWeight: FontWeight.w300,
                ),
              ),
            ],
          ),
          const SizedBox(height: 8),
          const AppProgressBar(value: 0.42),
          const SizedBox(height: 14),
          const KeyValueRow(label: 'Current stage', value: 'Interior finishes'),
          const KeyValueRow(
            label: 'Target completion',
            value: '20 Nov 2026',
            last: true,
          ),
          const SizedBox(height: 12),
          Text(
            'Verified by Marco Santos · 09 Nov, 8:20 AM',
            style: TextStyle(color: c.textSecondary, fontSize: 7),
          ),
        ],
      ),
    );
  }

  Widget _phaseRow(AppPalette c, _Phase p) {
    final done = p.percent == 100;

    return Padding(
      padding: const EdgeInsets.only(bottom: 12),
      child: Row(
        children: [
          Icon(
            done ? Icons.check_circle_outline : Icons.radio_button_unchecked,
            size: 14,
            color: done ? c.primary : c.textSecondary,
          ),
          const SizedBox(width: 10),
          Expanded(
            child: Text(
              p.name,
              style: TextStyle(color: c.text, fontSize: 9),
            ),
          ),
          Text(
            '${p.percent}%',
            style: TextStyle(color: c.textSecondary, fontSize: 9),
          ),
        ],
      ),
    );
  }

  Widget _coordinatorCard(BuildContext context, AppPalette c) {
    return AppCard(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
      radius: 10,
      child: Row(
        children: [
          Container(
            width: 30,
            height: 30,
            alignment: Alignment.center,
            decoration: BoxDecoration(
              color: c.surfaceLight,
              shape: BoxShape.circle,
            ),
            child: Text(
              'MS',
              style: TextStyle(color: c.text, fontSize: 8),
            ),
          ),
          const SizedBox(width: 10),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Marco Santos',
                  style: TextStyle(
                    color: c.text,
                    fontSize: 9,
                    fontWeight: FontWeight.w500,
                  ),
                ),
                const SizedBox(height: 2),
                Text(
                  'DND project coordinator',
                  style: TextStyle(color: c.textSecondary, fontSize: 8),
                ),
              ],
            ),
          ),
          IconButton(
            onPressed: () => showComingSoon(context, 'Messaging'),
            icon: Icon(Icons.chat_bubble_outline, size: 16, color: c.primary),
          ),
        ],
      ),
    );
  }
}
