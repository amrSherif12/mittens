<div align="center">

# 🧤 Mittens

### E-Commerce Flutter App - Clean Architecture

[![Flutter](https://img.shields.io/badge/Flutter-3.8.1+-02569B?logo=flutter&logoColor=white)](https://flutter.dev/)
[![BLoC](https://img.shields.io/badge/BLoC-9.1.1-8C4DFF)](https://bloclibrary.dev/)
[![Clean Architecture](https://img.shields.io/badge/Architecture-Clean-00D9FF)](https://blog.cleancoder.com/uncle-bob/2012/08/13/the-clean-architecture.html)

</div>

---

## 🏗️ Architecture

**Clean Architecture** with feature-based structure:


Each feature: `domain/` (entities, use cases) | `data/` (models, repos) | `presentation/` (cubits, pages)

---

## 🎨 Design Patterns

- **Repository Pattern** - Data access abstraction
- **Use Case Pattern** - Business logic encapsulation
- **Dependency Injection** - GetIt service locator
- **BLoC/Cubit** - State management
- **Either<Failure, T>** - Functional error handling

---

## 🛠️ Tech Stack

| Package | Purpose |
|---------|---------|
| `flutter_bloc` | State management |
| `dartz` | Functional programming |
| `get_it` | Dependency injection |
| `dio` | HTTP client |
| `equatable` | Value equality |

---

## ✨ Features

🔐 Auth | 🏠 Products | 🔍 Search | 🛒 Cart | ❤️ Favourites | 📦 Orders | 👤 Profile

---

## 📁 Structure

lib/
├── core/ # DI, network, errors
├── features/ # Feature modules (auth, home, cart...)
└── presentation/ # Shared UI
---## 🚀 Quick Start```bashflutter pub get# Configure API in lib/core/network/api_constants.dartflutter run```---<div align="center">**Built with Flutter & Clean Architecture**</div>
<div align="center">
Built with Flutter & Clean Architecture
</div>
