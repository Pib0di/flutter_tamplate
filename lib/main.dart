import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';

void main() {
  runApp(MaterialApp(
    home: SplashScreen(),
  ));
}

class SplashScreen extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    Future.delayed(const Duration(seconds: 6), () {
      Navigator.pushReplacement(
        context,
        MaterialPageRoute(builder: (_) => App()),
      );
    });

    return Scaffold(
      // убираем границы и AppBar
      body: Container(
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
            transform: GradientRotation(55.15 * 3.14159 / 180),
            colors: [
              Color(0xFF6C21C8), // #6C21C8
              Color(0xFF404FD8), // #404FD8
              Color(0xFF0E83EA), // #0E83EA
            ],
            stops: [0.0952, 0.4937, 0.9410],
          ),
        ),
        child: Center(
          child: SvgPicture.asset(
            'assets/logo.svg',
            width: 120,
            height: 120,
          ),
        ),
      ),
    );
  }
}


class App extends StatefulWidget {
  const App({super.key});

  @override
  State<App> createState() => _AppState();
}

class _AppState extends State<App> {
  @override
  Widget build(BuildContext context) {
    return const Placeholder();
  }
}
