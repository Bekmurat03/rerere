import 'dart:convert';
import 'package:http/http.dart' as http;
import 'package:latlong2/latlong.dart';

class RoutingService {
  // OpenStreetMap маршрут API
  static const String _baseUrl = 'https://router.project-osrm.org/route/v1/driving';

  Future<List<LatLng>> getRoute(LatLng start, LatLng end) async {
    try {
      final url = '$_baseUrl/${start.longitude},${start.latitude};${end.longitude},${end.latitude}?overview=full&geometries=geojson';
      
      final response = await http.get(Uri.parse(url));
      
      if (response.statusCode == 200) {
        final data = json.decode(response.body);
        
        if (data['routes'] != null && data['routes'].isNotEmpty) {
          final coordinates = data['routes'][0]['geometry']['coordinates'] as List;
          
          return coordinates.map((coord) {
            return LatLng(coord[1].toDouble(), coord[0].toDouble());
          }).toList();
        }
      }
      
      // Егер API жұмыс істемесе, тура сызық қайтарамыз
      return [start, end];
    } catch (e) {
      print('Маршрут қатесі: $e');
      return [start, end];
    }
  }

  Future<Map<String, dynamic>> getRouteInfo(LatLng start, LatLng end) async {
    try {
      final url = '$_baseUrl/${start.longitude},${start.latitude};${end.longitude},${end.latitude}?overview=false';
      
      final response = await http.get(Uri.parse(url));
      
      if (response.statusCode == 200) {
        final data = json.decode(response.body);
        
        if (data['routes'] != null && data['routes'].isNotEmpty) {
          final route = data['routes'][0];
          final distance = route['distance'] / 1000; // км
          final duration = route['duration'] / 60; // минут
          
          // Бағаны есептеу (базалық 500₸ + 100₸/км)
          final price = 500 + (distance * 100);
          
          return {
            'distance': distance,
            'duration': duration,
            'price': price,
          };
        }
      }
      
      return {
        'distance': 0.0,
        'duration': 0.0,
        'price': 500.0,
      };
    } catch (e) {
      print('Маршрут ақпараты қатесі: $e');
      return {
        'distance': 0.0,
        'duration': 0.0,
        'price': 500.0,
      };
    }
  }
}
