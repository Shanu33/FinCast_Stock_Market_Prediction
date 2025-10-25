import 'package:flutter/material.dart';
import 'package:mini_project_5thsem/Provider/like_provider.dart';
import 'package:mini_project_5thsem/Theme/color_config.dart';
import 'package:mini_project_5thsem/Helpers/screen_size.dart';
import 'package:provider/provider.dart';

class Like extends StatelessWidget {
  Like({super.key});

  @override
  Widget build(BuildContext context) {
    print("build");
    final LikeProvider likeProvider = Provider.of<LikeProvider>(
      context,
      listen: false,
    );
    ScreenSize.init(context);
    return InkWell(
        splashColor: Colors.transparent,
        highlightColor: Colors.transparent,
        hoverColor: Colors.transparent,
        onTap: () {
          likeProvider.toggleLike();
        },
        child: Consumer<LikeProvider>(
          builder: (context, likeProvider, child) {
            return Container(
              width: ScreenSize.Width * 13,
              height: ScreenSize.Width * 13,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                color: likeProvider.isLiked
                    ? brightRed.shade700
                    : Neutral.flashWhite,
              ),
              child: Icon(
                Icons.favorite,
                color: likeProvider.isLiked
                    ? Neutral.white
                    : brightRed.shade700,
                size: ScreenSize.Width * 8,
              ),
            );
          },
        ),
      );
  }
}
