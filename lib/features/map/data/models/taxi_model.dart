import 'package:latlong2/latlong.dart';

class TaxiModel {
  final String id;
  final String driverName;
  final LatLng position;
  final bool isAvailable;
  final String carModel;
  final String carNumber;
  final double rating;

  TaxiModel({
    required this.id,
    required this.driverName,
    required this.position,
    required this.isAvailable,
    required this.carModel,
    required this.carNumber,
    required this.rating,
  });

  factory TaxiModel.fromJson(Map<String, dynamic> json) {
    return TaxiModel(
      id: json['id'],
      driverName: json['driverName'],
      position: LatLng(json['latitude'], json['longitude']),
      isAvailable: json['isAvailable'],
      carModel: json['carModel'],
      carNumber: json['carNumber'],
      rating: json['rating'].toDouble(),
    );
  }
}
