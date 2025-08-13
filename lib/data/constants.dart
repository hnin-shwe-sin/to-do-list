import 'package:flutter/material.dart';

class NTextStyle {
  static TextStyle noteTextStyle(bool taskCompleted) {
    return TextStyle(
      fontSize: 15.0,
      fontWeight: FontWeight.bold,
      fontFamily: 'LibertinusSans',
      decoration:
          taskCompleted ? TextDecoration.lineThrough : TextDecoration.none,
    );
  }
}
