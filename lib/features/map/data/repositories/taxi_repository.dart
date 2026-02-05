import 'dart:async';
import 'dart:math';
import 'package:latlong2/latlong.dart';
import '../models/taxi_model.dart';

class TaxiRepository {
  // Симуляция live такси данных
  // В реальном приложении это будет API запрос
  
  final Random _random = Random();
  Timer? _timer;
  final StreamController<List<TaxiModel>> _taxiController = 
      StreamController<List<TaxiModel>>.broadcast();

  Stream<List<TaxiModel>> get taxiStream => _taxiController.stream;

  // Жаңаөзен координаттары
  final double centerLat = 43.3417;
  final double centerLng = 52.8583;
  final double radius = 0.02; // ~2км радиус

  List<TaxiModel> _taxis = [];

  TaxiRepository() {
    _initializeTaxis();
    _startSimulation();
  }

  void _initializeTaxis() {
    // Бастапқы 10 такси жасау
    _taxis = List.generate(10, (index) {
      return TaxiModel(
        id: 'taxi_$index',
        driverName: _getRandomDriverName(),
        position: _getRandomPosition(),
        isAvailable: _random.nextBool(),
        carModel: _getRandomCarModel(),
        carNumber: _getRandomCarNumber(),
        rating: 4.0 + _random.nextDouble(),
      );
    });
    _taxiController.add(_taxis);
  }

  void _startSimulation() {
    // Әр 3 секундта такси позицияларын жаңарту
    _timer = Timer.periodic(const Duration(seconds: 3), (timer) {
      _updateTaxiPositions();
    });
  }

  void _updateTaxiPositions() {
    _taxis = _taxis.map((taxi) {
      // Кішкене қозғалыс (0.0005 градус ~50м)
      final newLat = taxi.position.latitude + (_random.nextDouble() - 0.5) * 0.0005;
      final newLng = taxi.position.longitude + (_random.nextDouble() - 0.5) * 0.0005;
      
      return TaxiModel(
        id: taxi.id,
        driverName: taxi.driverName,
        position: LatLng(newLat, newLng),
        isAvailable: _random.nextInt(10) > 2 ? taxi.isAvailable : !taxi.isAvailable,
        carModel: taxi.carModel,
        carNumber: taxi.carNumber,
        rating: taxi.rating,
      );
    }).toList();
    
    _taxiController.add(_taxis);
  }

  LatLng _getRandomPosition() {
    final lat = centerLat + (_random.nextDouble() - 0.5) * radius;
    final lng = centerLng + (_random.nextDouble() - 0.5) * radius;
    return LatLng(lat, lng);
  }

  String _getRandomDriverName() {
    final names = [
      'Ержан',
      'Нұрлан',
      'Бауыржан',
      'Серік',
      'Асхат',
      'Дәулет',
      'Мұрат',
      'Қайрат',
      'Болат',
      'Ерлан',
    ];
    return names[_random.nextInt(names.length)];
  }

  String _getRandomCarModel() {
    final models = [
      'Toyota Camry',
      'Hyundai Accent',
      'Chevrolet Lacetti',
      'Daewoo Nexia',
      'Toyota Corolla',
      'Hyundai Elantra',
      'Kia Rio',
      'Volkswagen Polo',
    ];
    return models[_random.nextInt(models.length)];
  }

  String _getRandomCarNumber() {
    final letters = ['A', 'B', 'C', 'D', 'E', 'K', 'M', 'N', 'O', 'P'];
    final letter1 = letters[_random.nextInt(letters.length)];
    final letter2 = letters[_random.nextInt(letters.length)];
    final letter3 = letters[_random.nextInt(letters.length)];
    final numbers = _random.nextInt(900) + 100;
    final region = '17'; // Маңғыстау облысы
    
    return '$numbers$letter1$letter2$letter3$region';
  }

  void dispose() {
    _timer?.cancel();
    _taxiController.close();
  }
}
