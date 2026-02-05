# 🚀 Инструкция по запуску Ozen Taxi

## Быстрый старт

### 1. Установка зависимостей
```bash
cd ozen_taxi
flutter pub get
```

### 2. Запуск приложения

#### На эмуляторе/устройстве
```bash
flutter run
```

#### На конкретной платформе
```bash
flutter run -d chrome          # Web
flutter run -d macos           # macOS
flutter run -d ios             # iOS (требуется Xcode)
flutter run -d android         # Android
```

### 3. Проверка доступных устройств
```bash
flutter devices
```

## 📱 Функции приложения

### ✅ Реализовано
- 🎨 Красивый Splash Screen с анимациями
- 🏠 Главная страница с информацией о сервисе
- 📱 Страница загрузки приложения из App Store
- 🗺️ Интерактивная карта с OpenStreetMap
- 🛣️ Страница построения маршрутов
- 📞 Звонок по номеру телефона
- 🎭 Плавные анимации переходов
- 🎨 Material Design 3
- 🌐 Поддержка казахского языка

### 🎯 Навигация
- **/** - Splash Screen (3 секунды)
- **/home** - Главная страница
- **/download** - Загрузка приложения
- **/map** - Карта с маркерами
- **/route** - Построение маршрута

## 🎨 Дизайн

### Цвета
- **Primary Blue**: `#4A90E2`
- **Secondary Gray**: `#5A6B7C`
- **Background**: `#E8EEF7`
- **Success Green**: `#4CAF50`
- **Error Red**: `#EF5350`

### Шрифты
- **Google Fonts**: Inter

### Анимации
- Splash Screen: Scale + Fade
- Page Transitions: FadeInUp, FadeInDown
- Duration: 300-600ms

## 📦 Структура проекта

```
lib/
├── core/                    # Общие компоненты
│   ├── constants/          # Константы
│   ├── routes/             # Навигация
│   └── theme/              # Темы
├── features/               # Модули по функциям
│   ├── splash/            # Splash Screen
│   ├── home/              # Главная
│   ├── download/          # Загрузка
│   ├── map/               # Карта
│   └── route/             # Маршруты
└── main.dart              # Точка входа
```

## 🔧 Настройка

### Изменить номер телефона
Файл: `lib/core/constants/app_constants.dart`
```dart
static const String phoneNumber = '+7 (700) 099-13-10';
```

### Изменить координаты карты
Файл: `lib/core/constants/app_constants.dart`
```dart
static const double defaultLatitude = 43.3417;
static const double defaultLongitude = 52.8583;
```

### Изменить цвета
Файл: `lib/core/theme/app_colors.dart`

## 🐛 Отладка

### Проверка ошибок
```bash
flutter analyze
```

### Очистка кэша
```bash
flutter clean
flutter pub get
```

### Hot Reload
Во время работы приложения нажмите `r` в терминале

### Hot Restart
Во время работы приложения нажмите `R` в терминале

## 📱 Сборка для production

### Android
```bash
flutter build apk --release
# APK будет в: build/app/outputs/flutter-apk/app-release.apk
```

### iOS
```bash
flutter build ios --release
# Требуется Xcode и Apple Developer Account
```

### Web
```bash
flutter build web --release
# Файлы будут в: build/web/
```

## 📝 Контакты

- **Приложение**: Zhanaozen Taxi
- **Телефон**: +7 (700) 099-13-10
- **Локация**: Жаңаөзен, Маңғыстау облысы
- **Разработчик**: Арман Асқарұлы

## 🎓 Технологии

- Flutter 3.10+
- Dart 3.0+
- GoRouter (навигация)
- Flutter Map (карты)
- Animate Do (анимации)
- Google Fonts (шрифты)
- Material Design 3

## ⚡ Производительность

- Splash Screen: 3 секунды
- Анимации: 300-600ms
- Lazy Loading для страниц
- Оптимизированные изображения
- Минимальный размер APK

Приятной разработки! 🚀
