import 'package:material_ui/material_ui.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:flutter_seed/core/config/app_screen.dart';
import 'package:flutter_seed/core/utility/color_utility.dart';

class SvgImage extends StatelessWidget {
  const SvgImage(
    this.assetName, {
    super.key,
    this.width,
    this.height,
    this.fit = BoxFit.contain,
    this.color,
  });
  final String assetName;
  final double? width;
  final double? height;
  final BoxFit fit;
  final Color? color;

  @override
  Widget build(BuildContext context) {
    return SvgPicture.asset(
      assetName,
      fit: fit,
      height: height ?? twentyTwoPx,
      width: width ?? twentyTwoPx,
      colorFilter: color == null ? null : buildColorFilter(color),
    );
  }
}
