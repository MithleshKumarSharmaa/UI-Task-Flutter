import 'package:flutter/material.dart';
import 'package:task_today/screens/signup_screen.dart';
import 'package:task_today/widgets/primary_button_widget.dart';

class OnboardingScreen extends StatelessWidget {
  const OnboardingScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size;
    final shortestSide = size.shortestSide;

    double roadHeight = shortestSide < 600
        ? size.height * 0.42
        : size.height * 0.35;
    double carBottom = shortestSide < 600
        ? size.height * 0.05
        : size.height * 0.06;
    double carWidth = shortestSide < 600 ? size.width * 0.68 : size.width * 0.5;

    return Scaffold(
      backgroundColor: Colors.white,
      body: Column(
        children: [
          SizedBox(
            width: size.width,
            height: roadHeight,
            child: Stack(
              children: [
                Positioned.fill(
                  child: Image.asset('assets/1.png', fit: BoxFit.cover),
                ),
                Positioned(
                  bottom: carBottom,
                  left: 0,
                  right: 0,
                  child: Center(
                    child: Image.asset('assets/2.png', width: carWidth),
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 24),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 24),
            child: Column(
              children: const [
                Text(
                  "Making your drive best is our responsibility",
                  textAlign: TextAlign.center,
                  style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
                ),
                SizedBox(height: 10),
                Text(
                  "We take the wheel for your comfort.",
                  textAlign: TextAlign.center,
                  style: TextStyle(fontSize: 14, color: Colors.grey),
                ),
              ],
            ),
          ),

          const Spacer(),

          Padding(
            padding: const EdgeInsets.all(24),
            child: PrimaryButton(
              title: "Get Started",
              icon: Icons.arrow_forward,
              onPressed: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (context) => SignupScreen()),
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}
