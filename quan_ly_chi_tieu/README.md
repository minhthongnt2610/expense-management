# PennyPal 💰

**PennyPal** - Ứng dụng quản lý tài chính cá nhân được xây dựng bằng Flutter với kiến trúc Clean Architecture.

## 📱 Screenshots

Ứng dụng gồm 5 màn hình chính:
- **Home** - Tổng quan tài chính, số dư, thu chi gần đây
- **Insights** - Biểu đồ phân tích chi tiêu theo danh mục
- **Add Expense** - Thêm chi tiêu với bàn phím số tuỳ chỉnh
- **New Category** - Tạo danh mục mới với icon picker
- **Profile** - Hồ sơ người dùng và cài đặt

## 🏗 Kiến trúc

### Clean Architecture + Feature-First
```
lib/
├── core/           # Constants, Theme, Routes, Extensions, Widgets
├── features/       # Feature modules (home, insights, add_expense, ...)
│   └── <feature>/
│       ├── data/         # Datasources, Models, Repository implementations
│       ├── domain/       # Entities, Repository interfaces, Use cases
│       └── presentation/ # Providers, Pages, Widgets
├── shared/         # Shared enums, widgets
├── app.dart        # Root widget
└── main.dart       # Entry point
```

### Nguyên tắc thiết kế
- **SOLID** - Single Responsibility, Open/Closed, Liskov, Interface Segregation, Dependency Inversion
- **Repository Pattern** - Abstract interfaces in domain, implementations in data
- **MVVM** - StateNotifier + Riverpod providers tách business logic khỏi UI
- **Composition over Inheritance** - Widgets nhỏ, tái sử dụng
- **No magic numbers** - Tất cả constants được centralize

## 🛠 Tech Stack

| Công nghệ | Mục đích |
|------------|----------|
| Flutter 3.x | Framework |
| Material 3 | Design system |
| Riverpod | State management |
| GoRouter | Navigation + Bottom Nav persistence |
| fl_chart | Donut chart analytics |
| Google Fonts (Poppins) | Typography |
| SharedPreferences | Local storage |
| intl | Number/date formatting |

## 🚀 Bắt đầu

### Yêu cầu
- Flutter SDK >= 3.8.1
- Dart SDK >= 3.8.1

### Cài đặt

```bash
# Clone project
git clone <repo-url>
cd quan_ly_chi_tieu

# Cài dependencies
flutter pub get

# Chạy app
flutter run
```

### Build APK
```bash
flutter build apk --release
```

## 📁 Cấu trúc chi tiết

### Core Layer
- `core/constants/` - AppColors, AppStrings, AppValues (no magic numbers)
- `core/theme/` - AppTheme (Material 3), AppTextStyles (Poppins)
- `core/routes/` - GoRouter với StatefulShellRoute
- `core/extensions/` - Context extensions, Number formatting (VND/USD)
- `core/widgets/` - PrimaryButton, AppTextField, LoadingWidget, EmptyWidget, SectionTitle, AppBottomNav
- `core/services/` - LocalStorageService wrapper
- `core/errors/` - Failure classes

### Feature Modules
Mỗi feature tuân thủ Clean Architecture:
1. **Domain** (pure Dart, no dependencies)
   - Entities, Repository interfaces, Use cases
2. **Data** (implementation details)
   - Datasources (mock), Repository implementations
3. **Presentation** (UI + state)
   - Riverpod Providers, Pages, Widget components

### Shared Layer
- `shared/enums/` - TransactionType, CurrencyType
- `shared/widgets/` - FinanceCard, CurrencyText, ExpenseTile, CategoryChip

## 🎨 Design System

### Colors
- Primary: Lime Green `#A8D84E`
- Background: Cream `#F8F6F0`
- Cards: White `#FFFFFF`
- Dark Card: `#2D2D2D`

### Typography
- Font: **Poppins** (Google Fonts)
- Consistent text style hierarchy

### Spacing
- Consistent spacing system: 2, 4, 8, 12, 16, 20, 24, 32, 40, 48

### Border Radius
- Range: 8px (SM) to 100px (Full/Pill)

## 📋 License

MIT License
