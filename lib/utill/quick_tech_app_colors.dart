import 'dart:math';

import 'package:flutter/material.dart';

class QuickTechAppColors {
  QuickTechAppColors._();

  static Color get mainColor => const Color.fromRGBO(17, 125,137, 1);
  static Color get black =>  Colors.black;
  static Color get white =>  Colors.white;
  static Color get red =>  Colors.redAccent;
  static Color get grey =>  Colors.grey;
  static Color get orange =>  const Color.fromRGBO(246, 165, 48, 1);
  static Color get black2 =>  const Color.fromRGBO(51, 51,49, 1);
  static Color get yellow =>  const Color.fromRGBO(221, 239,117, 1);
  static Color get greyOpacity5 =>  Colors.grey.withValues(
    alpha: 0.6
  );
  static Color get greyOpacity2 =>  Colors.grey.withValues(alpha: 0.2);


  static Color custom(String code) {
    final color = code.replaceAll('#', '');
    return Color(int.parse('0xFF$color'));
  }

  static Color get random {
    return Color(Random().nextInt(0xffffffff)).withAlpha(0xff);
  }
}