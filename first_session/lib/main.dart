import 'package:flutter/material.dart';

void main() {
  runApp(
    // Initializes and runs the Flutter application
    MaterialApp(
      //gives your app Material Design look (Android style)
      home: Scaffold(
        // Creates the main screen of the app
        backgroundColor: Colors.red,
        body: Center(
          // Centers content in the middle of the screen
          child: Column(
            // Arranges widgets vertically
            mainAxisSize: MainAxisSize.min,
            children: [
              Image.asset(
                'assets/images/dice-1.png',
                height: 200,
              ), // Displays dice image from assets
              Text(
                // Shows "hello world" text with custom styling
                "hello world",
                style: TextStyle(color: const Color.fromARGB(255, 0, 0, 0)),
              ),
            ],
          ),
        ),
      ),
    ),
  );
}
