import 'package:flutter/material.dart';
import '../../../../core/theme/app_colors.dart';

class LogoHeader extends StatelessWidget {
  const LogoHeader({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(24),
      decoration: BoxDecoration(
        color: AppColors.cardBackground,
        borderRadius: BorderRadius.circular(20),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.05),
            blurRadius: 10,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: RichText(
        text: const TextSpan(
          style: TextStyle(
            fontSize: 28,
            fontWeight: FontWeight.w600,
          ),
          children: [
            TextSpan(
              text: 'Zhanaozen',
              style: TextStyle(color: AppColors.secondary),
            ),
            TextSpan(
              text: 'Taxi',
              style: TextStyle(color: AppColors.primary),
            ),
          ],
        ),
      ),
    );
  }
}
