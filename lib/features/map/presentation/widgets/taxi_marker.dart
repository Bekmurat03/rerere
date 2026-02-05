import 'package:flutter/material.dart';
import '../../../../core/theme/app_colors.dart';

class TaxiMarkerWidget extends StatelessWidget {
  final bool isAvailable;
  final VoidCallback onTap;

  const TaxiMarkerWidget({
    super.key,
    required this.isAvailable,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        width: 40,
        height: 40,
        decoration: BoxDecoration(
          color: isAvailable ? AppColors.success : Colors.grey,
          shape: BoxShape.circle,
          border: Border.all(
            color: Colors.white,
            width: 3,
          ),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withValues(alpha: 0.3),
              blurRadius: 8,
              offset: const Offset(0, 2),
            ),
          ],
        ),
        child: const Icon(
          Icons.local_taxi,
          color: Colors.white,
          size: 20,
        ),
      ),
    );
  }
}
