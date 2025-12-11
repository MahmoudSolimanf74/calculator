import 'package:flutter/material.dart';

class CustomBotton extends StatelessWidget {
  final String text;
  final Color? color;
  final Color? textColor;
  final Function()? ontap;
  const CustomBotton({super.key, required this.text, this.ontap, this.color, this.textColor});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: ontap,
      child: Container(
        decoration: BoxDecoration(
          color: color,
          borderRadius: BorderRadius.circular(28),
        ),
        height: 70,
        width: 70,
        child: Center(
          child: Text(
            text,
            style: TextStyle(
              fontSize: 30,
              fontWeight: FontWeight.bold,
              color: textColor,
            ),
          ),
        ),
      ),
    );
  }
}
