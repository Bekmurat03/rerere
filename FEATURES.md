# 📱 Функции приложения Ozen Taxi

## 🎬 Экраны приложения

### 1. Splash Screen (`/`)
**Файл**: `lib/features/splash/presentation/pages/splash_page.dart`

**Описание**: Красивый экран загрузки с анимациями

**Особенности**:
- 🎨 Градиентный фон (синий → серый)
- 🚀 Анимированный логотип (scale + fade)
- ⏱️ Длительность: 3 секунды
- ➡️ Автоматический переход на главную страницу

**Анимации**:
- Scale Animation: 0.5 → 1.0 (elasticOut)
- Fade Animation: 0.0 → 1.0 (easeIn)
- Loading Indicator: FadeInUp (800ms delay)

---

### 2. Главная страница (`/home`)
**Файл**: `lib/features/home/presentation/pages/home_page.dart`

**Описание**: Основная страница с информацией о сервисе

**Компоненты**:
1. **Logo Header** - Логотип "ZhanaozanTaxi"
2. **Main Card** - Основная информация
   - Иконка такси 🚀
   - Заголовок на казахском
   - Кнопка "Маршрут құру"
   - Номер телефона (кликабельный)
3. **Info Section** - Информация о Smart маршруте
4. **FAB** - Кнопка загрузки приложения

**Анимации**:
- Logo: FadeInDown (600ms)
- Main Card: FadeInUp (600ms, 200ms delay)
- Info: FadeInUp (600ms, 400ms delay)
- FAB: FadeInUp (600ms, 600ms delay)

**Действия**:
- Нажатие на "Маршрут құру" → `/route`
- Нажатие на телефон → Звонок
- Нажатие на FAB → `/download`

---

### 3. Страница загрузки (`/download`)
**Файл**: `lib/features/download/presentation/pages/download_page.dart`

**Описание**: Информация о загрузке приложения из App Store

**Компоненты**:
1. **Logo Header** - Логотип приложения
2. **Main Card**:
   - Заголовок "Қосымшаны жүктеңіз"
   - Кнопка App Store
   - Список преимуществ (3 пункта)
3. **Contact Info**:
   - 📍 Локация
   - 📞 Телефон
   - 👨‍💻 Разработчик

**Анимации**:
- Logo: FadeInDown
- Main Card: FadeInUp (200ms delay)
- Contact: FadeInUp (400ms delay)

**Особенности**:
- Кнопка App Store с иконкой Apple
- Bullet points для списка преимуществ
- Контактная информация внизу

---

### 4. Карта (`/map`)
**Файл**: `lib/features/map/presentation/pages/map_page.dart`

**Описание**: Интерактивная карта для выбора точек маршрута

**Компоненты**:
1. **Header Card**:
   - Логотип
   - Расстояние (пока "—")
   - Время (пока "—")
2. **Map Widget**:
   - OpenStreetMap
   - Zoom controls
   - Tap для установки маркеров
3. **Legend**:
   - 🟢 Шығу нүктесі (зеленый)
   - 🔴 Бару нүктесі (красный)
   - 🚕 Live таксы (желтый)

**Функциональность**:
- Первый тап → Установка начальной точки (зеленый маркер)
- Второй тап → Установка конечной точки (красный маркер)
- Третий тап → Сброс и новая начальная точка

**Координаты по умолчанию**:
- Широта: 43.3417
- Долгота: 52.8583
- Zoom: 13.0

---

### 5. Построение маршрута (`/route`)
**Файл**: `lib/features/route/presentation/pages/route_page.dart`

**Описание**: Управление маршрутом и выбор точек

**Компоненты**:
1. **Logo Header** - Логотип
2. **Title Section**:
   - "Smart маршрут картасы"
   - Описание функции
3. **Route Control Card**:
   - Кнопка "1) Тұрған жеріңізді белгілеңіз"
   - Кнопка "2) Баратын жеріңізді белгілеңіз"
   - Подсказка
   - Info Card с данными маршрута
4. **Map Button** - Открыть карту

**Анимации**:
- Logo: FadeInDown
- Title: FadeInUp (100ms, 150ms delay)
- Control Card: FadeInUp (200ms delay)
- Map Button: FadeInUp (300ms delay)

**Функциональность**:
- Выбор активного шага (1 или 2)
- Переход на карту для выбора точки
- Отображение информации о маршруте

---

## 🎨 Общие компоненты

### Widgets

#### LogoHeader
- Белая карточка с логотипом
- Тень для глубины
- Используется на всех страницах

#### MainCard
- Основная информация
- Иконка такси
- Кнопки действий
- Номер телефона

#### AppStoreButton
- Черная кнопка
- Иконка Apple
- Текст "Download on the App Store"

#### MapLegend
- Легенда карты
- Цветные индикаторы
- Описания точек

#### RouteStepButton
- Кнопка выбора шага
- Активное/неактивное состояние
- Синий цвет для активной

#### RouteInfoCard
- Информация о маршруте
- Начальная точка
- Конечная точка
- Расстояние и время

---

## 🎯 Навигация

```
Splash Screen (/)
    ↓ (3 сек)
Home Page (/home)
    ├→ Route Page (/route)
    │      ↓
    │   Map Page (/map)
    │
    └→ Download Page (/download)
```

---

## 🎨 Анимации

### Типы анимаций
1. **FadeInDown** - Появление сверху
2. **FadeInUp** - Появление снизу
3. **Scale** - Масштабирование
4. **Fade** - Прозрачность

### Длительности
- Splash: 2000ms
- Page Transitions: 300-600ms
- Delays: 100-600ms

---

## 📞 Интеграции

### URL Launcher
- Звонки по телефону
- Открытие App Store (TODO)

### Flutter Map
- OpenStreetMap tiles
- Маркеры на карте
- Zoom controls
- Tap events

---

## 🎨 Дизайн система

### Цвета
```dart
Primary: #4A90E2      // Синий
Secondary: #5A6B7C    // Серый
Background: #E8EEF7   // Светло-голубой
Success: #4CAF50      // Зеленый
Error: #EF5350        // Красный
```

### Отступы
- Card Padding: 24px
- Section Spacing: 20px
- Element Spacing: 12-16px

### Радиусы
- Cards: 20px
- Buttons: 12px
- Small Elements: 12px

### Тени
```dart
BoxShadow(
  color: Colors.black.withOpacity(0.05),
  blurRadius: 10,
  offset: Offset(0, 4),
)
```

---

## 🚀 Будущие улучшения

### Планируется
- [ ] Реальное построение маршрутов
- [ ] Расчет расстояния и времени
- [ ] Интеграция с API такси
- [ ] История поездок
- [ ] Профиль пользователя
- [ ] Оплата в приложении
- [ ] Push уведомления
- [ ] Отслеживание такси в реальном времени
- [ ] Рейтинг водителей
- [ ] Чат с водителем

### Технические улучшения
- [ ] State Management (Bloc/Riverpod)
- [ ] API интеграция
- [ ] Локальное хранилище
- [ ] Кэширование
- [ ] Оффлайн режим
- [ ] Тесты (Unit, Widget, Integration)
- [ ] CI/CD
- [ ] Analytics

---

Сделано с ❤️ для Жаңаөзен
