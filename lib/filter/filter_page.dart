import 'package:flutter/material.dart';
import '../widget/filter_carousel.dart';

class FilterPage extends StatelessWidget {
  final String imagePath;

  const FilterPage({super.key, required this.imagePath});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: PhotoFilterCarousel(
        imagePath: imagePath,
      ),
    );
  }
}