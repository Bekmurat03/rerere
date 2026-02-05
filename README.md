# Ozen Taxi 🚕

Современное мобильное приложение для заказа такси в городе Жаңаөзен, Казахстан.

![Flutter](https://img.shields.io/badge/Flutter-3.10+-02569B?logo=flutter)
![Dart](https://img.shields.io/badge/Dart-3.0+-0175C2?logo=dart)
![License](https://img.shields.io/badge/License-MIT-green)

## 📱 Скриншоты

Приложение включает:
- 🎨 Красивый Splash Screen с анимациями
- 🏠 Главная страница с информацией о сервисе
- 📱 Страница загрузки из App Store
- 🗺️ Интерактивная карта с OpenStreetMap
- 🛣️ Построение маршрутов

## ✨ Особенности

- **Современный дизайн** - Material Design 3 с плавными анимациями
- **Интерактивная карта** - OpenStreetMap для построения маршрутов
- **Мультиязычность** - Поддержка казахского языка
- **Адаптивность** - Работает на iOS, Android, Web
- **Чистая архитектура** - Feature-First подход
- **Производительность** - Оптимизированные анимации и переходы

## 🚀 Быстрый старт

```bash
# Клонировать репозиторий
cd ozen_taxi

# Установить зависимости
flutter pub get

# Запустить приложение
flutter run
```

Подробная инструкция в [SETUP.md](SETUP.md)

## 📁 Структура проекта

```
lib/
├── core/                          # Общие компоненты
│   ├── constants/                 # Константы приложения
│   ├── routes/                    # Навигация (GoRouter)
│   └── theme/                     # Темы и цвета
│
├── features/                      # Функциональные модули
│   ├── splash/                    # Splash Screen
│   ├── home/                      # Главная страница
│   ├── download/                  # Загрузка приложения
│   ├── map/                       # Карта
│   └── route/                     # Маршруты
│
└── main.dart                      # Точка входа
```

Подробное описание в [PROJECT_STRUCTURE.md](PROJECT_STRUCTURE.md)

## 🛠️ Технологии

- **Flutter** - UI фреймворк
- **GoRouter** - Навигация
- **Flutter Map** - Интерактивные карты
- **Animate Do** - Анимации
- **Google Fonts** - Типографика
- **Material Design 3** - Дизайн система

## 🎨 Дизайн

### Цветовая схема
- Primary: `#4A90E2` (Синий)
- Secondary: `#5A6B7C` (Серый)
- Background: `#E8EEF7` (Светло-голубой)

### Анимации
- Splash Screen: Scale + Fade (2000ms)
- Page Transitions: FadeInUp, FadeInDown (300-600ms)
- Smooth Navigation с GoRouter

## 📦 Зависимости

```yaml
dependencies:
  flutter_bloc: ^8.1.3          # State Management
  go_router: ^14.0.0            # Navigation
  animate_do: ^3.3.4            # Animations
  flutter_map: ^7.0.2           # Maps
  google_fonts: ^6.2.1          # Fonts
  url_launcher: ^6.3.1          # External Links
```

## 🎯 Функциональность

- ✅ Splash Screen с анимацией
- ✅ Главная страница
- ✅ Информация о сервисе
- ✅ Загрузка приложения
- ✅ Интерактивная карта
- ✅ Построение маршрутов
- ✅ Звонок по телефону
- ✅ Плавные переходы

## 📱 Поддерживаемые платформы

- ✅ iOS
- ✅ Android
- ✅ Web
- ✅ macOS
- ✅ Linux
- ✅ Windows

## 🔧 Настройка

### Изменить контакты
Файл: `lib/core/constants/app_constants.dart`

### Изменить цвета
Файл: `lib/core/theme/app_colors.dart`

### Добавить новую страницу
1. Создать папку в `lib/features/`
2. Добавить роут в `lib/core/routes/app_router.dart`

## 📝 Контакты

- **Телефон**: +7 (700) 099-13-10
- **Локация**: Жаңаөзен, Маңғыстау облысы
- **Разработчик**: Арман Асқарұлы

## 📄 Лицензия

MIT License - свободное использование

## 🤝 Вклад

Приветствуются Pull Requests и Issues!

---

Сделано с ❤️ для Жаңаөзен
