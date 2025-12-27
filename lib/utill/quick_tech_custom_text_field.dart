import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../utill/quick_tech_app_colors.dart';
import '../../utill/quick_tech_custom_text_style.dart';

class QuickTechCustomTextField extends StatelessWidget {
  final TextEditingController? controller;
  final String title;
  final String? hintText;
  final bool? isPass;
  final bool? isButton;
  final int? maxLine;
  final Widget ? suffixIcon;
  final TextInputType? keyboardType;
  const QuickTechCustomTextField({super.key,  this.controller, this.isPass, this.maxLine, required this.title, this.hintText, this.isButton, this.suffixIcon, this.keyboardType});

  @override
  Widget build(BuildContext context) {
    return TextField(
      enabled: isButton == null? true :isButton == true?false:true,
      obscureText: isPass == true? true: false,
      controller: controller,

      maxLines: maxLine??1,
      style: QuickTechAppTextStyle.bodyText2(),
      keyboardType: keyboardType?? TextInputType.text,
      decoration: InputDecoration(
          suffixIcon: suffixIcon,

          hintText: hintText??'',
          fillColor: QuickTechAppColors.black,
          hintStyle: QuickTechAppTextStyle.bodyText3(),
          contentPadding: EdgeInsets.symmetric(horizontal: 15.w,vertical: 5.h),
          enabledBorder:  OutlineInputBorder(
            borderSide: BorderSide(color: Colors.grey.withValues(alpha: 0.3)),
          ),
          border: const OutlineInputBorder(borderSide: BorderSide(color: Colors.grey,width: 1)),
          focusedBorder:  OutlineInputBorder( borderSide: BorderSide(color: QuickTechAppColors.orange, width: 1.0),),
          labelText: title,
          labelStyle: QuickTechAppTextStyle.bodyText2().copyWith(color: QuickTechAppColors.black)
      ),
    );
  }
}
