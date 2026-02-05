import 'package:flutter/material.dart';
import '../../../../core/theme/app_colors.dart';

class RouteInfoCard extends StatelessWidget {
  final String startLocation;
  final String endLocation;
  final String distance;
  final String time;

  const RouteInfoCard({
    super.key,
    required this.startLocation,
    required this.endLocation,
    required this.distance,
    required this.time,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: AppColors.background,
        borderRadius: BorderRadius.circular(12),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          _InfoRow(
            label: 'Тұрған жеріңіз:',
            value: startLocation,
          ),
          const SizedBox(height: 8),
          _InfoRow(
            label: 'Баратын жеріңіз:',
            value: endLocation,
          ),
          const Divider(height: 24),
          _InfoRow(
            label: 'Қашықтық:',
            value: distance,
          ),
          const SizedBox(height: 8),
          _InfoRow(
            label: 'Уақыт:',
            value: time,
          ),
        ],
      ),
    );
  }
}

class _InfoRow extends StatelessWidget {
  final String label;
  final String value;

  const _InfoRow({
    required this.label,
    required this.value,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Text(
          label,
          style: const TextStyle(
            fontSize: 14,
            fontWeight: FontWeight.w600,
            color: AppColors.textPrimary,
          ),
        ),
        const SizedBox(width: 8),
        Expanded(
          child: Text(
            value,
            style: const TextStyle(
              fontSize: 14,
              color: AppColors.textSecondary,
            ),
          ),
        ),
      ],
    );
  }
}
