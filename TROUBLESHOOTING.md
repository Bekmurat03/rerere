# 🔧 Решение проблем

## ❌ Ошибка: CocoaPods not installed

### Проблема
```
Warning: CocoaPods not installed. Skipping pod install.
Error launching application on iPhone 16e.
```

### Решение

#### Вариант 1: Установка через Homebrew (Рекомендуется)
```bash
# Проверить наличие Homebrew
which brew

# Установить CocoaPods
brew install cocoapods

# Проверить установку
pod --version
```

#### Вариант 2: Установка через gem
```bash
# Установить CocoaPods
sudo gem install cocoapods

# Настроить CocoaPods
pod setup
```

### После установки
```bash
# Перейти в папку iOS
cd ozen_taxi/ios

# Установить зависимости
pod install

# Вернуться назад
cd ..

# Запустить приложение
flutter run
```

---

## 📱 Запуск на разных платформах

### iOS Simulator
```bash
# Показать доступные устройства
flutter devices

# Запустить на iOS симуляторе
flutter run -d "DEVICE_ID"

# Или просто
flutter run
```

### Chrome (Web)
```bash
# Добавить поддержку Web (если нужно)
flutter create .

# Запустить в Chrome
flutter run -d chrome
```

### macOS Desktop
```bash
# Добавить поддержку macOS
flutter create --platforms=macos .

# Запустить на macOS
flutter run -d macos
```

### Android
```bash
# Запустить Android эмулятор
flutter emulators --launch <emulator_id>

# Запустить приложение
flutter run -d android
```

---

## 🐛 Другие частые проблемы

### Проблема: Xcode build failed

**Решение**:
```bash
# Очистить кэш
flutter clean

# Удалить Pods
cd ios
rm -rf Pods Podfile.lock
pod install
cd ..

# Запустить снова
flutter run
```

### Проблема: Dependency conflicts

**Решение**:
```bash
# Обновить зависимости
flutter pub upgrade

# Или получить заново
flutter pub get
```

### Проблема: Hot reload не работает

**Решение**:
- Нажмите `R` (заглавная) для hot restart
- Или перезапустите приложение

### Проблема: Карта не отображается

**Решение**:
1. Проверьте интернет соединение
2. Убедитесь что flutter_map установлен:
```bash
flutter pub get
```

### Проблема: Анимации тормозят

**Решение**:
- Запустите в release режиме:
```bash
flutter run --release
```

### Проблема: Google Fonts не загружаются

**Решение**:
1. Проверьте интернет
2. Или используйте локальные шрифты в `pubspec.yaml`

---

## 🔍 Диагностика

### Проверить окружение Flutter
```bash
flutter doctor -v
```

### Проверить устройства
```bash
flutter devices
```

### Проверить зависимости
```bash
flutter pub outdated
```

### Анализ кода
```bash
flutter analyze
```

### Очистка проекта
```bash
# Полная очистка
flutter clean

# Удалить build папки
rm -rf build/
rm -rf ios/build/
rm -rf android/build/

# Переустановить зависимости
flutter pub get
```

---

## 📝 Логи и отладка

### Включить подробные логи
```bash
flutter run -v
```

### Посмотреть логи устройства
```bash
# iOS
flutter logs

# Android
adb logcat
```

### DevTools
```bash
# Открыть DevTools
flutter pub global activate devtools
flutter pub global run devtools
```

---

## 🚀 Оптимизация производительности

### Release сборка
```bash
# iOS
flutter build ios --release

# Android
flutter build apk --release

# Web
flutter build web --release
```

### Профилирование
```bash
# Запустить в profile режиме
flutter run --profile

# Открыть DevTools для анализа
```

### Уменьшить размер APK
```bash
# Сборка с разделением по ABI
flutter build apk --split-per-abi
```

---

## 💡 Полезные команды

### Обновить Flutter
```bash
flutter upgrade
```

### Переключить канал Flutter
```bash
# Stable (рекомендуется)
flutter channel stable
flutter upgrade

# Beta
flutter channel beta
flutter upgrade
```

### Создать новый проект
```bash
flutter create my_app
```

### Добавить платформу
```bash
flutter create --platforms=web,macos,windows .
```

---

## 📞 Получить помощь

### Официальная документация
- Flutter: https://flutter.dev/docs
- Dart: https://dart.dev/guides

### Сообщество
- Stack Overflow: https://stackoverflow.com/questions/tagged/flutter
- Flutter Discord: https://discord.gg/flutter
- Reddit: https://reddit.com/r/FlutterDev

### GitHub Issues
- Flutter: https://github.com/flutter/flutter/issues
- Packages: Проверьте репозиторий конкретного пакета

---

## ✅ Чеклист перед запуском

- [ ] Flutter установлен (`flutter --version`)
- [ ] Xcode установлен (для iOS/macOS)
- [ ] Android Studio установлен (для Android)
- [ ] CocoaPods установлен (`pod --version`)
- [ ] Зависимости установлены (`flutter pub get`)
- [ ] Нет ошибок в коде (`flutter analyze`)
- [ ] Устройство/симулятор запущен (`flutter devices`)

---

Если проблема не решена, создайте issue с подробным описанием ошибки! 🚀
