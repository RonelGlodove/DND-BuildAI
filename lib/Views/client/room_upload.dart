import 'package:material_ui/material_ui.dart';

import '../../theme/app_colors.dart';
import '../../Widgets/client_bottom_nav.dart';
import '../../Widgets/design_widgets.dart';
import 'dimensions_prompt.dart';

class RoomUploadScreen extends StatelessWidget {
  final ValueChanged<int>? onNavigate;

  const RoomUploadScreen({super.key, this.onNavigate});

  @override
  Widget build(BuildContext context) {
    final c = AppColors.of(context);

    return Scaffold(
      backgroundColor: c.background,
      body: Column(
        children: [
          const ScreenHeader(
            eyebrow: 'CLIENT · DESIGN STUDIO',
            title: 'Start with your room',
          ),
          const StepProgress(currentStep: 1),
          Expanded(
            child: SingleChildScrollView(
              physics: const BouncingScrollPhysics(),
              padding: const EdgeInsets.fromLTRB(15, 18, 15, 16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'A new look. Same space.',
                    style: TextStyle(
                      color: c.text,
                      fontSize: 17,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                  const SizedBox(height: 6),
                  Text(
                    'Add a clear, wide photo of your living room. Keep walls, '
                    'openings and the ceiling visible.',
                    style: TextStyle(
                      color: c.textSecondary,
                      fontSize: 10,
                      height: 1.4,
                    ),
                  ),
                  const SizedBox(height: 14),
                  const RoomImage(height: 160),
                  const SizedBox(height: 10),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            'rivera-living-room.jpg',
                            style: TextStyle(color: c.text, fontSize: 9),
                          ),
                          const SizedBox(height: 3),
                          Text(
                            '3.2 MB · Photo selected',
                            style:
                                TextStyle(color: c.textSecondary, fontSize: 7),
                          ),
                        ],
                      ),
                      const StatusChip(label: 'Ready'),
                    ],
                  ),
                  const SizedBox(height: 14),
                  Row(
                    children: [
                      Expanded(
                        child: AppOutlineButton(
                          label: 'Camera',
                          icon: Icons.photo_camera_outlined,
                          onPressed: () {},
                        ),
                      ),
                      const SizedBox(width: 10),
                      Expanded(
                        child: AppOutlineButton(
                          label: 'Gallery',
                          icon: Icons.collections_outlined,
                          onPressed: () {},
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 14),
                  const InfoBanner(),
                  const SizedBox(height: 18),
                  const SectionLabel('For a better visualization'),
                  const SizedBox(height: 10),
                  _tip(c, Icons.wb_sunny_outlined,
                      'Use daylight and avoid blurred photos.'),
                  const SizedBox(height: 8),
                  _tip(c, Icons.crop_free_rounded,
                      'JPG or PNG · up to 10 MB per image'),
                ],
              ),
            ),
          ),
          Padding(
            padding: const EdgeInsets.fromLTRB(15, 0, 15, 12),
            child: AppPrimaryButton(
              label: 'Continue to room details',
              icon: Icons.arrow_forward,
              onPressed: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (_) =>
                        DimensionsPromptScreen(onNavigate: onNavigate),
                  ),
                );
              },
            ),
          ),
        ],
      ),
      bottomNavigationBar: ClientBottomNav(
        currentIndex: 1,
        onTap: onNavigate ??
            (_) => Navigator.of(context).popUntil((r) => r.isFirst),
      ),
    );
  }

  Widget _tip(AppPalette c, IconData icon, String text) {
    return Row(
      children: [
        Icon(icon, size: 13, color: c.textSecondary),
        const SizedBox(width: 10),
        Text(text, style: TextStyle(color: c.textSecondary, fontSize: 8)),
      ],
    );
  }
}
