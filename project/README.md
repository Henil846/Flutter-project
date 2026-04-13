# 🍽️ Campus Eats

A Flutter-based campus food ordering application that lets students browse a pure vegetarian menu, add items to cart, choose a delivery location, get an assigned delivery partner, and pay via multiple methods including UPI QR code scanning.

---

## ✨ Features

- **User Authentication** — Register & Login with email/password (in-memory)
- **Menu Browsing** — Browse food items with category filters (South Indian, North Indian, Chinese, Pizza, Wraps, Drinks, Dessert)
- **Food Detail View** — View detailed descriptions, prices, and ratings for each item
- **Shopping Cart** — Add items, view quantities, and clear cart
- **Delivery Location** — Enter your campus delivery address (hostel, room no, etc.)
- **Delivery Partner** — Auto-assigned delivery partner with name and phone number
- **Payment Options** — Cash on Delivery, UPI (with dynamic QR code), Credit/Debit Card, Net Banking
- **Hero Animations** — Smooth image transitions between list and detail views

---

## 📸 Screens

| Screen | Description |
|---|---|
| Login | Email & password login with green-themed UI |
| Register | Create a new account with name, email, password |
| Home | Category-filtered food list with cart badge |
| Food Detail | Full item info with add-to-cart button |
| Cart | Order summary with delivery & payment info |
| Delivery Info | Set location, view assigned delivery partner |
| Payment Selection | Choose payment method |
| UPI QR Dialog | Dynamic QR code for UPI payment |

---

## 🛠️ Tech Stack

- **Framework:** Flutter (Dart)
- **State Management:** ChangeNotifier (Singleton services)
- **Architecture:** Service-based (AuthService, CartService)
- **Assets:** Local PNG images for menu items
- **API:** QR Server API for dynamic UPI QR code generation

---

## 🚀 Getting Started

### Prerequisites

- Flutter SDK (^3.10.3)
- Dart SDK
- Android Studio / VS Code with Flutter extensions

### Installation

```bash
# Clone the repository
git clone https://github.com/Henil846/flutter-internship-project_.git

# Navigate to project directory
cd flutter-internship-project_/project

# Install dependencies
flutter pub get

# Run the app
flutter run
```

### First Time Usage

1. **Register** — Create a new account on the Register screen
2. **Login** — Use your credentials to log in
3. **Browse** — Scroll through the menu or filter by category
4. **Add to Cart** — Tap the `+` icon or open item detail to add
5. **Set Delivery** — In the cart, tap "Delivery Location" to enter your address
6. **Choose Payment** — Select your preferred payment method
7. **Checkout** — Place your order!

---

## 📁 Project Structure

```
lib/
├── main.dart                     # App entry point & auth wrapper
├── data/
│   └── menu_data.dart            # Static food menu list
├── models/
│   └── food_item.dart            # FoodItem & CartItem data models
├── screens/
│   ├── login_screen.dart         # Login UI
│   ├── register_screen.dart      # Registration UI
│   ├── home_screen.dart          # Menu browsing with category filters
│   ├── food_detail_screen.dart   # Individual food item detail
│   ├── cart_screen.dart          # Cart with delivery & payment info
│   ├── delivery_info_screen.dart # Delivery location & partner details
│   └── payment_selection_screen.dart # Payment method selector
├── services/
│   ├── auth_service.dart         # Authentication logic (in-memory)
│   └── cart_service.dart         # Cart & delivery state management
└── widgets/
    └── payment_qr_dialog.dart    # UPI QR code payment dialog
```

---

## 📝 License

This project is for educational/internship purposes.
