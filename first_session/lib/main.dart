import 'package:flutter/material.dart';
import 'dart:math'; // Importing the math library to use the Random class for generating random numbers

void main() {
  runApp(
    // Initializes and runs the Flutter application
    UsingStateFullwidget(),
    // or
    // UsingStateLesswidget(),
    //the difference between stateful and stateless widget is that stateful widget can maintain state across rebuilds, while stateless widget cannot. In this example, the UsingStateFullwidget will update the dice image when the button is pressed, while the UsingStateLesswidget will not update the image because it does not maintain state.
  );
}

class UsingStateFullwidget extends StatefulWidget {
  // Defines a stateful widget that can maintain state across rebuilds
  const UsingStateFullwidget({
    super.key,
  }); // Constructor for the stateful widget

  @override
  State<UsingStateFullwidget> createState() {
    // Creates the mutable state for this widget
    return _UsingStateFullwidgetState();
  }
}

class _UsingStateFullwidgetState extends State<UsingStateFullwidget> {
  // State class that holds mutable state for the UsingStateFullwidget

  int n = 1;
  void change() {
    // Method to change the state by generating a random number between 1 and 6
    setState(() {
      // Calls setState to notify the framework that the state has changed and the widget needs to be rebuilt
      n = Random().nextInt(6) + 1;
    });
    print(n);
  }

  @override
  Widget build(BuildContext context) {
    // Builds the UI of the widget
    return MaterialApp(
      //gives your app Material Design look (Android style)
      home: Scaffold(
        // Creates the main screen of the app
        backgroundColor: Colors.deepPurple,
        body: Center(
          // Centers content in the middle of the screen
          child: Column(
            // Arranges widgets vertically
            mainAxisSize: MainAxisSize.min,
            children: [
              Image.asset(
                'assets/images/dice-$n.png',
                height: 200,
              ), // Displays dice image from assets
              TextButton(
                // Creates a button that can be pressed to change the state
                onPressed:
                    change, // Calls the change method when the button is pressed
                child: Text(
                  // Shows "hello world" text with custom styling
                  "Roll the dice",
                  style: TextStyle(
                    color: const Color.fromARGB(255, 255, 255, 255),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class UsingStateLesswidget extends StatelessWidget {
  // Defines a stateless widget that cannot maintain state across rebuilds
  UsingStateLesswidget({super.key}); // Constructor for the stateless widget
  int n = 1;

  void change() {
    n = Random().nextInt(6) + 1;
    print(n);
  }

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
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
                'assets/images/dice-$n.png',
                height: 200,
              ), // Displays dice image from assets
              TextButton(
                onPressed: () {
                  change(); // Calls the change method when the button is pressed
                },
                child: Text(
                  // Shows "hello world" text with custom styling
                  "hello world",
                  style: TextStyle(
                    color: const Color.fromARGB(255, 255, 255, 255),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
