import 'package:material_ui/material_ui.dart';

import '../../theme/app_colors.dart';
import '../../Widgets/client_bottom_nav.dart';
import '../../Widgets/design_widgets.dart';
import 'room_upload.dart';

enum _StepState { done, pending }

class _TimelineEntry {
  final String title;
  final String subtitle;
  final _StepState state;

  const _TimelineEntry(this.title, this.subtitle, this.state);
}

class InquiryStatusScreen extends StatelessWidget {
  final ValueChanged<int>? onNavigate;
  final String subject;
  final String project;
  final String service;
  final String location;
  final String description;
  final String? referenceFileName;

  const InquiryStatusScreen({
    super.key,
    this.onNavigate,
    this.subject = 'Living room finish revision',
    this.project = 'Rivera Residence',
    this.service = 'Interior design & materials',
    this.location = 'Mabolo, Pangda-it, Cebu City',
    this.description =
        "I'd like a warm, minimalist finish for our living room. "
        'Please explore oak flooring, neutral walls and warm lighting '
        'without changing the room structure.',
    this.referenceFileName = 'living-room-reference.jpg',
  });

  static const List<_TimelineEntry> _timeline = [
    _TimelineEntry('Inquiry received', '06 Nov · 10:24 AM', _StepState.done),
    _TimelineEntry(
      'Assigned to Marco Santos',
      '07 Nov · DND project coordinator',
      _StepState.done,
    ),
    _TimelineEntry(
      'Design & materials review',
      '09 Nov · Your request is being reviewed',
      _StepState.done,
    ),
    _TimelineEntry(
      'DND response',
      'Expected by 10 Nov · in-app update',
      _StepState.pending,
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
            eyebrow: 'CLIENT · INQ-026-014',
            title: 'Inquiry details',
          ),
          Expanded(
            child: SingleChildScrollView(
              physics: const BouncingScrollPhysics(),
              padding: const EdgeInsets.fromLTRB(15, 16, 15, 20),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  _summaryCard(c),
                  const SizedBox(height: 20),
                  const SectionLabel('Your request'),
                  const SizedBox(height: 8),
                  Text(
                    description,
                    style: TextStyle(
                      color: c.textSecondary,
                      fontSize: 10,
                      height: 1.5,
                    ),
                  ),
                  const SizedBox(height: 10),
                  if (referenceFileName != null) ...[
                    Row(
                      children: [
                        Icon(
                          Icons.attach_file,
                          size: 13,
                          color: c.textSecondary,
                        ),
                        const SizedBox(width: 6),
                        Flexible(
                          child: Text(
                            referenceFileName!,
                            overflow: TextOverflow.ellipsis,
                            style:
                                TextStyle(color: c.textSecondary, fontSize: 8),
                          ),
                        ),
                      ],
                    ),
                  ],
                  const SizedBox(height: 20),
                  const SectionLabel('Status timeline'),
                  const SizedBox(height: 12),
                  ..._timeline.map((e) => _timelineRow(c, e)),
                  const SizedBox(height: 8),
                  _messageCard(c),
                  const SizedBox(height: 14),
                  AppOutlineButton(
                    label: 'Open design studio',
                    icon: Icons.crop_free_rounded,
                    onPressed: () => Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (_) =>
                            RoomUploadScreen(onNavigate: onNavigate),
                      ),
                    ),
                  ),
                  const SizedBox(height: 10),
                  AppOutlineButton(
                    label: 'Add a message',
                    icon: Icons.chat_bubble_outline,
                    onPressed: () {},
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
      bottomNavigationBar: ClientBottomNav(
        currentIndex: 0,
        onTap: onNavigate ??
            (_) => Navigator.of(context).popUntil((r) => r.isFirst),
      ),
    );
  }

  Widget _summaryCard(AppPalette c) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: c.primary.withOpacity(0.06),
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: c.primary.withOpacity(0.7)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'SUBMITTED 06 NOV 2026',
            style: TextStyle(
              color: c.textSecondary,
              fontSize: 7,
              letterSpacing: 0.6,
            ),
          ),
          const SizedBox(height: 10),
          Text(
            subject,
            style: TextStyle(
              color: c.text,
              fontSize: 15,
              fontWeight: FontWeight.w600,
            ),
          ),
          const SizedBox(height: 12),
          _kv(c, 'Project', project),
          const SizedBox(height: 8),
          _kv(c, 'Service', service),
          const SizedBox(height: 8),
          _kv(c, 'Location', location),
        ],
      ),
    );
  }

  Widget _kv(AppPalette c, String k, String v) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(k, style: TextStyle(color: c.textSecondary, fontSize: 9)),
        Text(
          v,
          style: TextStyle(
            color: c.text,
            fontSize: 9,
            fontWeight: FontWeight.w500,
          ),
        ),
      ],
    );
  }

  Widget _timelineRow(AppPalette c, _TimelineEntry e) {
    final done = e.state == _StepState.done;

    return Padding(
      padding: const EdgeInsets.only(bottom: 14),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            width: 22,
            height: 22,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              color: done ? c.primary.withOpacity(0.18) : c.surfaceLight,
            ),
            child: Icon(
              done ? Icons.check : Icons.schedule,
              size: 12,
              color: done ? c.primary : c.textSecondary,
            ),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  e.title,
                  style: TextStyle(
                    color: c.text,
                    fontSize: 10,
                    fontWeight: FontWeight.w500,
                  ),
                ),
                const SizedBox(height: 3),
                Text(
                  e.subtitle,
                  style: TextStyle(color: c.textSecondary, fontSize: 8),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _messageCard(AppPalette c) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: c.surface,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: c.border.withOpacity(0.4)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Icon(Icons.chat_bubble_outline, size: 13, color: c.primary),
              const SizedBox(width: 8),
              Text(
                'Marco Santos · DND coordinator',
                style: TextStyle(color: c.textSecondary, fontSize: 8),
              ),
            ],
          ),
          const SizedBox(height: 12),
          Text(
            "We're checking available finishes from Vic Enterprises. "
            'Your room structure will remain unchanged.',
            style: TextStyle(color: c.text, fontSize: 9, height: 1.45),
          ),
          const SizedBox(height: 10),
          Text(
            '09 Nov · 9:15 AM',
            style: TextStyle(color: c.textSecondary, fontSize: 7),
          ),
        ],
      ),
    );
  }
}
