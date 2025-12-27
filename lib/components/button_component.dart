import 'package:flutter/material.dart';

class ButtonComponent extends StatelessWidget {
  final String text;
  final Color? buttonColor;
  final void Function()? ontap;
  const ButtonComponent({
    super.key,
    required this.text,
    this.buttonColor,
    this.ontap,
  });

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size;
    return GestureDetector(
      onTap: ontap,
      child: Container(
        padding: EdgeInsets.all(15),
        width: size.width / 1.12,
        decoration: BoxDecoration(
          color: buttonColor ?? Colors.white,
          borderRadius: BorderRadius.circular(12),
        ),
        child: Center(
          child: Text(
            text,
            style: TextStyle(
              fontSize: 18,
              fontWeight: FontWeight.bold,
              color: buttonColor != null ? Colors.white : Colors.black,
            ),
          ),
        ),
      ),
    );
  }
}
