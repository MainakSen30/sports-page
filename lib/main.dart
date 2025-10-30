import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'screens/sports_page.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Sports Page',
      theme: ThemeData(
        textTheme: GoogleFonts.poppinsTextTheme(), // 👈 makes Poppins global
        colorScheme: ColorScheme.fromSeed(seedColor: const Color.fromARGB(255, 160, 0, 157)),
        scaffoldBackgroundColor: Colors.black, // optional, fits your design
        useMaterial3: true,
      ),
      home: const SportsPage(),
    );
  }
}
