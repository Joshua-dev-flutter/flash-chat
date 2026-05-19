import 'package:flutter/material.dart';

// ✅ main color palette
const kPrimaryColor = Color(
  0xFF4FC3F7,
); // light blue
const kPrimaryDark = Color(
  0xFF0288D1,
); // darker blue
const kAccentColor = Color(
  0xFF81D4FA,
); // pale blue
const kBackgroundColor = Color(
  0xFFF5F9FF,
); // off white with blue tint

const kSendButtonTextStyle = TextStyle(
  color: kPrimaryColor,
  fontWeight: FontWeight.bold,
  fontSize: 18.0,
);

const kMessageTextFieldDecoration =
    InputDecoration(
      contentPadding:
          EdgeInsets.symmetric(
            vertical: 10.0,
            horizontal: 20.0,
          ),
      hintText: 'Type a message...',
      hintStyle: TextStyle(
        color: Colors.black38,
      ),
      border: InputBorder.none,
    );

const kMessageContainerDecoration =
    BoxDecoration(
      color: Colors.white,
      boxShadow: [
        BoxShadow(
          color: Colors.black12,
          blurRadius: 8.0,
          offset: Offset(0, -2),
        ),
      ],
    );

const kTextFieldDecoration =
    InputDecoration(
      hintText: '',
      contentPadding:
          EdgeInsets.symmetric(
            vertical: 10.0,
            horizontal: 20.0,
          ),
      border: OutlineInputBorder(
        borderRadius: BorderRadius.all(
          Radius.circular(32.0),
        ),
      ),
      enabledBorder: OutlineInputBorder(
        borderSide: BorderSide(
          color: kPrimaryColor,
          width: 1.0,
        ),
        borderRadius: BorderRadius.all(
          Radius.circular(32.0),
        ),
      ),
      focusedBorder: OutlineInputBorder(
        borderSide: BorderSide(
          color: kPrimaryDark,
          width: 2.0,
        ),
        borderRadius: BorderRadius.all(
          Radius.circular(32.0),
        ),
      ),
      filled: true,
      fillColor: Colors.white,
    );
