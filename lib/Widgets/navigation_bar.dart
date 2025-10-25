import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:mini_project_5thsem/Helpers/screen_size.dart';

class NavigationBar extends StatefulWidget {
  const NavigationBar({super.key});

  @override
  State<NavigationBar> createState() => _NavigationBarState();
}

class _NavigationBarState extends State<NavigationBar> {
  @override
  Widget build(BuildContext context) {
    ScreenSize.init(context);
    return Container(
      width:ScreenSize.Width*88,
      height: ScreenSize.Height*9.5,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(50),
        boxShadow: [
          BoxShadow(
            color: Colors.grey.shade300,
            blurRadius: 50,
          )
        ]
      ),
      child: Row(
        children: [
         Column(
           children: [
             SvgPicture.asset(""),
             Text("")
           ],
         ),

          Column(
            children: [
              SvgPicture.asset(""),
              Text("")
            ],
          ),
          Column(
            children: [
              SvgPicture.asset(""),
              Text("")
            ],
          ),
          Column(
            children: [
              SvgPicture.asset(""),
              Text("")
            ],
          ),
        ],
      ),
    );
  }
}
