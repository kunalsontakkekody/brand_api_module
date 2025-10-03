import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../themes/my_app_assets.dart';

///This is custom widget which takes network image url,height and width and boolean value to show progress percentage for
///showing network along with loading widget, error widget and hero animation along with it.
class MyCacheImgLoader extends StatelessWidget {
  final String? imgUrl;
  final double height;
  final double width;
  final bool showProgress;

  const MyCacheImgLoader({
    super.key,
    required this.imgUrl,
    required this.height,
    required this.width,
    this.showProgress = false,
  });

  @override
  Widget build(BuildContext context) {
    if (imgUrl == null) {
      return Card(
        child: Container(
          width: width,
          height: height,
          alignment: Alignment.center,
          child: FittedBox(child: Icon(Icons.logo_dev_rounded)),
        ),
      );
    }
    return ClipRRect(
      borderRadius: BorderRadius.circular(20.r),
      child: Hero(
        // unique tag is image url for animation of hero
        tag: imgUrl!,
        child: CachedNetworkImage(
          height: height,
          width: width,
          fit: BoxFit.fill,
          imageUrl: imgUrl!,
          errorWidget: (context, url, error) {
            // assets error gif image that display in case error occur
            return Image.asset(
              MyAppAssets.errorGif,
              height: height,
              width: width,
              fit: BoxFit.fill,
            );
          },
          progressIndicatorBuilder: (context, url, progress) {
            // shows the progress indicator with percentage if showProgress has true value
            if (showProgress) {
              return Center(
                child: CircularProgressIndicator(value: progress.progress),
              );
            }
            // assets gif image that display while loading
            return Image.asset(
              MyAppAssets.loadingGif,
              height: height,
              width: width,
              fit: BoxFit.fill,
            );
          },
        ),
      ),
    );
  }
}
