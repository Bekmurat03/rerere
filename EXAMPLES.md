# 📚 Примеры использования

## 🎨 Как добавить новую страницу

### 1. Создать структуру папок
```bash
mkdir -p lib/features/my_feature/presentation/pages
mkdir -p lib/features/my_feature/presentation/widgets
```

### 2. Создать страницу
```dart
// lib/features/my_feature/presentation/pages/my_page.dart
import 'package:flutter/material.dart';
import 'package:animate_do/animate_do.dart';
import '../../../../core/theme/app_colors.dart';

class MyPage extends StatelessWidget {
  const MyPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        title: const Text('My Page'),
      ),
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(20.0),
          child: FadeInUp(
            child: Container(
              padding: const EdgeInsets.all(24),
              decoration: BoxDecoration(
                color: AppColors.cardBackground,
                borderRadius: BorderRadius.circular(20),
              ),
              child: const Text('Hello World!'),
            ),
          ),
        ),
      ),
    );
  }
}
```

### 3. Добавить роут
```dart
// lib/core/routes/app_router.dart
GoRoute(
  path: '/my-page',
  builder: (context, state) => const MyPage(),
),
```

### 4. Использовать навигацию
```dart
// Из любого места
context.push('/my-page');

// Или с заменой
context.go('/my-page');

// Назад
context.pop();
```

---

## 🎭 Примеры анимаций

### FadeInUp
```dart
FadeInUp(
  duration: const Duration(milliseconds: 600),
  delay: const Duration(milliseconds: 200),
  child: YourWidget(),
)
```

### FadeInDown
```dart
FadeInDown(
  duration: const Duration(milliseconds: 600),
  child: YourWidget(),
)
```

### FadeInLeft
```dart
FadeInLeft(
  duration: const Duration(milliseconds: 400),
  child: YourWidget(),
)
```

### Bounce
```dart
BounceInDown(
  duration: const Duration(milliseconds: 800),
  child: YourWidget(),
)
```

### Комбинация анимаций
```dart
FadeInUp(
  duration: const Duration(milliseconds: 600),
  child: SlideInUp(
    duration: const Duration(milliseconds: 600),
    child: YourWidget(),
  ),
)
```

---

## 🎨 Примеры UI компонентов

### Карточка с тенью
```dart
Container(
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
  child: YourContent(),
)
```

### Кнопка с иконкой
```dart
ElevatedButton.icon(
  onPressed: () {},
  icon: const Icon(Icons.map),
  label: const Text('Открыть карту'),
  style: ElevatedButton.styleFrom(
    padding: const EdgeInsets.symmetric(vertical: 16),
  ),
)
```

### Градиентный фон
```dart
Container(
  decoration: BoxDecoration(
    gradient: LinearGradient(
      begin: Alignment.topLeft,
      end: Alignment.bottomRight,
      colors: [
        AppColors.primary,
        AppColors.primary.withOpacity(0.8),
        AppColors.secondary,
      ],
    ),
  ),
  child: YourContent(),
)
```

### Кликабельная карточка
```dart
Material(
  color: Colors.transparent,
  child: InkWell(
    onTap: () {},
    borderRadius: BorderRadius.circular(12),
    child: Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: AppColors.cardBackground,
        borderRadius: BorderRadius.circular(12),
      ),
      child: YourContent(),
    ),
  ),
)
```

---

## 🗺️ Работа с картой

### Базовая карта
```dart
FlutterMap(
  options: MapOptions(
    initialCenter: const LatLng(43.3417, 52.8583),
    initialZoom: 13.0,
  ),
  children: [
    TileLayer(
      urlTemplate: 'https://tile.openstreetmap.org/{z}/{x}/{y}.png',
      userAgentPackageName: 'com.example.ozen_taxi',
    ),
  ],
)
```

### Добавить маркер
```dart
MarkerLayer(
  markers: [
    Marker(
      point: LatLng(43.3417, 52.8583),
      width: 40,
      height: 40,
      child: const Icon(
        Icons.location_on,
        color: Colors.red,
        size: 40,
      ),
    ),
  ],
)
```

### Обработка тапов
```dart
MapOptions(
  onTap: (tapPosition, point) {
    print('Tapped at: ${point.latitude}, ${point.longitude}');
  },
)
```

### Контроллер карты
```dart
final MapController _mapController = MapController();

// Переместить камеру
_mapController.move(LatLng(43.3417, 52.8583), 15.0);

// Анимированное перемещение
_mapController.moveAndRotate(
  LatLng(43.3417, 52.8583),
  15.0,
  0.0,
);
```

---

## 📞 Интеграции

### Звонок по телефону
```dart
import 'package:url_launcher/url_launcher.dart';

Future<void> makePhoneCall(String phoneNumber) async {
  final Uri phoneUri = Uri(scheme: 'tel', path: phoneNumber);
  if (await canLaunchUrl(phoneUri)) {
    await launchUrl(phoneUri);
  }
}

// Использование
makePhoneCall('+77000991310');
```

### Открыть URL
```dart
Future<void> openUrl(String url) async {
  final Uri uri = Uri.parse(url);
  if (await canLaunchUrl(uri)) {
    await launchUrl(uri, mode: LaunchMode.externalApplication);
  }
}

// Использование
openUrl('https://example.com');
```

### Отправить SMS
```dart
Future<void> sendSms(String phoneNumber, String message) async {
  final Uri smsUri = Uri(
    scheme: 'sms',
    path: phoneNumber,
    queryParameters: {'body': message},
  );
  if (await canLaunchUrl(smsUri)) {
    await launchUrl(smsUri);
  }
}
```

### Открыть email
```dart
Future<void> sendEmail(String email) async {
  final Uri emailUri = Uri(
    scheme: 'mailto',
    path: email,
    queryParameters: {
      'subject': 'Hello',
      'body': 'Message body',
    },
  );
  if (await canLaunchUrl(emailUri)) {
    await launchUrl(emailUri);
  }
}
```

---

## 🎨 Кастомные виджеты

### Создать переиспользуемый виджет
```dart
// lib/core/widgets/custom_button.dart
import 'package:flutter/material.dart';
import '../theme/app_colors.dart';

class CustomButton extends StatelessWidget {
  final String text;
  final VoidCallback onPressed;
  final IconData? icon;

  const CustomButton({
    super.key,
    required this.text,
    required this.onPressed,
    this.icon,
  });

  @override
  Widget build(BuildContext context) {
    return ElevatedButton(
      onPressed: onPressed,
      style: ElevatedButton.styleFrom(
        backgroundColor: AppColors.primary,
        padding: const EdgeInsets.symmetric(
          horizontal: 24,
          vertical: 16,
        ),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          if (icon != null) ...[
            Icon(icon),
            const SizedBox(width: 8),
          ],
          Text(text),
        ],
      ),
    );
  }
}

// Использование
CustomButton(
  text: 'Нажми меня',
  icon: Icons.touch_app,
  onPressed: () {},
)
```

---

## 🔧 Утилиты

### Форматирование телефона
```dart
String formatPhoneNumber(String phone) {
  // +77000991310 -> +7 (700) 099-13-10
  if (phone.length == 12 && phone.startsWith('+7')) {
    return '+7 (${phone.substring(2, 5)}) ${phone.substring(5, 8)}-${phone.substring(8, 10)}-${phone.substring(10)}';
  }
  return phone;
}
```

### Расчет расстояния между точками
```dart
import 'package:latlong2/latlong.dart';

double calculateDistance(LatLng point1, LatLng point2) {
  const Distance distance = Distance();
  return distance.as(LengthUnit.Kilometer, point1, point2);
}

// Использование
final distance = calculateDistance(
  LatLng(43.3417, 52.8583),
  LatLng(43.3500, 52.8600),
);
print('Distance: ${distance.toStringAsFixed(2)} km');
```

### Форматирование времени
```dart
String formatDuration(Duration duration) {
  final hours = duration.inHours;
  final minutes = duration.inMinutes.remainder(60);
  
  if (hours > 0) {
    return '$hours сағ $minutes мин';
  }
  return '$minutes мин';
}
```

---

## 🧪 Тестирование

### Widget Test
```dart
// test/widget_test.dart
import 'package:flutter_test/flutter_test.dart';
import 'package:ozen_taxi/features/home/presentation/widgets/logo_header.dart';

void main() {
  testWidgets('LogoHeader displays correctly', (WidgetTester tester) async {
    await tester.pumpWidget(
      const MaterialApp(
        home: Scaffold(
          body: LogoHeader(),
        ),
      ),
    );

    expect(find.text('Zhanaozen'), findsOneWidget);
    expect(find.text('Taxi'), findsOneWidget);
  });
}
```

### Unit Test
```dart
// test/utils_test.dart
import 'package:flutter_test/flutter_test.dart';

void main() {
  test('formatPhoneNumber formats correctly', () {
    final result = formatPhoneNumber('+77000991310');
    expect(result, '+7 (700) 099-13-10');
  });
}
```

---

## 🎯 Best Practices

### 1. Используйте const где возможно
```dart
// ✅ Хорошо
const Text('Hello');
const SizedBox(height: 20);

// ❌ Плохо
Text('Hello');
SizedBox(height: 20);
```

### 2. Извлекайте виджеты
```dart
// ✅ Хорошо
class MyWidget extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        _buildHeader(),
        _buildContent(),
      ],
    );
  }
  
  Widget _buildHeader() => const Text('Header');
  Widget _buildContent() => const Text('Content');
}
```

### 3. Используйте named parameters
```dart
// ✅ Хорошо
CustomButton(
  text: 'Click me',
  onPressed: () {},
  icon: Icons.touch_app,
)

// ❌ Плохо
CustomButton('Click me', () {}, Icons.touch_app)
```

### 4. Обрабатывайте ошибки
```dart
try {
  await makePhoneCall(phoneNumber);
} catch (e) {
  ScaffoldMessenger.of(context).showSnackBar(
    SnackBar(content: Text('Ошибка: $e')),
  );
}
```

---

Удачи в разработке! 🚀
