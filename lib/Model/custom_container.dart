import 'package:flutter/material.dart';

class CustomContainer extends StatelessWidget {
  final String imageAsset;
  final List<Color>? colors;
  const CustomContainer({
    super.key,
    required this.imageAsset,
    this.colors,
  });

  @override
  Widget build(BuildContext context) {
    final List<Color> defaultColors = colors ?? [
      const Color.fromRGBO(55, 182, 233, 1),
      const Color.fromRGBO(72, 92, 236, 1),
      const Color.fromRGBO(75, 76, 237, 1),
    ];
    return Container(
      height: 55,
      width: 55,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(10),
        gradient: LinearGradient(
          colors: defaultColors,
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
      ),
      child: Image.asset(imageAsset),
    );
  }
}
