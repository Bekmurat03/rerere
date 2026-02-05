import 'package:flutter/material.dart';
import 'package:flutter_map/flutter_map.dart';
import 'package:latlong2/latlong.dart';
import 'package:go_router/go_router.dart';
import 'dart:async';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/constants/app_constants.dart';
import '../widgets/map_legend.dart';
import '../widgets/taxi_marker.dart';
import '../widgets/taxi_info_sheet.dart';
import '../../data/models/taxi_model.dart';
import '../../data/repositories/taxi_repository.dart';

class MapPage extends StatefulWidget {
  const MapPage({super.key});

  @override
  State<MapPage> createState() => _MapPageState();
}

class _MapPageState extends State<MapPage> {
  final MapController _mapController = MapController();
  final TaxiRepository _taxiRepository = TaxiRepository();
  
  LatLng? _startPoint;
  LatLng? _endPoint;
  List<TaxiModel> _taxis = [];
  TaxiModel? _selectedTaxi;
  StreamSubscription? _taxiSubscription;

  @override
  void initState() {
    super.initState();
    // Live такси данных алу
    _taxiSubscription = _taxiRepository.taxiStream.listen((taxis) {
      if (mounted) {
        setState(() {
          _taxis = taxis;
        });
      }
    });
  }

  @override
  void dispose() {
    _taxiSubscription?.cancel();
    _taxiRepository.dispose();
    super.dispose();
  }

  void _onTaxiTap(TaxiModel taxi) {
    setState(() {
      _selectedTaxi = taxi;
    });
    showModalBottomSheet(
      context: context,
      backgroundColor: Colors.transparent,
      builder: (context) => TaxiInfoSheet(taxi: taxi),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: AppColors.textPrimary),
          onPressed: () => context.pop(),
        ),
        title: const Text(
          'Карта',
          style: TextStyle(color: AppColors.textPrimary),
        ),
        actions: [
          // Live такси саны
          Container(
            margin: const EdgeInsets.only(right: 16),
            padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
            decoration: BoxDecoration(
              color: AppColors.success.withValues(alpha: 0.1),
              borderRadius: BorderRadius.circular(20),
            ),
            child: Row(
              children: [
                const Icon(
                  Icons.local_taxi,
                  size: 16,
                  color: AppColors.success,
                ),
                const SizedBox(width: 4),
                Text(
                  '${_taxis.where((t) => t.isAvailable).length}',
                  style: const TextStyle(
                    color: AppColors.success,
                    fontWeight: FontWeight.bold,
                    fontSize: 14,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(20.0),
          child: Column(
            children: [
              // Logo Header
              Container(
                width: double.infinity,
                padding: const EdgeInsets.all(20),
                decoration: BoxDecoration(
                  color: AppColors.cardBackground,
                  borderRadius: BorderRadius.circular(16),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    RichText(
                      text: const TextSpan(
                        style: TextStyle(
                          fontSize: 24,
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
                    const SizedBox(height: 12),
                    Row(
                      children: [
                        const Icon(
                          Icons.local_taxi,
                          size: 16,
                          color: AppColors.textSecondary,
                        ),
                        const SizedBox(width: 8),
                        Text(
                          'Жалпы: ${_taxis.length} такси',
                          style: const TextStyle(
                            fontSize: 14,
                            color: AppColors.textSecondary,
                          ),
                        ),
                        const SizedBox(width: 16),
                        Container(
                          width: 8,
                          height: 8,
                          decoration: const BoxDecoration(
                            color: AppColors.success,
                            shape: BoxShape.circle,
                          ),
                        ),
                        const SizedBox(width: 4),
                        Text(
                          'Бос: ${_taxis.where((t) => t.isAvailable).length}',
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
              const SizedBox(height: 16),
              
              // Map
              Expanded(
                child: Container(
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(16),
                    boxShadow: [
                      BoxShadow(
                        color: Colors.black.withValues(alpha: 0.1),
                        blurRadius: 10,
                        offset: const Offset(0, 4),
                      ),
                    ],
                  ),
                  child: ClipRRect(
                    borderRadius: BorderRadius.circular(16),
                    child: FlutterMap(
                      mapController: _mapController,
                      options: MapOptions(
                        initialCenter: const LatLng(
                          AppConstants.defaultLatitude,
                          AppConstants.defaultLongitude,
                        ),
                        initialZoom: AppConstants.defaultZoom,
                        onTap: (tapPosition, point) {
                          setState(() {
                            if (_startPoint == null) {
                              _startPoint = point;
                            } else if (_endPoint == null) {
                              _endPoint = point;
                            } else {
                              _startPoint = point;
                              _endPoint = null;
                            }
                          });
                        },
                      ),
                      children: [
                        TileLayer(
                          urlTemplate: 'https://tile.openstreetmap.org/{z}/{x}/{y}.png',
                          userAgentPackageName: 'com.example.ozen_taxi',
                        ),
                        // Такси маркерлері
                        MarkerLayer(
                          markers: [
                            // Барлық таксилер
                            ..._taxis.map((taxi) => Marker(
                              point: taxi.position,
                              width: 40,
                              height: 40,
                              child: TaxiMarkerWidget(
                                isAvailable: taxi.isAvailable,
                                onTap: () => _onTaxiTap(taxi),
                              ),
                            )),
                            // Бастапқы нүкте
                            if (_startPoint != null)
                              Marker(
                                point: _startPoint!,
                                width: 40,
                                height: 40,
                                child: const Icon(
                                  Icons.location_on,
                                  color: AppColors.mapStartPoint,
                                  size: 40,
                                ),
                              ),
                            // Соңғы нүкте
                            if (_endPoint != null)
                              Marker(
                                point: _endPoint!,
                                width: 40,
                                height: 40,
                                child: const Icon(
                                  Icons.location_on,
                                  color: AppColors.mapEndPoint,
                                  size: 40,
                                ),
                              ),
                          ],
                        ),
                      ],
                    ),
                  ),
                ),
              ),
              const SizedBox(height: 16),
              
              // Legend
              const MapLegend(),
            ],
          ),
        ),
      ),
    );
  }
}
