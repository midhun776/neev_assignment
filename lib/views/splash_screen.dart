import 'dart:async';
import 'package:flutter/material.dart';
import 'package:neev_assignment/views/json_form_page.dart';

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {

  @override
  void initState() {
    super.initState();

    // to Navigate after 2 seconds
    Timer(const Duration(seconds: 2), () {
      Navigator.pushReplacement(
        context,
        MaterialPageRoute(builder: (_) => JsonFormPage()),
      );
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SizedBox(
        width: double.infinity,
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: const [
            Icon(
              Icons.dynamic_form_rounded,
              size: 100,
              color: Color.fromARGB(255, 0, 84, 3),
            ),

            SizedBox(height: 20),
            Text(
              "Dynamic JSON Form Builder",
              textAlign: TextAlign.center,
              style: TextStyle(
                color: Color.fromARGB(255, 0, 84, 3),
                fontSize: 22,
                fontWeight: FontWeight.bold,
              ),
            ),
          ],
        ),
      ),
    );
  }
}