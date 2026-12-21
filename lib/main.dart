import 'package:material_ui/material_ui.dart';

import 'Views/loading_screen.dart';
import 'theme/app_theme.dart';

void main() {
  runApp(const Loading());
}

class Loading extends StatelessWidget {

  final Future<bool> Function()? internetCheck;

  const Loading({super.key, this.internetCheck});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'DND BuildAI',
      theme: AppTheme.lightTheme,
      darkTheme: AppTheme.darkTheme,
      themeMode: ThemeMode.system,
      home: LoadingScreen(internetCheck: internetCheck),
    );
  }
}