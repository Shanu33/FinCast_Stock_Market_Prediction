import 'package:flutter/material.dart';
import 'package:mini_project_5thsem/Helpers/screen_size.dart';
import 'package:mini_project_5thsem/Theme/color_config.dart';
import 'package:mini_project_5thsem/Theme/text_theme.dart';

class AnimatedPopupMenu extends StatelessWidget {
  final bool isVisible;
  final VoidCallback onOutsideTap;
  final double top;
  final double left;
  final List<MenuOption> options;
  final double horizontalPadding;

  const AnimatedPopupMenu({
    super.key,
    required this.isVisible,
    required this.onOutsideTap,
    required this.top,
    required this.left,
    required this.horizontalPadding,
    required this.options,
  });

  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        // Outside tap overlay
        if (isVisible)
          Positioned.fill(
            child: GestureDetector(
              onTap: onOutsideTap,
              child: Container(color: Colors.transparent),
            ),
          ),

        // Animated menu
        AnimatedPositioned(
          duration: const Duration(milliseconds: 300),
          top: isVisible ? top : top - 20,
          left: left,
          child: AnimatedOpacity(
            duration: const Duration(milliseconds: 300),
            opacity: isVisible ? 1 : 0,
            child: AnimatedScale(
              duration: const Duration(milliseconds: 300),
              scale: isVisible ? 1 : 0.8,
              child: Container(
                padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 15),
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(20),
                  color: Theme.of(context).scaffoldBackgroundColor,
                  boxShadow: [
                    BoxShadow(
                      color: Neutral.flashWhite.withOpacity(1),
                      blurRadius: 8,
                      spreadRadius: 1,
                      offset: const Offset(0, 3.5),
                    ),
                  ],
                ),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: options.map((opt) {
                    return Padding(
                      padding: EdgeInsets.symmetric(
                          vertical: 6, horizontal: horizontalPadding),
                      child: InkWell(
                        onTap: opt.onTap,
                        child: opt.title != null && opt.title!.isNotEmpty
                            ? Row(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            if (opt.iconWidget != null)
                              Padding(
                                padding: const EdgeInsets.only(right: 8.0),
                                child: opt.iconWidget!,
                              )
                            else if (opt.icon != null)
                              Padding(
                                padding: const EdgeInsets.only(right: 8.0),
                                child: Icon(opt.icon, size: 18),
                              ),
                            Text(opt.title!, style: customTextTheme.BodyLarg),
                          ],
                        )
                            : Center(
                          child: opt.iconWidget ??
                              Icon(opt.icon ?? Icons.circle, size: 20),
                        ),
                      ),
                    );
                  }).toList(),
                ),
              ),
            ),
          ),
        ),
      ],
    );
  }
}

class MenuOption {
  final String? title; // optional
  final IconData? icon; // optional
  final Widget? iconWidget; // optional custom widget
  final VoidCallback onTap;

  MenuOption({this.title, this.icon, this.iconWidget, required this.onTap});
}
