# Shopora

**Shopora** is a modern, responsive Flutter e-commerce mobile application built with a clean layered architecture, **Bloc/Cubit** state management, and RESTful API integration.

## Features

- **Authentication**: User registration & sign-in with form validation, **Dio** REST API integration, and local token persistence using **SharedPreferences**.
- **Home & Categories**: Promotional banners carousel, featured categories, and subcategory exploration.
- **Product Discovery**: Product grid, ratings, color/size selection, image slider, and detailed descriptions.
- **Cart & Wishlist**: Shopping cart item counter, price summary, and favorite products management.
- **User Profile**: Account overview and editable profile details.
- **Custom Branding**: Custom vector **Shopora** identity with a cohesive Modern Indigo (`#4F46E5`) theme.

## Tech Stack

- **Framework**: Flutter & Dart
- **State Management**: `flutter_bloc` (Cubit)
- **Architecture**: Feature-first Layered Architecture (Data / Repository / Presentation with Remote & Local Data Sources)
- **Networking & Local Storage**: `dio`, `shared_preferences`
- **UI & Responsiveness**: `flutter_screenutil`, `flutter_svg`, `cached_network_image`, `carousel_slider_plus`, `smooth_page_indicator`, `auto_size_text`, `readmore`, `fluttertoast`

## Getting Started

```bash
flutter pub get
flutter run
```
