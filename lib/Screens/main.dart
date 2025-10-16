import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:mini_project_5thsem/Provider/like_provider.dart';
import 'package:mini_project_5thsem/Provider/theme_changer_provider.dart';
import 'package:mini_project_5thsem/Provider/menu_provider.dart';
import 'package:mini_project_5thsem/Provider/search_bar_provider.dart';
import 'package:mini_project_5thsem/Screens/splash_screen.dart';
import 'package:mini_project_5thsem/Theme/color_config.dart';
import 'package:mini_project_5thsem/Theme/text_theme.dart';
import 'package:provider/provider.dart';
import 'package:webview_flutter/webview_flutter.dart';
void main() {
  WidgetsFlutterBinding.ensureInitialized();

  WidgetsFlutterBinding.ensureInitialized();
  SystemChrome.setPreferredOrientations([
    DeviceOrientation.portraitUp,
    DeviceOrientation.portraitDown
  ]).then((_){runApp(MultiProvider(
    providers: [
      ChangeNotifierProvider(create: (_) => ThemeChangerProvider()),
      ChangeNotifierProvider(create: (_) => MenuProvider()),
      ChangeNotifierProvider(create: (_) => SearchBarProvider()),
    ],
    child: HomeScreen(),
  ),);});
}

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final themeChanger = Provider.of<ThemeChangerProvider>(context);
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      themeMode: themeChanger.getThemeMode,
      theme: ThemeData(
        primaryColor: green,
        scaffoldBackgroundColor: Neutral.white,
        textButtonTheme: TextButtonThemeData(
          style: ButtonStyle(
            foregroundColor:  MaterialStateProperty.all(Neutral.black),
            overlayColor: MaterialStateProperty.all(Colors.transparent),
          ),
        ),
        elevatedButtonTheme: ElevatedButtonThemeData(
          style: ElevatedButton.styleFrom(
            padding: EdgeInsets.all(0.0),
            elevation: 0,
            backgroundColor: themeChanger.getThemeColor, // button bg
            foregroundColor: Neutral.black, // text color
            textStyle: customTextTheme.HeadlineH5.copyWith(
              fontWeight: customWeight.bold,

            ),
          ),
        ),
      ),
      darkTheme: ThemeData.dark().copyWith(
       //' primaryColor: Colors.green,
        scaffoldBackgroundColor: Neutral.black,
        appBarTheme: const AppBarTheme(
          backgroundColor: Colors.black,
          foregroundColor: Colors.white,
          elevation: 0,
        ),
        elevatedButtonTheme: ElevatedButtonThemeData(
          style: ElevatedButton.styleFrom(
            backgroundColor: themeChanger.getThemeColor,
            foregroundColor: themeChanger.getThemeColor == vividBlue
                ? Neutral.white
                : Neutral.black,
            textStyle: customTextTheme.HeadlineH5.copyWith(
              fontWeight: customWeight.bold,
            ),
          ),
        ),
        textButtonTheme: TextButtonThemeData(
          style: ButtonStyle(
            foregroundColor: MaterialStateProperty.all(Colors.white),
            overlayColor: MaterialStateProperty.all(Colors.transparent),
          ),
        ),
      ),


      home: SplashScreen(),
    );
  }
}
