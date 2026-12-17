import 'package:material_ui/material_ui.dart';
import 'Views/loading_screen.dart';
import 'theme/app_theme.dart';

void main() {
  runApp(const Loading());
}

class Loading extends StatelessWidget {
  const Loading({super.key});

 @override
  Widget build(BuildContext context){
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'DND BuildAI',
      theme: AppTheme.lightTheme,
      themeMode: ThemeMode.light,
      home: const LoadingScreen()
    );
  }
}
