<<<<<<< HEAD
import 'package:flutter/material.dart';
import 'Views/loading_screen.dart';
=======
import 'package:material_ui/material_ui.dart';

import 'Views/loading_screen.dart';
import 'theme/app_theme.dart';
>>>>>>> origin/master

void main() {
  runApp(const Loading());
}

class Loading extends StatelessWidget {
<<<<<<< HEAD
  const Loading({super.key})

  @override
  Widget build(BuildContext context){
    return MaterialApp(
       debugShowCheckedModeBanner: false,
      title: 'DND BuildAI',
      theme: ThemeData(
        brightness: Brightness.dark,
        scaffoldBackgroundColor: Colors.black,
        useMaterial3: true,
      ),
      home: const LoadingScreen()
=======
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
>>>>>>> origin/master
    );
  }
}
