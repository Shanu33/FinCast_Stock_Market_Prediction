import 'package:flutter/material.dart';
import 'package:mini_project_5thsem/Helpers/screen_size.dart';

class AmountField extends StatelessWidget{
  final Color fillColor, borderColor;
  final double borderWidth, radius;
  final bool isBorder;
  final hintText;
  final TextStyle hintTheme,inputTheme;

  AmountField({
    super.key,
    required this.hintText,
    required this.hintTheme,
    this.fillColor = const Color(0xFFF0F0F0),
    this.isBorder = false,
    this.borderWidth = 2.0,
    this.borderColor = Colors.transparent,
    this.radius = 30.0,
   required this.inputTheme
  });
  @override
  Widget build(BuildContext context)
  {
    ScreenSize.init(context);
    return Container(
      width: ScreenSize.Width * 88,
      height: ScreenSize.Height * 12,
      decoration: BoxDecoration(
        color: isBorder ? borderColor : fillColor,
        borderRadius: BorderRadius.circular(radius),
      ),
      child: Container(
        width: (ScreenSize.Width * 88) - 2,
        height: (ScreenSize.Height * 12) - 2,
        decoration: BoxDecoration(color: fillColor),

        child: Align(
          alignment: Alignment.center,
          child:TextField(
            style: inputTheme.copyWith(
              backgroundColor: Colors.transparent,
            ),
            decoration: InputDecoration(
              hintText: hintText,
              hintStyle: hintTheme,
            ),
          ),
        ),
      ),
    );
  }
}
