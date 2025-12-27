


import '../const/const.dart';

class QuickTechAppTextStyle {
  static TextStyle headline1({double? size, Color? color, FontWeight? fw}) {
    return GoogleFonts.roboto(
      textStyle: TextStyle(
        fontWeight:fw ?? FontWeight.w900,
        color:color?? QuickTechAppColors.black,
        fontSize:size?? 30,
      ),
    );
  }
  static TextStyle headline2({double? size, Color? color, FontWeight? fw}) {
    return GoogleFonts.roboto(
      textStyle: TextStyle(
        fontWeight:fw?? FontWeight.bold,
        color:color?? QuickTechAppColors.black,
        fontSize:size?? 24,
      ),
    );
  }
  static TextStyle headline3({double? size, Color? color, FontWeight? fw}) {
    return GoogleFonts.roboto(
      textStyle: TextStyle(
        fontWeight:fw?? FontWeight.bold,
        color:color?? QuickTechAppColors.black,
        fontSize:size?? 18,
      ),
    );
  }
  static TextStyle headline4({double? size, Color? color, FontWeight? fw}) {
    return GoogleFonts.roboto(
      textStyle: TextStyle(
        fontWeight:fw?? FontWeight.bold,
        color:color?? QuickTechAppColors.black,
        fontSize:size?? 15,
      ),
    );
  }
  static TextStyle bodyText1({double? size, Color? color, FontWeight? fw}) {
    return GoogleFonts.roboto(
      textStyle: TextStyle(
        fontWeight:fw?? FontWeight.normal,
        color:color?? QuickTechAppColors.black,
        fontSize:size?? 18,
      ),
    );
  }
  static TextStyle bodyText2({double? size, Color? color, FontWeight? fw}) {
    return GoogleFonts.roboto(
      textStyle: TextStyle(
        fontWeight:fw?? FontWeight.normal,
        color:color?? QuickTechAppColors.grey,
        fontSize:size?? 18,
      ),
    );
  }
  static TextStyle bodyText3({double? size, Color? color, FontWeight? fw}) {
    return GoogleFonts.roboto(
      textStyle: TextStyle(
        fontWeight:fw?? FontWeight.normal,
        color:color?? QuickTechAppColors.grey,
        fontSize:size?? 12.sp,
      ),
    );
  }
  static TextStyle buttonText({double? size, Color? color, FontWeight? fw}) {
    return GoogleFonts.roboto(
      textStyle: TextStyle(
        fontWeight:fw?? FontWeight.bold,
        color:color?? QuickTechAppColors.white,
        fontSize:size?? 16,
      ),
    );
  }
}