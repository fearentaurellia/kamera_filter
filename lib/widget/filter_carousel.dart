import 'dart:io';
import 'package:flutter/material.dart';
import 'filter_selector.dart';

@immutable
class PhotoFilterCarousel extends StatefulWidget {
  final String imagePath;

  const PhotoFilterCarousel({
    super.key,
    required this.imagePath,
  });

  @override
  State<PhotoFilterCarousel> createState() =>
      _PhotoFilterCarouselState();
}

class _PhotoFilterCarouselState extends State<PhotoFilterCarousel> {
  final _filters = [
    Colors.white,
    ...List.generate(
      Colors.primaries.length,
      (index) => Colors.primaries[index],
    )
  ];

  final _filterColor = ValueNotifier<Color>(Colors.white);

  void _onFilterChanged(Color value) {
    _filterColor.value = value;
  }

  @override
  Widget build(BuildContext context) {
    return Material(
      color: Colors.black,
      child: Stack(
        children: [
          Positioned.fill(child: _buildPhoto()),
          Positioned(
            left: 0,
            right: 0,
            bottom: 0,
            child: _buildSelector(),
          ),
        ],
      ),
    );
  }

  Widget _buildPhoto() {
    return ValueListenableBuilder<Color>(
      valueListenable: _filterColor,
      builder: (context, color, child) {
        return Image.file(
          File(widget.imagePath),
          color: color.withOpacity(0.5),
          colorBlendMode: BlendMode.color,
          fit: BoxFit.cover,
        );
      },
    );
  }

  Widget _buildSelector() {
    return FilterSelector(
      filters: _filters,
      onFilterChanged: _onFilterChanged,
      imagePath: widget.imagePath
    );
  }
}