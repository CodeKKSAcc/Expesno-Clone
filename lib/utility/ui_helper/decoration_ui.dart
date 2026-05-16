import 'package:flutter/material.dart';

InputDecoration myFieldDecor({
  required String hintText,
  required String labelText,
  bool isVisible = false,
  VoidCallback? myCallback,
}) {
  return InputDecoration(
    labelText: labelText,
    hintText: hintText,
    border: OutlineInputBorder(borderRadius: BorderRadius.circular(21)),
    focusedBorder: OutlineInputBorder(
      borderRadius: BorderRadius.circular(21),
      borderSide: BorderSide(width: 3, color: Colors.blue),
    ),
    enabledBorder: OutlineInputBorder(borderRadius: BorderRadius.circular(21)),
  );
}
