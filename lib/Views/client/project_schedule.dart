import 'package:material_ui/material_ui.dart';

import '../../theme/app_colors.dart';
import '../../Widgets/client_bottom_nav.dart';
import '../../Widgets/client_widgets.dart';
import '../../Widgets/design_widgets.dart';

enum _TaskStatus { completed, inProgress, upcoming }

class _Task {
  final String day;
  final String month;
  final String title;
  final String meta;
  final _TaskStatus status;

  const _Task(this.day, this.month, this.title, this.meta, this.status);
}

class ProjectScheduleScreen extends StatefulWidget {
  final ValueChanged<int>? onNavigate;

  const ProjectScheduleScreen({super.key, this.onNavigate});

  @override
  State<ProjectScheduleScreen> createState() => _ProjectScheduleScreenState();
}

class _ProjectScheduleScreenState extends State<ProjectScheduleScreen> {
  int _selectedDay = 0;

  static const List<String> _weekdays = ['M', 'T', 'W', 'T', 'F', 'S', 'S'];
  static const int _firstDate = 9;

  static const List<_Task> _tasks = [
    _Task(
      '02',
      'NOV',
      'Room preparation',
      '02–04 Nov · Surface checks & protection',
      _TaskStatus.completed,
    ),
    _Task(
      '05',
      'NOV',
      'Flooring installation',
      '05–11 Nov · DND interior team',
      _TaskStatus.inProgress,
    ),
    _Task(
      '12',
      'NOV',
      'Wall finishes',
      '12–14 Nov · Paint application',
      _TaskStatus.upcoming,
    ),
    _Task(
      '15',
      'NOV',
      'Decorative panel installation',
      '15–17 Nov · Oak accent wall',
      _TaskStatus.upcoming,
    ),
    _Task(
      '18',
      'NOV',
      'Lighting & final inspection',
      '18–20 Nov · Fixtures, review & handover',
      _TaskStatus.upcoming,
    ),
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
            title: 'Project schedule',
          ),
          Expanded(
            child: SingleChildScrollView(
              physics: const BouncingScrollPhysics(),
              padding: const EdgeInsets.fromLTRB(15, 16, 15, 20),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'Rivera Residence',
                    style: TextStyle(
                      color: c.text,
                      fontSize: 17,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    'Living room refresh · 02–20 Nov 2026',
                    style: TextStyle(color: c.textSecondary, fontSize: 9),
                  ),
                  const SizedBox(height: 18),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(
                        'November 2026',
                        style: TextStyle(
                          color: c.text,
                          fontSize: 11,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                      Row(
                        children: [
                          Icon(
                            Icons.chevron_left,
                            size: 20,
                            color: c.textSecondary,
                          ),
                          const SizedBox(width: 10),
                          Icon(
                            Icons.chevron_right,
                            size: 20,
                            color: c.textSecondary,
                          ),
                        ],
                      ),
                    ],
                  ),
                  const SizedBox(height: 12),
                  _weekStrip(c),
                  const SizedBox(height: 20),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      const SectionLabel('Interior works timeline'),
                      Text(
                        'Today · 09 Nov',
                        style: TextStyle(color: c.primary, fontSize: 9),
                      ),
                    ],
                  ),
                  const SizedBox(height: 12),
                  ..._tasks.map((t) => _taskRow(c, t)),
                  const SizedBox(height: 4),
                  const NoteBox(
                    icon: Icons.calendar_month_outlined,
                    text:
                        'This is the current approved schedule. Finish '
                        'Revision 02 is under review; DND will confirm any '
                        'impact before updating dates.',
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
      bottomNavigationBar: ClientBottomNav(
        currentIndex: 2,
        onTap:
            widget.onNavigate ??
            (_) => Navigator.of(context).popUntil((r) => r.isFirst),
      ),
    );
  }

  Widget _weekStrip(AppPalette c) {
    return Row(
      children: List.generate(7, (i) {
        final selected = i == _selectedDay;
        return Expanded(
          child: Padding(
            padding: EdgeInsets.only(right: i == 6 ? 0 : 6),
            child: InkWell(
              onTap: () => setState(() => _selectedDay = i),
              borderRadius: BorderRadius.circular(8),
              child: Container(
                height: 54,
                decoration: BoxDecoration(
                  color: selected ? c.primary : c.surface,
                  borderRadius: BorderRadius.circular(8),
                  border: Border.all(
                    color: selected ? c.primary : c.border.withOpacity(0.4),
                  ),
                ),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Text(
                      _weekdays[i],
                      style: TextStyle(
                        color: selected
                            ? onPrimaryOf(context)
                            : c.textSecondary,
                        fontSize: 7,
                      ),
                    ),
                    const SizedBox(height: 6),
                    Text(
                      '${_firstDate + i}',
                      style: TextStyle(
                        color: selected ? onPrimaryOf(context) : c.text,
                        fontSize: 13,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
        );
      }),
    );
  }

  Widget _taskRow(AppPalette c, _Task t) {
    final inProgress = t.status == _TaskStatus.inProgress;

    late final Color pillColor;
    late final String pillLabel;
    switch (t.status) {
      case _TaskStatus.completed:
        pillColor = c.success;
        pillLabel = 'Completed';
        break;
      case _TaskStatus.inProgress:
        pillColor = c.primary;
        pillLabel = 'In progress';
        break;
      case _TaskStatus.upcoming:
        pillColor = c.textSecondary;
        pillLabel = 'Upcoming';
        break;
    }

    return Padding(
      padding: const EdgeInsets.only(bottom: 10),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          SizedBox(
            width: 40,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  t.day,
                  style: TextStyle(
                    color: inProgress ? c.primary : c.text,
                    fontSize: 17,
                    fontWeight: FontWeight.w300,
                  ),
                ),
                Text(
                  t.month,
                  style: TextStyle(color: c.textSecondary, fontSize: 6),
                ),
              ],
            ),
          ),
          Expanded(
            child: AppCard(
              padding: const EdgeInsets.all(12),
              radius: 10,
              color: inProgress ? c.primary.withOpacity(0.06) : null,
              borderColor: inProgress ? c.primary : null,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    t.title,
                    style: TextStyle(
                      color: c.text,
                      fontSize: 10,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    t.meta,
                    style: TextStyle(color: c.textSecondary, fontSize: 8),
                  ),
                  const SizedBox(height: 8),
                  AppPill(label: pillLabel, color: pillColor),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
