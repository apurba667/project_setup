
import '../const/const.dart';


class QuickTechCustomButton extends StatelessWidget {
  final String? title;
  final double? width;
  final double? height;
  final Color color;
  final VoidCallback onTab;
  final bool isDisabled;
  final Color? disabledColor;

  const QuickTechCustomButton({
    super.key,
    this.width,
    required this.onTab,
    this.title,
    this.height,
    required this.color,
    this.isDisabled = false,
    this.disabledColor,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: isDisabled ? null : onTab,
      child: Opacity(
        opacity: isDisabled ? 0.6 : 1.0,
        child: Container(
          height: height ?? 50,
          width: width ?? double.infinity,
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(18),
            color: isDisabled 
                ? (disabledColor ?? Colors.grey) 
                : color,
            gradient: isDisabled 
                ? null 
                : LinearGradient(
                    colors: [
                      QuickTechAppColors.mainColor,
                      QuickTechAppColors.orange,
                    ],
                    begin: Alignment.topLeft,
                    end: Alignment.bottomRight,
                  ),
            boxShadow: isDisabled
                ? []
                : [
                    BoxShadow(
                      color: Colors.grey.withValues(alpha: 0.3),
                      blurRadius: 4,
                      offset: Offset(0, 2),
                      spreadRadius: 2,
                    ),
                  ],
          ),
          child: Center(
            child: Text(
              textAlign: TextAlign.center,
              title ?? "Let's Go",
              style: QuickTechAppTextStyle.buttonText()
            ),
          ),
        ),
      ),
    );
  }
}


class QuickTechCustomButton2 extends StatelessWidget {
  final String title;
  final VoidCallback? onTap;
  final double? width;
  final Color? color;
  final Color? textColor;
  final double? height;
  final EdgeInsetsGeometry? margin;
  final double? fontSize;
  final double? radius;

  const QuickTechCustomButton2({
    super.key,
    required this.title,
    this.onTap,
    this.width,
    this.color,
    this.textColor,
    this.height,
    this.margin,
    this.fontSize,
    this.radius,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        height: height ?? 30.h,
        width: width ?? 70.w,
        margin: margin ?? EdgeInsets.only(right: 6.w),
        decoration: BoxDecoration(
            gradient: color == null? LinearGradient(
              colors: [
                QuickTechAppColors.mainColor,
                QuickTechAppColors.orange,

              ],
            ):null,
            color: color,
            borderRadius: BorderRadius.circular(radius??8.r),
            border: Border.all(color: QuickTechAppColors.orange)
        ),
        child: Center(
          child: Text(
            title,
            style: QuickTechAppTextStyle.bodyText1(
                size: fontSize ?? 15.sp,
                color:textColor == null? Colors.white:QuickTechAppColors.orange
            ),
          ),
        ),
      ),
    );
  }}

class QuickTechCustomButton3 extends StatelessWidget {
  final String? title;
  final double? width;
  final double? height;
  final Color? color;
  final VoidCallback onTab;
  final bool isDisabled;
  final Color? disabledColor;
  final double? radius;
  final TextStyle? textStyle;
  final double elevation;
  final Widget? icon;
  final Gradient? gradient;
  final Border? border;

  const QuickTechCustomButton3({
    super.key,
    this.width,
    required this.onTab,
    this.title,
    this.height,
    this.color,
    this.isDisabled = false,
    this.disabledColor,
    this.radius,
    this.textStyle,
    this.elevation = 4.0,
    this.icon,
    this.gradient,
    this.border,
  });

  @override
  Widget build(BuildContext context) {
    final defaultColor = color ?? Theme.of(context).primaryColor;
    final defaultDisabledColor = disabledColor ?? Colors.grey.shade400;
    final defaultTextStyle = textStyle ?? TextStyle(
      fontSize: 16,
      color: Colors.white,
      fontWeight: FontWeight.w600,
    );

    return GestureDetector(
      onTap: isDisabled ? null : onTab,
      child: Opacity(
        opacity: isDisabled ? 0.6 : 1.0,
        child: Container(
          height: height ?? 50,
          width: width ?? double.infinity,
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(radius ?? 18),
            color: gradient == null
                ? (isDisabled ? defaultDisabledColor : defaultColor)
                : null,
            gradient: isDisabled ? null : gradient,
            boxShadow: [
              BoxShadow(
                color: (color ?? Colors.black).withValues(alpha: 0.1),
                blurRadius: elevation,
                offset: Offset(0, elevation / 2),
              ),
            ],
            border: border,
          ),
          child: Center(
            child: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                if (icon != null) ...[
                  icon!,
                  SizedBox(width: 8),
                ],
                Text(
                  title ?? "Let's Go",
                  textAlign: TextAlign.center,
                  style: defaultTextStyle,
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}