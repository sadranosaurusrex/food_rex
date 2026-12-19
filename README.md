# food_rex

**Early-stage Flutter dining app scaffold defining Samad meal-program models, repository contracts, and fake data sources.**
**ساختار اولیه اپلیکیشن سلف دانشگاهی با فلاتر شامل مدل‌های برنامه غذایی، واسط‌های مخزن و داده‌های ساختگی.**

![Flutter](https://img.shields.io/badge/Flutter-WIP%20Scaffold-02569B?logo=flutter&logoColor=white)
![Dart](https://img.shields.io/badge/Dart-%5E3.13.5-0175C2?logo=dart&logoColor=white)
![Platform](https://img.shields.io/badge/Platform-Android%20%7C%20iOS%20%7C%20Linux-455A64)
![Status](https://img.shields.io/badge/Status-Phase%201%20Data%20Layer-F9A825)

[English](#english) · [فارسی](#persian)

---

<a id="english"></a>

## Overview

**food_rex** is an early-stage Flutter dining project (Phase 1, Step 1) focused on laying out the core data layer for university dining / **Samad** meal-program management. It defines domain models, abstract repository interfaces, and in-memory fake repositories to support future feature development and testing.

> **Current status:** `lib/main.dart` is still the default Flutter counter template (`MyHomePage`). Custom UI screens, state management, and real network/API integrations have not been implemented yet.

## What's Implemented So Far

- **Domain Models** (`lib/core/models/`):
  - `meal_program.dart` — meal program data model.
  - `priority_rule.dart` — meal/reservation priority rule model.
- **Repository Contracts** (`lib/core/repositories/`):
  - `repository.dart` — base repository abstraction.
  - `dining_repository.dart` — abstract dining repository interface.
  - `priority_repository.dart` — abstract priority rules repository interface.
- **Fake Data Sources** (`lib/features/dining/data/`):
  - `fake_dining_repository.dart` — fake dining repository implementation for tests and early development.
  - `fake_priority_repository.dart` — fake priority repository implementation.
- **Build Setup**:
  - Multi-platform Flutter scaffold (`android/`, `ios/`, `linux/`) with Aliyun Maven mirrors configured in `android/build.gradle.kts`.

## Tech Stack & Dependencies

Exact packages from `pubspec.yaml` (Dart SDK `^3.13.5`):

| Package | Version | Purpose |
| :--- | :---: | :--- |
| `flutter` | `SDK` | Flutter framework |
| `cupertino_icons` | `^1.0.8` | Default Cupertino icon set |

**Dev dependencies:** `flutter_test` (SDK), `flutter_lints` (`^6.0.0`).

## Project Structure

```text
food_rex/
├── lib/
│   ├── core/
│   │   ├── models/
│   │   │   ├── meal_program.dart
│   │   │   └── priority_rule.dart
│   │   └── repositories/
│   │       ├── dining_repository.dart
│   │       ├── priority_repository.dart
│   │       └── repository.dart
│   ├── features/
│   │   └── dining/
│   │       └── data/
│   │           ├── fake_dining_repository.dart
│   │           └── fake_priority_repository.dart
│   └── main.dart                # Still default Flutter counter template
├── test/
│   └── widget_test.dart
├── android/                     # Application ID: com.sadranosaurusrex.foodrex.food_rex
├── ios/
├── linux/
└── pubspec.yaml
```

## Prerequisites & Getting Started

- **Flutter SDK** compatible with Dart `^3.13.5`
- **JDK 17** for Android builds

```bash
git clone https://github.com/sadranosaurusrex/food_rex.git
cd food_rex
flutter pub get
flutter run
```

> Running `flutter run` currently launches the default Flutter counter starter page because the dining UI is not yet wired to `lib/main.dart`.

## Notes

- **Android mirror repositories**: `android/build.gradle.kts` points Gradle repositories to `maven.aliyun.com` mirrors (`google`, `central`, `public`).
- **Release signing**: The Android release build currently uses the default debug signing config.

---

<a id="persian"></a>

<div dir="rtl">

## معرفی پروژه

**food_rex** یک پروژه اولیه فلاتر در حوزه رزرو و مدیریت غذای دانشجویی (**سماد**) است که در حال حاضر در فاز ۱ (گام اول) قرار دارد. در این مرحله تنها لایه داده شامل مدل‌های دامنه، واسط‌های انتزاعی مخزن (Repository) و پیاده‌سازی‌های ساختگی (Fake) برای توسعه و تست آینده ایجاد شده‌اند.

> **وضعیت فعلی:** فایل `lib/main.dart` همچنان قالب پیش‌فرض شمارنده فلاتر (`MyHomePage`) است و هنوز رابط کاربری، مدیریت وضعیت یا اتصال به سرور واقعی پیاده‌سازی نشده است.

## موارد پیاده‌سازی‌شده

- **مدل‌های دامنه** (`lib/core/models/`):
  - `meal_program.dart` — مدل برنامه غذایی.
  - `priority_rule.dart` — مدل قواعد اولویت‌بندی.
- **واسط‌های مخزن** (`lib/core/repositories/`):
  - `repository.dart` — قرارداد پایه مخزن.
  - `dining_repository.dart` — واسط انتزاعی مخزن تغذیه.
  - `priority_repository.dart` — واسط انتزاعی مخزن اولویت‌ها.
- **منابع داده ساختگی** (`lib/features/dining/data/`):
  - `fake_dining_repository.dart` — پیاده‌سازی ساختگی مخزن تغذیه برای تست و توسعه اولیه.
  - `fake_priority_repository.dart` — پیاده‌سازی ساختگی مخزن اولویت‌ها.
- **پیکربندی ساخت**:
  - ساختار چندپلتفرمه (`android/`، `ios/`، `linux/`) به همراه تنظیم مخازن آینه‌ای Aliyun در `android/build.gradle.kts`.

## فناوری‌ها و وابستگی‌ها

پکیج‌های دقیق مندرج در `pubspec.yaml` (نسخه Dart SDK برابر `^3.13.5`):

| پکیج | نسخه | کاربرد |
| :--- | :---: | :--- |
| `flutter` | `SDK` | فریمورک فلاتر |
| `cupertino_icons` | `^1.0.8` | آیکون‌های پیش‌فرض کوپرتینو |

**وابستگی‌های توسعه (Dev):** `flutter_test` (SDK)، `flutter_lints` (`^6.0.0`).

## ساختار پروژه

<div dir="ltr">

```text
food_rex/
├── lib/
│   ├── core/
│   │   ├── models/
│   │   │   ├── meal_program.dart
│   │   │   └── priority_rule.dart
│   │   └── repositories/
│   │       ├── dining_repository.dart
│   │       ├── priority_repository.dart
│   │       └── repository.dart
│   ├── features/
│   │   └── dining/
│   │       └── data/
│   │           ├── fake_dining_repository.dart
│   │           └── fake_priority_repository.dart
│   └── main.dart                # Still default Flutter counter template
├── test/
│   └── widget_test.dart
├── android/                     # Application ID: com.sadranosaurusrex.foodrex.food_rex
├── ios/
├── linux/
└── pubspec.yaml
```

</div>

## پیش‌نیازها و نحوه اجرا

- **Flutter SDK** سازگار با Dart `^3.13.5`
- **JDK 17** برای ساخت نسخه اندروید

<div dir="ltr">

```bash
git clone https://github.com/sadranosaurusrex/food_rex.git
cd food_rex
flutter pub get
flutter run
```

</div>

> اجرای `flutter run` در حال حاضر صفحه پیش‌فرض شمارنده فلاتر را نمایش می‌دهد زیرا رابط کاربری هنوز به `lib/main.dart` متصل نشده است.

## نکات فنی

- **مخازن آینه‌ای Gradle**: فایل `android/build.gradle.kts` از مخازن آینه‌ای `maven.aliyun.com` استفاده می‌کند.
- **امضای نسخه Release**: ساخت نسخه Release اندروید فعلاً با کلید پیش‌فرض `debug` انجام می‌شود.

</div>

---

<p align="center">Built by <a href="https://github.com/sadranosaurusrex">@sadranosaurusrex</a></p>
