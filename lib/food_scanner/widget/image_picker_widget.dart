import 'package:flutter/material.dart';

import '../../widgets/asset_image_widget.dart';

class ImagePickerWidget extends StatelessWidget {
  final String title;
  final String icon;
  final VoidCallback onTap;

  const ImagePickerWidget(
      {super.key,
      required this.icon,
      required this.onTap,
      required this.title});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () {
        onTap.call();
      },
      child: Column(
        children: [
          Container(
              decoration: BoxDecoration(
                  borderRadius: const BorderRadius.all(Radius.circular(4)),
                  border: Border.all(
                    color: Theme.of(context).primaryColor,
                    width: 2.0,
                  )),
              child: Column(
                children: [
                  Padding(
                    padding: const EdgeInsets.all(16.0),
                    child: AssetImageWidget(
                      height: 30,
                      width: 30,
                      name: icon,
                      color: Theme.of(context).primaryColor,
                    ),
                  ),
                ],
              )),
          Padding(
            padding: const EdgeInsets.only(top: 6.0),
            child: Text(title,
                style: TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                  color: Theme.of(context).primaryColor,
                )),
          )
        ],
      ),
    );
  }
}
