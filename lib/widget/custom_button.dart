import 'package:flutter/material.dart';
import '../constants.dart';

class CustomButton extends StatelessWidget {
  CustomButton({super.key, this.onTap, required this.buttonTitle});
  VoidCallback? onTap;
  String buttonTitle;
  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        height: 40.0,
        alignment: Alignment.center,
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(8.0),
          color: Colors.white,
        ),
        child: Text(
          buttonTitle,
          style: const TextStyle(
            fontWeight: FontWeight.bold,
            fontSize: 16.0,
            color: kPrimaryColor,
          ),
        ),
      ),
    );
  }
}
