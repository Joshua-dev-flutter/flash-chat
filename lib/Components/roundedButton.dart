import 'package:flutter/material.dart';

class RoundedButton
    extends StatelessWidget {
  final Color
  colour; // removed unnecessary 'late'
  final String title;
  final Function onPressed;

  // ↓ constructor added so the widget can receive values
  const RoundedButton({
    required this.colour,
    required this.title,
    required this.onPressed,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.symmetric(
        vertical: 16.0,
      ),
      child: Material(
        elevation: 5.0,
        color:
            colour, // ← was hardcoded to Colors.lightBlueAccent
        borderRadius:
            BorderRadius.circular(30.0),
        child: MaterialButton(
          onPressed: () =>
              onPressed(), // ← was hardcoded to LoginScreen navigation
          minWidth: 200.0,
          height: 42.0,
          child: Text(
            title,
            style: TextStyle(
              color: Colors.white,
            ),
          ), // ← was hardcoded to 'Log In'
        ),
      ),
    );
  }
}
