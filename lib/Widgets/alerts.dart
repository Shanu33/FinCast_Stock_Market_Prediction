import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:mini_project_5thsem/Theme/color_config.dart';
import 'package:mini_project_5thsem/Helpers/screen_size.dart';
enum alertType{
  alert,
  success,
  error,
  none
}

class Alerts extends StatefulWidget {
  final alertType alertConst;
  Alerts({super.key, this.alertConst=alertType.success});

  @override
  State<Alerts> createState() => _AlertsState();
}



class _AlertsState extends State<Alerts> {
  Map<String, String> images = {
    "alert": "assets/images/white_alert.svg",
    "success": "assets/images/right.svg",
    "error": "assets/images/X_white.svg",
  };

  @override
  Widget build(BuildContext context) {
    ScreenSize.init(context);
    final double minSize = ScreenSize.Width * 10;
    final double maxSize = ScreenSize.Width * 35.5;
    print(minSize);
    print(maxSize);
    return TweenAnimationBuilder<double>(
      tween: Tween<double>(begin:minSize, end: maxSize),
      duration: Duration(milliseconds: 1500),
      curve: Curves.easeInOut,
      builder: (context, size, child) {
        print(size);
        return Center(
          child: Container(
            width: size,
            height: size,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              color: widget.alertConst == alertType.alert
                  ? vividBlue.shade500
                  : widget.alertConst==alertType.success
                  ? green.shade500
                  : brightRed.shade500,

              boxShadow: [
                BoxShadow(
                  color:  widget.alertConst == alertType.alert
                      ? vividBlue.shade100
                      : widget.alertConst==alertType.success
                      ? green.shade100
                      : brightRed.shade100,
                 // blurRadius: 0,
                  spreadRadius: size/12,
                ),
              ],
            ),
            child: Center(
              child: SvgPicture.asset(
                  widget.alertConst == alertType.alert
                  ? images["alert"]!
                  : widget.alertConst ==alertType.success
                  ? images["success"]!
                  : images["error"]!,
                width:widget.alertConst==alertType.alert?size*0.7:widget.alertConst==alertType.success?size*0.4:size*0.7,
                height:widget.alertConst==alertType.alert?size*0.7:widget.alertConst==alertType.success?size*0.4:size*0.7,
                        ),
            )
          ),
        );
      },
    );
  }
}
