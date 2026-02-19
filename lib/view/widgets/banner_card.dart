import 'package:flutter/material.dart';

class BannerCard extends StatelessWidget {
  final String image;

  const BannerCard({
    super.key,
    required this.image,
  });

  @override
  Widget build(BuildContext context) {
    return ClipRRect(
      borderRadius: BorderRadius.circular(16),
      child: Image.asset(
        image,
        fit: BoxFit.cover,
      ),
    );
  }
}
