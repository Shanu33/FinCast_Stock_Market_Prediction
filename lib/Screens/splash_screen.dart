import 'package:flutter/material.dart';
import 'package:mini_project_5thsem/Provider/theme_changer_provider.dart';
import 'package:mini_project_5thsem/Screens/onboarding_screen1.dart';
import 'package:mini_project_5thsem/Theme/color_config.dart';
import 'package:mini_project_5thsem/Helpers/screen_size.dart';
import 'package:mini_project_5thsem/Theme/text_theme.dart';
import 'package:provider/provider.dart';

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen>
    with TickerProviderStateMixin {
  late AnimationController bar1Controller, bar2Controller, bar3Controller;
  late Animation<double> bar1Height, bar2Height, bar3Height;
  late CurvedAnimation bar1, bar2, bar3;
  bool _bar3Started = false;
  bool _bar2Started = false;
  bool _bar3ReturnedToZero = false;
  @override
  void initState() {
    // TODO: implement initState
    super.initState();

    bar1Controller = AnimationController(
      vsync: this,
      duration: Duration(milliseconds: 1500),
    );
    bar2Controller = AnimationController(
      vsync: this,
      duration: Duration(milliseconds: 1500),
    );
    bar3Controller = AnimationController(
      vsync: this,
      duration: Duration(milliseconds: 1500),
    );

    bar1 = CurvedAnimation(parent: bar1Controller, curve: Curves.easeInOut);
    bar2 = CurvedAnimation(parent: bar2Controller, curve: Curves.easeInOut);
    bar3 = CurvedAnimation(parent: bar3Controller, curve: Curves.easeInOut);

    bar1Height = Tween<double>(begin: 0, end: 28).animate(bar1);
    bar2Height = Tween<double>(begin: 0, end: 10).animate(bar2);
    bar3Height = Tween<double>(begin: 0, end: 38).animate(bar3);

    bar1Controller.addListener(() {
      final v = bar1Controller.value;
      if (v >= 0.20 && !_bar3Started) {
        _bar3Started = true;
        bar3Controller.forward();
      }
    });

    bar3Controller.addListener(() {
      if (bar3Controller.value >= 0.10 && !_bar2Started) {
        _bar2Started = true;
        bar2Controller.forward();
      }
    });

    bar1Controller.forward();
    // bar2Controller.forward();
    // bar3Controller.forward();

    Future.delayed(Duration(milliseconds: 3000), () {
      Navigator.pushReplacement(
        context,
        MaterialPageRoute(builder: (_) => ProductTour1()),
      );
    });
  }

  @override
  void dispose() {
    // TODO: implement dispose
    super.dispose();
    bar1Controller.dispose();
    bar2Controller.dispose();
    bar3Controller.dispose();
  }

  @override
  Widget build(BuildContext context) {
    var themeChanger=Provider.of<ThemeChangerProvider>(context);
    print("build");
    ScreenSize.init(context);
    return Scaffold(
      backgroundColor: themeChanger.getThemeColor,
      body: SafeArea(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.end,
          children: [
            Column(
              children: [
                SizedBox(
                  height: ScreenSize.Height * 5.2,
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    crossAxisAlignment: CrossAxisAlignment.end,
                    children: [
                      AnimatedBuilder(
                        animation: bar1Controller,
                        builder: (childContext, child) {
                          return Align(
                            alignment: Alignment.bottomCenter,
                            child: Container(
                              width: ScreenSize.Width * 7.7,
                              height: bar1Height.value,
                              color: Neutral.black,
                            ),
                          );
                        },
                      ),
                      SizedBox(width: ScreenSize.Width * 2.5),
                      AnimatedBuilder(
                        animation: bar2Controller,
                        builder: (childContext, child) {
                          return Align(
                            alignment: Alignment.bottomCenter,
                            child: Container(
                              width: ScreenSize.Width * 7.7,
                              height: bar2Height.value,
                              color: Neutral.black,
                            ),
                          );
                        },
                      ),
                      SizedBox(width: ScreenSize.Width * 2.5),
                      AnimatedBuilder(
                        animation: bar3Controller,
                        builder: (childContext, child) {
                          return Align(
                            alignment: Alignment.bottomCenter,
                            child: Container(
                              width: ScreenSize.Width * 7.7,
                              height: bar3Height.value,
                              color: Neutral.black,
                            ),
                          );
                        },
                      ),
                    ],
                  ),
                ),
                Text(
                  "FinCast",
                  style: customTextTheme.HeadlineH1.copyWith(
                    fontWeight: customWeight.bold,
                    color: Neutral.black,
                    height: 0.741,
                  ),
                ),
              ],
            ),
            Padding(
              padding: EdgeInsets.only(top: ScreenSize.Height*37,bottom: ScreenSize.Height*4.5),
              child: Text(
                "Your smart toolkit for stock \ninvestment apps",
                textAlign: TextAlign.center,
                style: customTextTheme.BodySmall.copyWith(
                  fontWeight: customWeight.bold,
                  color: Neutral.black,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
