import 'package:flutter/material.dart';
import 'package:animate_do/animate_do.dart';
import 'package:go_router/go_router.dart';
import 'package:flutter_map/flutter_map.dart';
import 'package:latlong2/latlong.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/constants/app_constants.dart';
import '../../../map/data/services/routing_service.dart';

class RoutePage extends StatefulWidget {
  const RoutePage({super.key});

  @override
  State<RoutePage> createState() => _RoutePageState();
}

class _RoutePageState extends State<RoutePage> {
  final MapController _mapController = MapController();
  final RoutingService _routingService = RoutingService();
  
  LatLng? _startPoint;
  LatLng? _endPoint;
  List<LatLng> _routePoints = [];
  
  double _distance = 0.0;
  double _duration = 0.0;
  double _price = 0.0;
  
  String _selectedCarType = 'Жайлы';
  bool _isSelectingStart = true;

  @override
  void initState() {
    super.initState();
    // Бастапқы орын (Жаңаөзен орталығы)
    _startPoint = const LatLng(AppConstants.defaultLatitude, AppConstants.defaultLongitude);
  }

  Future<void> _calculateRoute() async {
    if (_startPoint != null && _endPoint != null) {
      // Маршрут алу
      final route = await _routingService.getRoute(_startPoint!, _endPoint!);
      final info = await _routingService.getRouteInfo(_startPoint!, _endPoint!);
      
      setState(() {
        _routePoints = route;
        _distance = info['distance'];
        _duration = info['duration'];
        _price = _getCarTypePrice(info['price']);
      });
      
      // Картаны маршрутқа бағыттау
      if (_routePoints.isNotEmpty) {
        _mapController.fitCamera(
          CameraFit.bounds(
            bounds: LatLngBounds.fromPoints(_routePoints),
            padding: const EdgeInsets.all(50),
          ),
        );
      }
    }
  }

  double _getCarTypePrice(double basePrice) {
    switch (_selectedCarType) {
      case 'Эконом':
        return basePrice * 0.8;
      case 'Жайлы':
        return basePrice;
      case 'Жеткізу':
        return basePrice * 1.2;
      default:
        return basePrice;
    }
  }

  void _onMapTap(TapPosition tapPosition, LatLng point) {
    setState(() {
      if (_isSelectingStart) {
        _startPoint = point;
        _isSelectingStart = false;
      } else {
        _endPoint = point;
        _calculateRoute();
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Stack(
        children: [
          // Қозғалатын карта
          FlutterMap(
            mapController: _mapController,
            options: MapOptions(
              initialCenter: _startPoint ?? const LatLng(
                AppConstants.defaultLatitude,
                AppConstants.defaultLongitude,
              ),
              initialZoom: 13.0,
              onTap: _onMapTap,
            ),
            children: [
              // Топографиялық карта
              TileLayer(
                urlTemplate: 'https://{s}.tile.opentopomap.org/{z}/{x}/{y}.png',
                subdomains: const ['a', 'b', 'c'],
                userAgentPackageName: 'com.example.ozen_taxi',
              ),
              
              // Маршрут сызығы
              if (_routePoints.isNotEmpty)
                PolylineLayer(
                  polylines: [
                    Polyline(
                      points: _routePoints,
                      color: AppColors.warning,
                      strokeWidth: 6.0,
                    ),
                  ],
                ),
              
              // Маркерлер
              MarkerLayer(
                markers: [
                  if (_startPoint != null)
                    Marker(
                      point: _startPoint!,
                      width: 50,
                      height: 50,
                      child: Container(
                        decoration: BoxDecoration(
                          color: Colors.grey[400],
                          shape: BoxShape.circle,
                        ),
                        child: Container(
                          margin: const EdgeInsets.all(3),
                          decoration: const BoxDecoration(
                            color: Colors.white,
                            shape: BoxShape.circle,
                          ),
                          child: const Icon(
                            Icons.person_pin_circle,
                            color: Colors.grey,
                            size: 30,
                          ),
                        ),
                      ),
                    ),
                  if (_endPoint != null)
                    Marker(
                      point: _endPoint!,
                      width: 50,
                      height: 50,
                      child: Container(
                        decoration: const BoxDecoration(
                          color: AppColors.darkBackground,
                          shape: BoxShape.circle,
                        ),
                        child: Container(
                          margin: const EdgeInsets.all(3),
                          decoration: const BoxDecoration(
                            color: Colors.white,
                            shape: BoxShape.circle,
                          ),
                          child: const Icon(
                            Icons.location_on,
                            color: AppColors.darkBackground,
                            size: 30,
                          ),
                        ),
                      ),
                    ),
                ],
              ),
            ],
          ),
          
          // Артқа батырмасы
          Positioned(
            top: 50,
            left: 20,
            child: FadeInLeft(
              child: Container(
                width: 50,
                height: 50,
                decoration: BoxDecoration(
                  color: AppColors.darkBackground,
                  borderRadius: BorderRadius.circular(15),
                  boxShadow: [
                    BoxShadow(
                      color: Colors.black.withValues(alpha: 0.2),
                      blurRadius: 10,
                    ),
                  ],
                ),
                child: IconButton(
                  icon: const Icon(Icons.arrow_back, color: Colors.white),
                  onPressed: () => context.pop(),
                ),
              ),
            ),
          ),
          
          // Уақыт бейджі
          if (_duration > 0)
            Positioned(
              top: 120,
              left: MediaQuery.of(context).size.width / 2 - 40,
              child: FadeIn(
                child: Container(
                  padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 12),
                  decoration: BoxDecoration(
                    color: AppColors.darkBackground,
                    borderRadius: BorderRadius.circular(25),
                    boxShadow: [
                      BoxShadow(
                        color: Colors.black.withValues(alpha: 0.2),
                        blurRadius: 10,
                      ),
                    ],
                  ),
                  child: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      const Icon(Icons.access_time, color: Colors.white, size: 16),
                      const SizedBox(width: 8),
                      Text(
                        '${_duration.toInt()}\nмин',
                        textAlign: TextAlign.center,
                        style: const TextStyle(
                          color: Colors.white,
                          fontSize: 12,
                          fontWeight: FontWeight.bold,
                          height: 1.2,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),
          
          // Төменгі панель
          Positioned(
            bottom: 0,
            left: 0,
            right: 0,
            child: FadeInUp(
              duration: const Duration(milliseconds: 600),
              child: Container(
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: const BorderRadius.only(
                    topLeft: Radius.circular(30),
                    topRight: Radius.circular(30),
                  ),
                  boxShadow: [
                    BoxShadow(
                      color: Colors.black.withValues(alpha: 0.1),
                      blurRadius: 20,
                      offset: const Offset(0, -5),
                    ),
                  ],
                ),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    const SizedBox(height: 20),
                    // Handle
                    Container(
                      width: 40,
                      height: 4,
                      decoration: BoxDecoration(
                        color: Colors.grey[300],
                        borderRadius: BorderRadius.circular(2),
                      ),
                    ),
                    const SizedBox(height: 24),
                    
                    // Ақпарат (егер маршрут бар болса)
                    if (_distance > 0)
                      Padding(
                        padding: const EdgeInsets.symmetric(horizontal: 20),
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.spaceAround,
                          children: [
                            _buildInfoItem('Қашықтық', '${_distance.toStringAsFixed(1)} км'),
                            Container(width: 1, height: 40, color: Colors.grey[300]),
                            _buildInfoItem('Бағасы', '${_price.toInt()}₸'),
                            Container(width: 1, height: 40, color: Colors.grey[300]),
                            _buildInfoItem('Келу', '${_duration.toInt()} мин'),
                          ],
                        ),
                      ),
                    
                    if (_distance > 0) const SizedBox(height: 24),
                    
                    // Машина түрлері
                    SizedBox(
                      height: 140,
                      child: ListView(
                        scrollDirection: Axis.horizontal,
                        padding: const EdgeInsets.symmetric(horizontal: 20),
                        children: [
                          _buildCarTypeCard('Эконом', '${(_price * 0.8).toInt()}₸', '5 мин', '4'),
                          const SizedBox(width: 16),
                          _buildCarTypeCard('Жайлы', '${_price.toInt()}₸', '3 мин', '4'),
                          const SizedBox(width: 16),
                          _buildCarTypeCard('Жеткізу', '${(_price * 1.2).toInt()}₸', '4 мин', '2'),
                        ],
                      ),
                    ),
                    const SizedBox(height: 20),
                    
                    // Төлем картасы
                    Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 20),
                      child: Container(
                        padding: const EdgeInsets.all(16),
                        decoration: BoxDecoration(
                          color: Colors.white,
                          borderRadius: BorderRadius.circular(16),
                          border: Border.all(color: Colors.grey[300]!),
                        ),
                        child: Row(
                          children: [
                            Container(
                              width: 40,
                              height: 25,
                              decoration: BoxDecoration(
                                gradient: const LinearGradient(
                                  colors: [Colors.red, Colors.orange],
                                ),
                                borderRadius: BorderRadius.circular(4),
                              ),
                            ),
                            const SizedBox(width: 12),
                            const Text(
                              '**** 0872',
                              style: TextStyle(
                                fontSize: 14,
                                color: AppColors.textSecondary,
                              ),
                            ),
                            const Spacer(),
                            Text(
                              'Өзгерту',
                              style: TextStyle(
                                fontSize: 14,
                                color: Colors.grey[400],
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                    const SizedBox(height: 20),
                    
                    // Тапсырыс беру батырмасы
                    Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 20),
                      child: SizedBox(
                        width: double.infinity,
                        child: ElevatedButton(
                          onPressed: _endPoint != null ? () {
                            // Тапсырыс беру
                            ScaffoldMessenger.of(context).showSnackBar(
                              const SnackBar(
                                content: Text('Такси іздеу...'),
                                backgroundColor: AppColors.success,
                              ),
                            );
                          } : null,
                          style: ElevatedButton.styleFrom(
                            backgroundColor: AppColors.darkBackground,
                            foregroundColor: Colors.white,
                            padding: const EdgeInsets.symmetric(vertical: 18),
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(16),
                            ),
                            elevation: 0,
                            disabledBackgroundColor: Colors.grey[300],
                          ),
                          child: Text(
                            _endPoint == null ? 'Картадан нүкте таңдаңыз' : 'Такси шақыру',
                            style: const TextStyle(
                              fontSize: 16,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ),
                      ),
                    ),
                    const SizedBox(height: 30),
                  ],
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildInfoItem(String label, String value) {
    return Column(
      children: [
        Text(
          label,
          style: TextStyle(
            fontSize: 12,
            color: Colors.grey[600],
          ),
        ),
        const SizedBox(height: 4),
        Text(
          value,
          style: const TextStyle(
            fontSize: 16,
            fontWeight: FontWeight.bold,
            color: AppColors.textPrimary,
          ),
        ),
      ],
    );
  }

  Widget _buildCarTypeCard(String name, String price, String time, String seats) {
    final isSelected = _selectedCarType == name;
    final bgColor = isSelected ? AppColors.warning : Colors.grey[200]!;
    
    return GestureDetector(
      onTap: () {
        setState(() {
          _selectedCarType = name;
          if (_distance > 0) {
            _price = _getCarTypePrice(_price);
          }
        });
      },
      child: Container(
        width: 160,
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          color: bgColor,
          borderRadius: BorderRadius.circular(20),
          border: isSelected
              ? Border.all(color: AppColors.darkBackground, width: 2)
              : null,
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              name,
              style: TextStyle(
                fontSize: 16,
                fontWeight: FontWeight.bold,
                color: isSelected ? AppColors.darkBackground : AppColors.textPrimary,
              ),
            ),
            const SizedBox(height: 4),
            Row(
              children: [
                Text(
                  time,
                  style: TextStyle(
                    fontSize: 12,
                    color: isSelected ? AppColors.darkBackground : AppColors.textSecondary,
                  ),
                ),
                const SizedBox(width: 8),
                Icon(
                  Icons.person,
                  size: 12,
                  color: isSelected ? AppColors.darkBackground : AppColors.textSecondary,
                ),
                const SizedBox(width: 2),
                Text(
                  seats,
                  style: TextStyle(
                    fontSize: 12,
                    color: isSelected ? AppColors.darkBackground : AppColors.textSecondary,
                  ),
                ),
              ],
            ),
            const Spacer(),
            Text(
              price,
              style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.bold,
                color: isSelected ? AppColors.darkBackground : AppColors.textPrimary,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
