import 'package:flutter/material.dart';
import 'dart:async';
import '../../../../core/theme/app_colors.dart';
import '../../../map/data/repositories/taxi_repository.dart';

class LiveTaxiCounter extends StatefulWidget {
  const LiveTaxiCounter({super.key});

  @override
  State<LiveTaxiCounter> createState() => _LiveTaxiCounterState();
}

class _LiveTaxiCounterState extends State<LiveTaxiCounter> {
  final TaxiRepository _taxiRepository = TaxiRepository();
  StreamSubscription? _subscription;
  int _availableTaxis = 0;
  int _totalTaxis = 0;

  @override
  void initState() {
    super.initState();
    _subscription = _taxiRepository.taxiStream.listen((taxis) {
      if (mounted) {
        setState(() {
          _totalTaxis = taxis.length;
          _availableTaxis = taxis.where((t) => t.isAvailable).length;
        });
      }
    });
  }

  @override
  void dispose() {
    _subscription?.cancel();
    _taxiRepository.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: AppColors.cardBackground,
        borderRadius: BorderRadius.circular(16),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.05),
            blurRadius: 10,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Row(
        children: [
          // Animated Taxi Icon
          Container(
            padding: const EdgeInsets.all(12),
            decoration: BoxDecoration(
              color: AppColors.success.withValues(alpha: 0.1),
              shape: BoxShape.circle,
            ),
            child: const Icon(
              Icons.local_taxi,
              color: AppColors.success,
              size: 24,
            ),
          ),
          const SizedBox(width: 16),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text(
                  'Live таксы',
                  style: TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.w600,
                    color: AppColors.textPrimary,
                  ),
                ),
                const SizedBox(height: 4),
                Row(
                  children: [
                    Container(
                      width: 8,
                      height: 8,
                      decoration: const BoxDecoration(
                        color: AppColors.success,
                        shape: BoxShape.circle,
                      ),
                    ),
                    const SizedBox(width: 6),
                    Text(
                      '$_availableTaxis бос / $_totalTaxis жалпы',
                      style: const TextStyle(
                        fontSize: 14,
                        color: AppColors.textSecondary,
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
          // Pulsing indicator
          Container(
            width: 12,
            height: 12,
            decoration: BoxDecoration(
              color: AppColors.success,
              shape: BoxShape.circle,
              boxShadow: [
                BoxShadow(
                  color: AppColors.success.withValues(alpha: 0.5),
                  blurRadius: 8,
                  spreadRadius: 2,
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
