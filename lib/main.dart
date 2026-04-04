import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'theme/app_theme.dart';
import 'main_screen.dart';

void main() {
  runApp(const EventXApp());
}

class EventXApp extends StatelessWidget {
  const EventXApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Event-X',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        brightness: Brightness.dark,
        scaffoldBackgroundColor: AppColors.backgroundStart,
        textTheme: GoogleFonts.interTextTheme(ThemeData.dark().textTheme),
        colorScheme: const ColorScheme.dark(
          primary: AppColors.primaryBlue,
          surface: AppColors.cardGrey,
        ),
        useMaterial3: true,
      ),
      home: const MainScreen(),
    );
  }
}
