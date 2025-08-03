import 'package:flutter/material.dart';

import '../constants.dart';

AppBar appBar() {
  return AppBar(
    automaticallyImplyLeading: false,
    shape: const RoundedRectangleBorder(
      borderRadius: BorderRadius.only(
        bottomLeft: Radius.elliptical(
          50,
          100,
        ),
        bottomRight: Radius.elliptical(
          50,
          100,
        ),
      ),
    ),
    backgroundColor: Colors.transparent,
    title: Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        Image.asset(
          kLogo,
          height: 50.0,
        ),
        const SizedBox(
          width: 5.0,
        ),
        const Text(
          'ScholarChat',
          style: TextStyle(
            color: Colors.white,
          ),
        ),
      ],
    ),
  );
}
