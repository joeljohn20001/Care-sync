import 'package:flutter/material.dart';

class AppElevationButton extends StatelessWidget {
  final VoidCallback onClick;
  final String text;

  const AppElevationButton(
      {super.key, required this.onClick, required this.text});

  @override
  Widget build(BuildContext context) {
    return ElevatedButton(
        onPressed: onClick,
        style: OutlinedButton.styleFrom(
            backgroundColor:  Theme.of(context).primaryColor,
            foregroundColor: Colors.white,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(10),
                side: BorderSide(
                  width: 5.0,
                  color: Theme.of(context).primaryColor,
                ))),
        child: Padding(padding: const EdgeInsets.all(16.0), child: Text(text)));
  }
}
