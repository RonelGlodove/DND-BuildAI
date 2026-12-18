import 'package:material_ui/material_ui.dart';

import '../../theme/app_colors.dart';

class AdminMenuScreen extends StatelessWidget {
  final String displayName;

  const AdminMenuScreen({
    super.key,
    this.displayName = 'there',
  });

  @override
  Widget build(BuildContext context) {
    final colors = AppColors.of(context);

    return Scaffold(
      backgroundColor: colors.background,
      appBar: AppBar(
        title: const Text('Admin workspace'),
        automaticallyImplyLeading: false,
      ),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          Text(
            'DND BuildAI',
            style: TextStyle(
              color: colors.text,
              fontSize: 22,
              fontWeight: FontWeight.w600,
            ),
          ),
          const SizedBox(height: 8),
          Text(
            'Welcome, $displayName. You are signed in with administrator access.',
            style: TextStyle(color: colors.textSecondary),
          ),
          const SizedBox(height: 20),
          Card(
            child: ListTile(
              leading: Icon(
                Icons.admin_panel_settings_outlined,
                color: colors.primary,
              ),
              title: Text('Admin menu', style: TextStyle(color: colors.text)),
              subtitle: Text(
                'Administrator tools will be available here.',
                style: TextStyle(color: colors.textSecondary),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
