import 'package:flutter/material.dart';
import '../../theme.dart';

class StarsChip extends StatelessWidget {
  const StarsChip({super.key, required this.rating});

  final double rating;

  @override
  Widget build(BuildContext context) {
    return Chip(
      avatar: const Icon(
        Icons.star,
        size: 18,
        color: Colors.white,
      ),
      label: Text(
        rating.toStringAsFixed(1),
        style: const TextStyle(color: Colors.white),
      ),
      backgroundColor: AppColors.main,
    );
  }
}
