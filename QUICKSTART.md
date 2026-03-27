# 🚀 Quick Setup Guide

## Step 1: Install Dependencies

```bash
cd ecommerce_frontend
flutter pub get
```

## Step 2: Configure Backend URL

Open `lib/core/constants/api_constants.dart` and update:

```dart
static const String baseUrl = 'http://YOUR_BACKEND_URL:PORT';
```

**Important:** Use the correct URL based on your setup:
- **Android Emulator:** `http://10.0.2.2:3000` (if backend runs on localhost:3000)
- **iOS Simulator:** `http://localhost:3000`
- **Physical Device:** `http://YOUR_COMPUTER_IP:3000`

## Step 3: Run the App

```bash
flutter run
```

## 📝 Next Steps

1. ✅ The app will start with the login screen
2. ✅ Register a new account or login with existing credentials
3. ✅ Browse products, add to cart, and place orders
4. ✅ Toggle dark mode in the profile screen

## 🔍 Testing Without Backend

If you don't have the backend running yet, you'll see error messages. The app handles all error states gracefully with:
- Error messages in snackbars
- Retry buttons
- Empty state screens

## 🛠️ Common Commands

```bash
# Clean build
flutter clean

# Get dependencies
flutter pub get

# Run in debug mode
flutter run

# Run in release mode
flutter run --release

# Build APK
flutter build apk

# Check for issues
flutter doctor
```

## 📦 Features Implemented

✅ **Authentication:** Login, Register, Auto-login, Logout  
✅ **Products:** List, Search, Filter by category, Detail view  
✅ **Cart:** Add/Remove items, Update quantity, View total  
✅ **Orders:** Checkout, Order history, Order details  
✅ **Profile:** User info, Dark mode toggle, Settings  
✅ **UI/UX:** Material 3, Shimmer loading, Pull-to-refresh  

## 🎨 Customization

### Change App Colors
Edit `lib/core/theme/colors.dart`

### Change App Name
Edit `pubspec.yaml`:
```yaml
name: your_app_name
description: Your app description
```

### Add App Icon
1. Add your icon to `assets/icon/app_icon.png`
2. Use `flutter_launcher_icons` package

### Change Fonts
Edit `lib/core/theme/app_theme.dart` and modify `GoogleFonts`

## 💡 Tips

1. **Hot Reload:** Press `r` in terminal or save files for instant updates
2. **Hot Restart:** Press `R` for full app restart
3. **Debug Mode:** Shows performance overlay and debug banner
4. **Release Mode:** Optimized for production

## 🐛 Troubleshooting

### "Cannot connect to backend"
- Check backend is running
- Verify API URL is correct
- Check firewall settings
- For emulator, use `10.0.2.2` not `localhost`

### "Build failed"
```bash
flutter clean
flutter pub get
flutter run
```

### "Package not found"
```bash
flutter pub cache repair
flutter pub get
```

## 📱 Test on Different Devices

```bash
# List available devices
flutter devices

# Run on specific device
flutter run -d <device-id>

# Run on Chrome (web)
flutter run -d chrome

# Run on all connected devices
flutter run -d all
```

## 🎯 Ready to Deploy?

### Android
```bash
flutter build apk --release
# Output: build/app/outputs/flutter-apk/app-release.apk
```

### iOS
```bash
flutter build ios --release
# Then open in Xcode for signing
```

---

**Need help?** Check the main README.md for detailed documentation.
