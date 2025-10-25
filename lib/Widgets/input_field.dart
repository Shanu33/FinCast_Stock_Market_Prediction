import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:mini_project_5thsem/Helpers/screen_size.dart';

class InputField extends StatefulWidget {
  final Color fillColor, borderColor;
  final double borderWidth, radius;
  final bool isBorder;
  final BoxShadow? boxShadow;
  final EdgeInsetsGeometry padding;
  final String hintText;
  final TextStyle hintTheme, inputTheme;
  final String? icon1stUrl, icon2ndUrl;
  final List<double>? icon1stSize, icon2ndSize;
  final double bothIconGap;
  final TextEditingController? controller;
  final Function(String)? onChanged;

  const InputField({
    super.key,
    this.fillColor = const Color(0xFFF0F0F0),
    this.isBorder = false,
    this.borderWidth = 2.0,
    this.borderColor = Colors.transparent,
    this.radius = 50.0,
    this.boxShadow,
    this.padding = const EdgeInsets.symmetric(horizontal: 12, vertical: 0),
    required this.hintText,
    required this.hintTheme,
    required this.inputTheme,
    this.icon1stUrl,
    this.icon2ndUrl,
    this.icon1stSize = const [0.0, 0.0],
    this.icon2ndSize = const [0.0, 0.0],
    this.bothIconGap = 0.0,
    this.controller,
    this.onChanged,
  });

  @override
  State<InputField> createState() => _InputFieldState();
}

class _InputFieldState extends State<InputField> {
  @override
  Widget build(BuildContext context) {
    ScreenSize.init(context);

    return Container(
      width: ScreenSize.Width * 88,
      height: ScreenSize.Height * 8.3,
      decoration: BoxDecoration(
        color: widget.fillColor,
        borderRadius: BorderRadius.circular(widget.radius),
        border: widget.isBorder
            ? Border.all(color: widget.borderColor, width: widget.borderWidth)
            : null,
        boxShadow: widget.boxShadow != null ? [widget.boxShadow!] : null,
      ),
      padding: widget.padding,
      child: Row(
        children: [
          Expanded(
            child: TextField(
              controller: widget.controller,
              style:
              widget.inputTheme.copyWith(backgroundColor: Colors.transparent),
              decoration: InputDecoration(
                hintText: widget.hintText,
                hintStyle: widget.hintTheme,
                border: InputBorder.none,
                isDense: true,
                contentPadding: const EdgeInsets.symmetric(vertical: 8),
              ),
              onChanged: widget.onChanged,
            ),
          ),

          if (widget.icon1stUrl != null)
            SvgPicture.asset(
              widget.icon1stUrl!,
              width: widget.icon1stSize?[0] ?? 24,
              height: widget.icon1stSize?[1] ?? 24,
            ),
          SizedBox(width: widget.bothIconGap),
          if (widget.icon2ndUrl != null)
            SvgPicture.asset(
              widget.icon2ndUrl!,
              width: widget.icon2ndSize?[0] ?? 24,
              height: widget.icon2ndSize?[1] ?? 24,
            ),
        ],
      ),
    );
  }
}
