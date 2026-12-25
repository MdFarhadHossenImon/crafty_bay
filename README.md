<div align="center">

<img src="assest/Images/logo.svg" alt="Crafty Bay logo" width="120" />

# 🛍️ Crafty Bay

**A modern e-commerce mobile app built with Flutter and GetX, with email OTP login, product browsing, cart and wishlist.**

![Flutter](https://img.shields.io/badge/Flutter-3.x-02569B?logo=flutter&logoColor=white)
![Dart](https://img.shields.io/badge/Dart-3.4-0175C2?logo=dart&logoColor=white)
![GetX](https://img.shields.io/badge/State-GetX-8A2BE2)
![REST API](https://img.shields.io/badge/Backend-REST%20API-07ADAE)
![Platform](https://img.shields.io/badge/Platform-Android%20%7C%20iOS-3DDC84?logo=android&logoColor=white)

### 🚀 [Open the live demo](https://mdfarhadhossenimon.netlify.app/crafty-bay/)

The demo uses sample data. Enter any email, then the code **123456**.

</div>

---

## 📌 About

**Crafty Bay** is an online shopping app made while learning Flutter at **Ostad**. It follows a **feature-first folder structure**, uses **GetX** for state management, dependency injection and navigation, and talks to a REST API for authentication and user profiles.

## ✨ Features

### 🔐 Authentication
- **Email verification**: enter your email to receive a login code
- **6-digit OTP** screen with a resend timer
- **Complete profile** form for first-time users
- Access token saved with `shared_preferences`, so you stay signed in

### 🏠 Shopping
- **Home** with search bar, banner carousel and category chips
- Product sections: **Popular**, **Special** and **New**
- **Category list** and **product list** for each category
- **Product details** with image carousel, **color and size pickers**, quantity stepper, description and price
- **Reviews**: read reviews and write your own

### 🛒 Cart and wishlist
- **Cart** with quantity controls and checkout total
- **Wishlist** to save products for later
- Bottom navigation: **Home · Category · Cart · Wishlist**

## 🛠️ Tech Stack

| Purpose | Package |
|---|---|
| State, DI and navigation | [`get`](https://pub.dev/packages/get) |
| Networking | [`http`](https://pub.dev/packages/http) + custom `NetworkCaller` |
| Local storage | [`shared_preferences`](https://pub.dev/packages/shared_preferences) |
| OTP input | [`pin_code_fields`](https://pub.dev/packages/pin_code_fields) |
| Banners | [`carousel_slider`](https://pub.dev/packages/carousel_slider) |
| SVG images | [`flutter_svg`](https://pub.dev/packages/flutter_svg) |
| Form validation | [`email_validator`](https://pub.dev/packages/email_validator) |
| Logging | [`logger`](https://pub.dev/packages/logger) |

## 🌐 API

Base URL: `https://ecommerce-api.codesilicon.com/api`

| Endpoint | Method | Purpose |
|---|---|---|
| `/UserLogin/{email}` | GET | Send OTP to email |
| `/VerifyLogin/{email}/{otp}` | GET | Verify OTP, get access token |
| `/ReadProfile` | GET | Fetch user profile |
| `/CreateProfile` | POST | Create user profile |

> ⚠️ This course server was offline when last checked in December 2026, so run the app in demo mode (see below).

## 🏗️ Architecture

```text
UI (Screens / Widgets)
        │  Obx / GetBuilder
        ▼
GetX Controllers ──► NetworkCaller ──► REST API
        │
        ▼
AuthController ──► SharedPreferences (token + profile)
```

All controllers are registered once in `ControllerBinder` with `Get.put(...)`.

## 📂 Project Structure

```text
lib/
├── main.dart
├── app/
│   ├── app.dart                # GetMaterialApp + route generator
│   ├── app_colors.dart         # Theme color #07ADAE
│   ├── app_theme_data.dart     # Light theme
│   ├── controller_binder.dart  # GetX dependency injection
│   └── urls.dart               # API endpoints
├── Services/network_caller/    # HTTP wrapper + response model
└── features/
    ├── auth/        # Splash, email, OTP, complete profile
    ├── home/        # Home screen, carousel, search, section headers
    ├── Categories/  # Category list
    ├── product/     # Product list, details, reviews
    ├── cart/        # Cart screen and items
    ├── wishlist/    # Wishlist screen and items
    └── common/      # Bottom nav, shared widgets, AuthController
```

## 🚀 Getting Started

```bash
# Clone
git clone https://github.com/MdFarhadHossenImon/crafty_bay.git
cd crafty_bay

# Install packages
flutter pub get

# Run on a device or emulator
flutter run

# Run with sample data, without the server (login code: 123456)
flutter run --dart-define=DEMO_MODE=true
```

**Requirements:** Flutter SDK with Dart `>=3.4.3`.

## 🗺️ Roadmap

- [ ] Load home products and categories from the API
- [ ] Persist cart and wishlist on the server
- [ ] Payment gateway integration
- [ ] Order history

## 👨‍💻 Author

**Md Farhad Hossen Imon**: [GitHub](https://github.com/MdFarhadHossenImon) · [LinkedIn](https://www.linkedin.com/in/md-farhad-hossen-imon-403a25259/)

<div align="center">

⭐ If you like this project, give it a star!

</div>
