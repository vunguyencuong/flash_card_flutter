

import 'package:flutter/material.dart';

class CommonButton extends StatelessWidget{
  final String title;
  final VoidCallback? onTap;
  final Color colorBackground;
  final Color colorText;
  final double textSize;

  const CommonButton({
    super.key,
    required this.title,
    this.onTap,
    required this.colorBackground,
    required this.colorText,
    required this.textSize,
  });


  @override
  Widget build(BuildContext context) {
    return ElevatedButton(
      style: ElevatedButton.styleFrom(
        backgroundColor: colorBackground,
        foregroundColor: colorText,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
        padding: EdgeInsets.symmetric(vertical: 12, horizontal: 48)
      ),
        onPressed: onTap,
        child: Text(title)
    );
  }

}