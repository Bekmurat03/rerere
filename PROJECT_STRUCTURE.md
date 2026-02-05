# Ozen Taxi - Структура проекта

## 📁 Архитектура проекта

Проект использует **Feature-First Architecture** с чистой архитектурой (Clean Architecture).

```
lib/
├── core/                          # Общие компоненты
│   ├── constants/                 # Константы приложения
│   │   └── app_constants.dart
│   ├── routes/                    # Навигация (GoRouter)
│   │   └── app_router.dart
│   └── theme/                     # Темы и цвета
│       ├── app_theme.dart
│       └── app_colors.dart
│
├── features/                      # Функциональные модули
│   ├── splash/                    # Splash Screen
│   │   └── presentation/
│   │       ├── pages/
│   │       │   └── splash_page.dart
│   │       └── widgets/
│   │           └── animated_logo.dart
│   │
│   ├── home/                      # Главная страница
│   │   └── presentation/
│   │       ├── pages/
│   │       │   └── home_page.dart
│   │       └── widgets/
│   │           ├── logo_header.dart
│   │           ├── main_card.dart
│   │           └── info_section.dart
│   │
│   ├── download/                  # Страница загрузки приложения
│   │   └── presentation/
│   │       ├── pages/
│   │       │   └── download_page.dart
│   │       └── widgets/
│   │           ├── app_store_button.dart
│   │           └── feature_item.dart
│   │
│   ├── map/                       # Карта
│   │   └── presentation/
│   │       ├── pages/
│   │       │   └── map_page.dart
│   │       └── widgets/
│   │           └── map_legend.dart
│   │
│   └── route/                     # Маршруты
│       └── presentation/
│           ├── pages/
│           │   └── route_page.dart
│           └── widgets/
│               ├── route_info_card.dart
│               └── route_step_button.dart
│
└── main.dart                      # Точка входа

assets/
├── images/                        # Изображения
├── animations/                    # Lottie анимации
└── icons/                         # Иконки
```

## 🎨 Особенности

### Анимации
- **Splash Screen** с красивыми анимациями (scale, fade)
- **Page Transitions** с animate_do (FadeInUp, FadeInDown)
- **Smooth Navigation** с GoRouter

### UI/UX
- Material Design 3
- Google Fonts (Inter)
- Адаптивный дизайн
- Красивые тени и градиенты
- Плавные переходы

### Функциональность
- 🚀 Splash Screen с анимацией
- 🏠 Главная страница с информацией
- 📱 Страница загрузки приложения
- 🗺️ Интерактивная карта (OpenStreetMap)
- 🛣️ Построение маршрутов
- 📞 Звонок по номеру телефона

## 📦 Зависимости

```yaml
dependencies:
  flutter_bloc: ^8.1.3          # State Management
  go_router: ^14.0.0            # Navigation
  animate_do: ^3.3.4            # Animations
  lottie: ^3.1.0                # Lottie Animations
  flutter_svg: ^2.0.10          # SVG Support
  google_fonts: ^6.2.1          # Fonts
  flutter_map: ^7.0.2           # Maps
  latlong2: ^0.9.1              # Coordinates
  url_launcher: ^6.3.1          # External Links
```

## 🚀 Запуск проекта

```bash
# Установка зависимостей
flutter pub get

# Запуск на эмуляторе/устройстве
flutter run

# Сборка для production
flutter build apk --release      # Android
flutter build ios --release      # iOS
```

## 🎯 Навигация

- `/` - Splash Screen
- `/home` - Главная страница
- `/download` - Загрузка приложения
- `/map` - Карта
- `/route` - Построение маршрута

## 🎨 Цветовая схема

- **Primary**: #4A90E2 (Синий)
- **Secondary**: #5A6B7C (Серый)
- **Background**: #E8EEF7 (Светло-голубой)
- **Success**: #4CAF50 (Зеленый)
- **Error**: #EF5350 (Красный)

## 📝 Контакты

- **Телефон**: +7 (700) 099-13-10
- **Локация**: Жаңаөзен, Маңғыстау облысы
- **Разработчик**: Арман Асқарұлы
