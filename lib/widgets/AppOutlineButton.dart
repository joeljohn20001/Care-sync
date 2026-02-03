import 'package:flutter/material.dart';

class AppOutlineButton extends StatelessWidget {
  final VoidCallback onClick;
  final String text;

  const AppOutlineButton(
      {super.key, required this.onClick, required this.text});

  @override
  Widget build(BuildContext context) {
    return OutlinedButton(
      onPressed: onClick,
      style: OutlinedButton.styleFrom(
        side: BorderSide(
          color: Theme.of(context).primaryColor, // Set border color here
          width: 1.0,
          style: BorderStyle.solid,
        ),
        foregroundColor: Theme.of(context).primaryColor, // Set text/icon color here
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(10),
        ),
      ),
      child: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Text(text),
      ),
    );
  }
}
