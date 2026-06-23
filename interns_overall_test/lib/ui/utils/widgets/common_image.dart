import 'package:flutter/material.dart';

class CommonAssetImage extends StatelessWidget {
  final String url;
  final double? width;
  final double? height;
  final BoxFit? boxFit;

  const CommonAssetImage({super.key, required this.url, this.width, this.height, this.boxFit});

  @override
  Widget build(BuildContext context) {
    return Image.asset(url, width: width, height: height, fit: boxFit);
  }
}