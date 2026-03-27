# 🛍️ E-Commerce Flutter Frontend

A modern, clean, and feature-rich e-commerce mobile application built with Flutter and designed to integrate with your existing backend API.

## ✨ Features

### 🎨 Modern UI/UX
- Material 3 Design System
- Smooth animations and transitions
- Responsive layouts
- Shimmer loading effects
- Pull-to-refresh functionality
- Dark mode support

### 🔐 Authentication
- Login screen with form validation
- Registration screen
- Secure token storage
- Auto-login functionality
- Logout with confirmation

### 🛍️ Product Management
- Home screen with product grid
- Product detail screen
- Real-time search functionality
- Category filtering
- Lazy loading support
- Product images with caching

### 📂 Category System
- Horizontal scrollable category chips
- Filter products by category
- Visual feedback for selected category
- Product count per category

### 🛒 Shopping Cart
- Add to cart functionality
- Cart screen with item management
- Increase/decrease quantity
- Remove items
- Real-time total calculation
- Syncs with backend API

### 📦 Order Management
- Checkout screen with shipping address
- Order success confirmation
- Order history
- Order detail view
- Order status tracking

### 🌐 API Integration
- Dio HTTP client
- Request/response interceptors
- Error handling
- Loading states
- Token-based authentication

### 🧠 State Management
- Riverpod for state management
- Clean separation of UI and logic
- Proper loading, success, and error states

## 📁 Project Structure

```
lib/
├── main.dart                      # App entry point
├── core/                          # Core utilities
│   ├── constants/
│   │   ├── api_constants.dart    # API endpoints
│   │   └── app_constants.dart    # App-wide constants
│   ├── theme/
│   │   ├── app_theme.dart        # Theme configuration
│   │   └── colors.dart           # Color palette
│   └── utils/
│       ├── validators.dart       # Form validators
│       └── helpers.dart          # Helper functions
├── services/                      # API services
│   ├── api_service.dart          # HTTP client
│   ├── auth_service.dart         # Authentication
│   └── storage_service.dart      # Secure storage
├── models/                        # Data models
│   ├── user_model.dart
│   ├── product_model.dart
│   ├── category_model.dart
│   ├── cart_model.dart
│   └── order_model.dart
├── providers/                     # Riverpod providers
│   ├── auth_provider.dart
│   ├── products_provider.dart
│   ├── cart_provider.dart
│   ├── orders_provider.dart
│   └── theme_provider.dart
├── screens/                       # UI screens
│   ├── auth/
│   │   ├── login_screen.dart
│   │   └── register_screen.dart
│   ├── home/
│   │   └── home_screen.dart
│   ├── products/
│   │   └── product_detail_screen.dart
│   ├── cart/
│   │   └── cart_screen.dart
│   ├── orders/
│   │   ├── checkout_screen.dart
│   │   ├── order_success_screen.dart
│   │   ├── orders_screen.dart
│   │   └── order_detail_screen.dart
│   └── profile/
│       └── profile_screen.dart
└── widgets/                       # Reusable widgets
    ├── product_card.dart
    ├── category_chip.dart
    ├── cart_item.dart
    ├── loading_shimmer.dart
    ├── custom_button.dart
    └── custom_text_field.dart
```

## 🚀 Getting Started

### Prerequisites

- Flutter SDK (3.0.0 or higher)
- Dart SDK
- Android Studio / VS Code
- Android Emulator or iOS Simulator

### Installation

1. **Navigate to the project directory:**
   ```bash
   cd ecommerce_frontend
   ```

2. **Install dependencies:**
   ```bash
   flutter pub get
   ```

3. **Configure API endpoint:**
   
   Open `lib/core/constants/api_constants.dart` and update the base URL:
   
   ```dart
   static const String baseUrl = 'http://YOUR_BACKEND_URL:PORT';
   ```
   
   For local development:
   - Android Emulator: `http://10.0.2.2:3000`
   - iOS Simulator: `http://localhost:3000`
   - Physical Device: `http://YOUR_IP_ADDRESS:3000`

4. **Run the app:**
   ```bash
   flutter run
   ```

## 🔌 Backend API Integration

### Required API Endpoints

The app expects the following endpoints:

#### Authentication
- `POST /api/auth/login` - User login
- `POST /api/auth/register` - User registration
- `POST /api/auth/logout` - User logout

#### Products
- `GET /api/products` - Get all products
- `GET /api/products/:id` - Get product details

#### Categories
- `GET /api/categories` - Get all categories

#### Cart
- `GET /api/cart` - Get user's cart
- `POST /api/cart/add` - Add item to cart
- `PUT /api/cart/update` - Update cart item quantity
- `DELETE /api/cart/remove/:itemId` - Remove item from cart

#### Orders
- `GET /api/orders` - Get user's orders
- `POST /api/orders/create` - Create new order
- `GET /api/orders/:id` - Get order details

### Expected Response Formats

**Login/Register Response:**
```json
{
  "token": "jwt_token_here",
  "user": {
    "id": "user_id",
    "name": "User Name",
    "email": "user@example.com"
  }
}
```

**Products Response:**
```json
{
  "products": [
    {
      "id": "product_id",
      "name": "Product Name",
      "description": "Product description",
      "price": 99.99,
      "imageUrl": "https://example.com/image.jpg",
      "categoryId": "category_id",
      "categoryName": "Category",
      "stock": 10
    }
  ]
}
```

**Cart Response:**
```json
{
  "items": [
    {
      "id": "cart_item_id",
      "product": { /* product object */ },
      "quantity": 2
    }
  ]
}
```

## 🎨 Customization

### Changing Colors

Edit `lib/core/theme/colors.dart`:

```dart
static const Color primary = Color(0xFF6366F1); // Change to your brand color
```

### Changing Fonts

Edit `lib/core/theme/app_theme.dart` and update the Google Fonts:

```dart
textTheme: GoogleFonts.robotoTextTheme() // Change to your preferred font
```

### Adding Features

1. Create new model in `lib/models/`
2. Create provider in `lib/providers/`
3. Create screen in `lib/screens/`
4. Add navigation in respective parent screens

## 📦 Dependencies

```yaml
dependencies:
  flutter_riverpod: ^2.4.9      # State management
  dio: ^5.4.0                   # HTTP client
  flutter_secure_storage: ^9.0.0 # Secure storage
  shimmer: ^3.0.0               # Loading effects
  cached_network_image: ^3.3.1  # Image caching
  google_fonts: ^6.1.0          # Typography
```

## 🧪 Testing

### Run tests:
```bash
flutter test
```

### Run with specific device:
```bash
flutter run -d <device_id>
```

### Build APK:
```bash
flutter build apk --release
```

### Build iOS:
```bash
flutter build ios --release
```

## 📱 Screenshots

The app includes:
- ✅ Login & Registration screens
- ✅ Home screen with products
- ✅ Product detail view
- ✅ Shopping cart
- ✅ Checkout process
- ✅ Order history
- ✅ User profile
- ✅ Dark mode

## 🔧 Troubleshooting

### Connection Issues

If you can't connect to the backend:

1. Check if backend is running
2. Verify the base URL in `api_constants.dart`
3. For Android emulator, use `10.0.2.2` instead of `localhost`
4. Check firewall settings

### Build Issues

```bash
flutter clean
flutter pub get
flutter run
```

### iOS Specific

Update your `Info.plist` for HTTP connections (development only):

```xml
<key>NSAppTransportSecurity</key>
<dict>
    <key>NSAllowsArbitraryLoads</key>
    <true/>
</dict>
```

## 🤝 Contributing

This is a frontend-only project. To contribute:

1. Fork the project
2. Create your feature branch
3. Commit your changes
4. Push to the branch
5. Open a Pull Request

## 📄 License

This project is open source and available for educational purposes.

## 👨‍💻 Developer Notes

### Code Style
- Follow Dart naming conventions
- Use meaningful variable names
- Add comments for complex logic
- Keep widgets small and reusable

### Best Practices
- Handle all error states
- Show loading indicators
- Validate user input
- Use proper state management
- Cache images and data
- Test on multiple devices

## 🆘 Support

For issues or questions:
1. Check the troubleshooting section
2. Review API integration guide
3. Check Flutter documentation
4. Review Riverpod documentation

## 🎯 Future Enhancements

- [ ] Product ratings and reviews
- [ ] Wishlist functionality
- [ ] Payment gateway integration
- [ ] Push notifications
- [ ] Social media sharing
- [ ] Multi-language support
- [ ] Advanced search filters
- [ ] Product recommendations

---

**Built with ❤️ using Flutter**
