import 'package:flutter/material.dart';

InputDecoration fieldDecoration(String hint) {
  return InputDecoration(
      filled: true,
      fillColor: const Color(0xFFE8ECF7),
      hintText: hint,
      contentPadding:
          const EdgeInsets.only(left: 14.0, bottom: 10.0, top: 10.0),
      focusedBorder: OutlineInputBorder(
        borderSide: const BorderSide(color: Color(0xFFE8ECF4)),
        borderRadius: BorderRadius.circular(10),
      ),
      enabledBorder: UnderlineInputBorder(
        borderSide: const BorderSide(color: Color(0xFFE8ECF4)),
        borderRadius: BorderRadius.circular(10),
      ));
}

TextStyle textStyle() {
  return const TextStyle(fontSize: 14);
}

InputDecoration formFieldDecoration(String hint) {
  return InputDecoration(
      filled: true,
      fillColor: const Color(0xFFE8ECF7),
      hintText: hint,
      contentPadding:
          const EdgeInsets.only(left: 14.0, bottom: 10.0, top: 10.0),
      focusedBorder: OutlineInputBorder(
        borderSide: BorderSide.none,
        borderRadius: BorderRadius.circular(10),
      ),
      errorBorder: OutlineInputBorder(
        borderSide: const BorderSide(color: Color(0xFFEF0B31)),
        borderRadius: BorderRadius.circular(10),
      ),
      enabledBorder: OutlineInputBorder(
        borderSide: const BorderSide(color: Color(0xFFE8ECF4)),
        borderRadius: BorderRadius.circular(10),
      ));
}
