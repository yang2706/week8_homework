
import 'package:flutter/material.dart';
import 'ui/screens/welcome_screen.dart';
import 'ui/screens/temperature_screen.dart';

void main() {
  runApp(
    const MaterialApp(
      debugShowCheckedModeBanner: false,
      home: MainScreen(),
    ),
  );
}

class MainScreen extends StatefulWidget {
  const MainScreen({super.key});

  @override
  State<MainScreen> createState() => _MainScreenState();
}

class _MainScreenState extends State<MainScreen> {

  // Manage screen state
  bool showTemperatureScreen = false;

  // Change to TemperatureScreen
  void startConverter() {
    setState(() {
      showTemperatureScreen = true;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.teal,
      body: showTemperatureScreen
          ? TemperatureScreen()
          : WelcomeScreen(
              onStart: startConverter,
            ),
    );
  }
}
