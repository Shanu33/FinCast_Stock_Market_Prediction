import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:mini_project_5thsem/Helpers/screen_size.dart';
import 'package:mini_project_5thsem/Provider/menu_provider.dart';
import 'package:mini_project_5thsem/Provider/theme_changer_provider.dart';
import 'package:mini_project_5thsem/Theme/color_config.dart';
import 'package:mini_project_5thsem/Theme/text_theme.dart';
import 'package:mini_project_5thsem/Screens/animated_menu.dart';
import 'package:mini_project_5thsem/Screens/input_field.dart';
import 'package:platform_screener/platform_screener.dart';
import 'package:provider/provider.dart';
import 'stock_widget.dart';
import 'package:mini_project_5thsem/Provider/search_bar_provider.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  final TextEditingController searchController = TextEditingController();

  @override
  Widget build(BuildContext context) {
    DeviceDetector.init(context);
    final menuChanger = Provider.of<MenuProvider>(context);
    final themeChanger = Provider.of<ThemeChangerProvider>(
      context,
      listen: false,
    );

    final textChanger=Provider.of<SearchBarProvider>(context);
    ScreenSize.init(context);

    var deviceQuery = DeviceDetector.isMobileBrowser;
    var themeQuery = themeChanger.getThemeMode == ThemeMode.light;

    return Scaffold(
      backgroundColor: Theme.of(context).scaffoldBackgroundColor,
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 5),
          child: Stack(
            children: [
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // --- Header ---
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(
                        "Home",
                        style: customTextTheme.HeadlineH3.copyWith(
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      GestureDetector(
                        onTap: () => menuChanger.showMainMenu(),
                        child: Consumer<ThemeChangerProvider>(
                          builder: (context, themeProvider, child) {
                            return SvgPicture.asset(
                              themeQuery
                                  ? "assets/images/dark_theme.svg"
                                  : "assets/images/ligth_theme.svg",
                              width: ScreenSize.Width * 8,
                              height: ScreenSize.Width * 8,
                            );
                          },
                        ),
                      ),
                    ],
                  ),

                  SizedBox(height: ScreenSize.Height * 3),

                  // --- Search Bar ---
                  InputField(
                    controller: searchController,
                    padding: const EdgeInsets.symmetric(
                        vertical: 10, horizontal: 25),
                    hintText: "Search stock",
                    hintTheme: customTextTheme.BodySmall.copyWith(
                      fontWeight: customWeight.regular,
                    ),
                    inputTheme: customTextTheme.BodyMedium.copyWith(
                      fontWeight: customWeight.regular,
                    ),
                    boxShadow: themeQuery
                        ? BoxShadow(
                      blurRadius: 4,
                      spreadRadius: 1.4,
                      color: Neutral.flashWhite,
                      offset: const Offset(0, 1.5),
                    )
                        : BoxShadow(
                      blurRadius: 0,
                      spreadRadius: 0,
                      color: Neutral.black,
                      offset: const Offset(-1, -1),
                    ),
                    fillColor:
                    themeQuery ? Neutral.white : DarkMode.charcoal,
                    icon1stUrl: themeQuery
                        ? "assets/images/Search.svg"
                        : "assets/images/Search_white.svg",
                    icon1stSize: [
                      ScreenSize.Width * 6,
                      ScreenSize.Width * 6,
                    ],
                    onChanged: (value){
                      setState(() {
                      });
                    },
                  ),

                  SizedBox(height: ScreenSize.Height * 2.5),

                  // --- Popular Stock Header ---
                  Text(
                    "Popular Stocks",
                    style: customTextTheme.HeadlineH4.copyWith(
                      fontWeight: customWeight.bold,
                    ),
                  ),

                  SizedBox(height: ScreenSize.Height * 2),

                  // --- Stock List (Scrollable) ---
                  Expanded(
                    child: PopularStocksWidget(searchQuery: searchController.text,),
                  ),
                ],
              ),

              // --- Overlays for Menus ---
              if (menuChanger.mainMenuVisible ||
                  menuChanger.themeModeMenuVisible ||
                  menuChanger.themeColorMenuVisible)
                Positioned.fill(
                  child: GestureDetector(
                    onTap: () => menuChanger.hideAll(),
                    child: Container(color: Colors.transparent),
                  ),
                ),

              // --- Pop-Up Menus Stack ---
              Stack(
                children: [
                  // THEME MODE MENU
                  IgnorePointer(
                    ignoring: !menuChanger.themeModeMenuVisible,
                    child: AnimatedPopupMenu(
                      isVisible: menuChanger.themeModeMenuVisible,
                      onOutsideTap: () => menuChanger.hideAll(),
                      top: ScreenSize.Width * 11,
                      horizontalPadding: 34.0,
                      left: deviceQuery
                          ? ScreenSize.Width * 55
                          : ScreenSize.Width * 50,
                      options: [
                        MenuOption(
                          title: "System",
                          onTap: () {
                            menuChanger.hideAll();
                            themeChanger.setThemeMode = ThemeMode.system;
                          },
                        ),
                        MenuOption(
                          title: "Light",
                          onTap: () {
                            menuChanger.hideAll();
                            themeChanger.setThemeMode = ThemeMode.light;
                          },
                        ),
                        MenuOption(
                          title: "Dark",
                          onTap: () {
                            menuChanger.hideAll();
                            themeChanger.setThemeMode = ThemeMode.dark;
                          },
                        ),
                      ],
                    ),
                  ),

                  // THEME COLOR MENU
                  IgnorePointer(
                    ignoring: !menuChanger.themeColorMenuVisible,
                    child: AnimatedPopupMenu(
                      isVisible: menuChanger.themeColorMenuVisible,
                      onOutsideTap: () => menuChanger.hideAll(),
                      top: ScreenSize.Width * 11,
                      horizontalPadding: 0,
                      left: deviceQuery
                          ? ScreenSize.Width * 55
                          : ScreenSize.Width * 50,
                      options: [
                        MenuOption(
                          iconWidget: _colorOption(green),
                          onTap: () {
                            menuChanger.hideAll();
                            themeChanger.setThemeColor = green;
                          },
                        ),
                        MenuOption(
                          iconWidget: _colorOption(vividBlue),
                          onTap: () {
                            menuChanger.hideAll();
                            themeChanger.setThemeColor = vividBlue;
                          },
                        ),
                        MenuOption(
                          iconWidget: _colorOption(brightRed),
                          onTap: () {
                            menuChanger.hideAll();
                            themeChanger.setThemeColor = brightRed;
                          },
                        ),
                      ],
                    ),
                  ),

                  // MAIN MENU
                  IgnorePointer(
                    ignoring: !menuChanger.mainMenuVisible,
                    child: AnimatedPopupMenu(
                      horizontalPadding: 0.0,
                      isVisible: menuChanger.mainMenuVisible,
                      onOutsideTap: () => menuChanger.hideAll(),
                      top: ScreenSize.Width * 11,
                      left: deviceQuery
                          ? ScreenSize.Width * 55
                          : ScreenSize.Width * 50,
                      options: [
                        MenuOption(
                          title: "Theme Mode",
                          icon: Icons.light_mode,
                          onTap: () => menuChanger.showThemeModeMenu(),
                        ),
                        MenuOption(
                          title: "Theme Color",
                          icon: Icons.color_lens,
                          onTap: () => menuChanger.showThemeColorMenu(),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _colorOption(Color color) => Container(
    width: ScreenSize.Width * 30,
    height: ScreenSize.Height * 4,
    decoration: BoxDecoration(
      borderRadius: BorderRadius.circular(20),
      color: color,
    ),
  );
}
