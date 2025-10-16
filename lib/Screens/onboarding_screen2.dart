import 'package:figma_squircle/figma_squircle.dart';
import 'package:flutter/material.dart';
import 'package:mini_project_5thsem/Helpers/slide_navigator.dart';
import 'package:mini_project_5thsem/Screens/home.dart';
import 'package:mini_project_5thsem/Screens/onboarding_screen1.dart';
import 'package:mini_project_5thsem/Theme/color_config.dart';
import 'package:mini_project_5thsem/Helpers/screen_size.dart';
import 'package:mini_project_5thsem/Theme/text_theme.dart';
import 'package:mini_project_5thsem/Screens/main.dart';

class ProductTour2 extends StatelessWidget {
  const ProductTour2({super.key});

  @override
  Widget build(BuildContext context) {
    ScreenSize.init(context);
    return Scaffold(
      backgroundColor: Theme.of(context).scaffoldBackgroundColor,
      body: Stack(
        children: [
          Container(
            width: ScreenSize.Width * 100,
            height: ScreenSize.Height * 62,
            child: Image.asset(
              "assets/images/onboarding2.png",
              fit: BoxFit.cover,
            ),
          ),
          Align(
            alignment: Alignment(0, 1.17),
            child: Container(
              width: ScreenSize.Width * 100, //1000 or 9.9 for webapp
              height: ScreenSize.Height * 48,
              decoration: ShapeDecoration(
                color: Theme.of(context).scaffoldBackgroundColor,
                shape: SmoothRectangleBorder(
                  borderRadius: SmoothBorderRadius.only(
                    topLeft: SmoothRadius(cornerRadius: 60, cornerSmoothing: 1),
                    topRight: SmoothRadius(
                      cornerRadius: 60,
                      cornerSmoothing: 1,
                    ),
                  ),
                ),
              ),
              child: Container(
                padding: EdgeInsets.all(0.0),
                width: ScreenSize.Width * 38,
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: [
                    Text(
                      "Your Smart Companion\nfor Stock Investing",
                      maxLines: 3,
                      textAlign: TextAlign.center,
                      style: customTextTheme.HeadlineH2.copyWith(
                        fontWeight: customWeight.bold,
                      ),
                    ),
                    SizedBox(height: ScreenSize.Height * 1),
                    Text(
                      "Explore top stocks and stay updated with global\nmarket trends anytime, anywhere",
                      maxLines: 2,
                      textAlign: TextAlign.center,
                      style: customTextTheme.BodySmall.copyWith(
                        fontWeight: customWeight.regular,
                      ),
                    ),
                    //SizedBox(height: ScreenSize.Height*12,),
                    Padding(
                      padding: EdgeInsets.only(
                        left: 26,
                        right: 26,
                        top: ScreenSize.Height * 13.8,
                        bottom: ScreenSize.Height * 4,
                      ),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          TextButton(
                            onPressed: () {
                             SlideNavigator.back(context);
                              /*Navigator.pop(
                                context,
                                MaterialPageRoute(
                                  builder: (_) => ProductTour1(),
                                ),
                              );*/
                            },
                            child: Text(
                              "Back",
                              style: customTextTheme.BodyMedium.copyWith(
                                fontWeight: customWeight.bold,
                              ),
                            ),
                          ),
                          ElevatedButton(
                            onPressed: () {
                              SlideNavigator.next(context, HomePage());
                            },
                            style: ElevatedButton.styleFrom(
                              minimumSize: Size(
                                ScreenSize.Width * 31,
                                ScreenSize.Height * 6.5,
                              ),
                            ),
                            child: Text("Finish"),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
