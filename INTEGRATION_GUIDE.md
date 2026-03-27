# Flutter E-Commerce Backend Integration Guide

## 🔗 Backend Connection

Your Flutter app is now configured to connect to your Node.js/Express backend running on **port 5000**.

### API Base URLs (Already configured in `lib/core/constants/api_constants.dart`)

```dart
// For Android Emulator
static const String baseUrl = 'http://10.0.2.2:5000';

// For iOS Simulator
// static const String baseUrl = 'http://localhost:5000';

// For Physical Device (use your computer's IP)
// static const String baseUrl = 'http://192.168.x.x:5000';
```

---

## 📋 Pre-Flight Checklist

### ✅ Backend Setup
1. **Start your backend server:**
   ```bash
   cd ecommerce-backend
   npm start
   ```

2. **Verify backend is running:**
   ```bash
   # Should see: Server running on port 5000
   ```

3. **Test backend API (optional):**
   ```bash
   # Test health check
   curl http://localhost:5000/api/health
   ```

### ✅ Flutter App Setup
1. **Install dependencies:**
   ```bash
   cd ecommerce_frontend
   flutter pub get
   ```

2. **Run the app:**
   ```bash
   # For Android Emulator
   flutter run

   # For specific device
   flutter devices
   flutter run -d <device-id>
   ```

---

## 🧪 Testing the Integration

### 1️⃣ Test Authentication Flow

**Register New User:**
1. Open the app (should show Login screen)
2. Tap "Don't have an account? Register"
3. Fill in:
   - Name: "John Doe"
   - Email: "john@example.com"
   - Phone: "1234567890"
   - Password: "password123"
   - Confirm Password: "password123"
4. Tap "Create Account"
5. **Expected:** Successful registration → Auto login → Home screen

**Login Existing User:**
1. Enter email and password
2. Tap "Login"
3. **Expected:** Token saved → Navigate to Home screen

**Auto-Login:**
1. Close and reopen the app
2. **Expected:** Automatically logs in if token exists

**Logout:**
1. Navigate to Profile tab (bottom navigation)
2. Scroll down and tap "Logout"
3. **Expected:** Token cleared → Navigate to Login screen

---

### 2️⃣ Test Product Browsing

**View Products:**
1. On Home screen, you should see a grid of products
2. **Expected:** Products loaded from backend API
3. Check: Product images, names, and prices displayed correctly

**Search Products:**
1. Tap the search bar at the top
2. Type a product name (e.g., "shirt")
3. **Expected:** Real-time filtering of products

**Filter by Category:**
1. Scroll the horizontal category chips
2. Tap a category (e.g., "Electronics")
3. **Expected:** Products filtered by selected category

**View Product Detail:**
1. Tap any product card
2. **Expected:** Navigate to Product Detail screen
3. Check: Full description, price, and "Add to Cart" button visible

---

### 3️⃣ Test Shopping Cart

**Add to Cart:**
1. From Product Detail screen, tap "Add to Cart"
2. **Expected:** Success snackbar → Item added to backend cart
3. Navigate to Cart tab (bottom navigation)
4. **Expected:** Item appears in cart list

**Update Quantity:**
1. In Cart screen, tap + or - buttons
2. **Expected:** Quantity updated in backend → Total price recalculated

**Remove from Cart:**
1. Tap the delete icon on a cart item
2. Confirm deletion
3. **Expected:** Item removed from backend cart

**Empty Cart:**
1. Remove all items from cart
2. **Expected:** "Your cart is empty" message with shopping illustration

---

### 4️⃣ Test Checkout Flow

**Place Order:**
1. Add items to cart
2. Navigate to Cart screen
3. Tap "Checkout" button
4. Fill in shipping address:
   - Address: "123 Main St, City, Country"
   - Phone: "1234567890"
   - Notes: "Please call before delivery" (optional)
5. Tap "Place Order"
6. **Expected:** Order created → Navigate to Order Success screen

**View Order Confirmation:**
1. On Order Success screen, check order number displayed
2. Tap "View Order Details"
3. **Expected:** Navigate to Order Detail screen

---

### 5️⃣ Test Order History

**View Orders:**
1. Navigate to Orders tab (bottom navigation)
2. **Expected:** List of all orders sorted by date (newest first)
3. Check: Order number, date, status, and total price

**View Order Details:**
1. Tap any order card
2. **Expected:** Navigate to Order Detail screen
3. Check: Order items, shipping address, payment method, total

**Cancel Order:**
1. In Order Detail screen, tap "Cancel Order"
2. Confirm cancellation
3. **Expected:** Order status updated to "Cancelled"

---

## 🐛 Troubleshooting

### Issue: "Connection refused" or "Network error"

**Solutions:**
1. **Check backend is running:**
   ```bash
   # In backend directory
   npm start
   ```

2. **Verify port 5000 is correct:**
   - Check `ecommerce-backend/server.js` or `app.js` for port number
   - Update `lib/core/constants/api_constants.dart` if different

3. **For Android Emulator:**
   - Use `http://10.0.2.2:5000` (NOT `localhost`)
   - This is already set in the code

4. **For iOS Simulator:**
   - Change baseUrl to `http://localhost:5000`

5. **For Physical Device:**
   - Find your computer's IP: `ipconfig` (Windows) or `ifconfig` (Mac/Linux)
   - Change baseUrl to `http://YOUR_IP:5000`
   - Make sure device and computer are on same WiFi network

### Issue: "No products showing"

**Solutions:**
1. **Check backend has seeded data:**
   ```bash
   # In backend directory
   npm run seed
   # or
   node seed.js
   ```

2. **Check backend response format:**
   - Open browser: `http://localhost:5000/api/products`
   - Should return: `{ success: true, data: [...products...] }`

### Issue: "Login failed" or "Token not saved"

**Solutions:**
1. **Check backend auth endpoints:**
   ```bash
   curl -X POST http://localhost:5000/api/auth/login \
     -H "Content-Type: application/json" \
     -d '{"email":"test@example.com","password":"password123"}'
   ```

2. **Verify token storage:**
   - Tokens are saved using `flutter_secure_storage`
   - Check `lib/services/storage_service.dart` for implementation

3. **Check response format:**
   - Backend should return: `{ success: true, data: { user: {...}, accessToken: "...", refreshToken: "..." } }`

### Issue: "Images not loading"

**Solutions:**
1. **Check image URLs in backend:**
   - Images should be full URLs (e.g., `https://example.com/image.jpg`)
   - Or relative URLs that backend serves (e.g., `/uploads/product.jpg`)

2. **If using relative URLs:**
   - Update image URL in `lib/widgets/product_card.dart`:
   ```dart
   imageUrl: '${ApiConstants.baseUrl}${product.imageUrl}',
   ```

### Issue: "Cart not syncing"

**Solutions:**
1. **Check authentication:**
   - Cart requires user to be logged in
   - Token must be valid

2. **Check backend cart endpoints:**
   ```bash
   curl http://localhost:5000/api/cart \
     -H "Authorization: Bearer YOUR_TOKEN"
   ```

3. **Check cart response format:**
   - Backend should return: `{ success: true, data: { items: [...], totalPrice: 0, totalQuantity: 0 } }`

---

## 🔑 API Endpoints Reference

All endpoints are already configured in `lib/core/constants/api_constants.dart`:

### Authentication
- `POST /api/auth/register` - Register new user
- `POST /api/auth/login` - Login user
- `POST /api/auth/logout` - Logout user
- `GET /api/auth/me` - Get current user
- `POST /api/auth/refresh` - Refresh access token

### Products
- `GET /api/products` - Get all products
- `GET /api/products/:id` - Get product by ID
- `GET /api/products/search?q=query` - Search products
- `GET /api/products/category/:categoryId` - Get products by category

### Categories
- `GET /api/categories` - Get all categories
- `GET /api/categories/root` - Get top-level categories only

### Cart
- `GET /api/cart` - Get user's cart
- `POST /api/cart/add` - Add item to cart
  ```json
  { "productId": "123", "quantity": 1 }
  ```
- `PUT /api/cart/update` - Update item quantity
  ```json
  { "productId": "123", "quantity": 2 }
  ```
- `DELETE /api/cart/remove/:productId` - Remove item from cart
- `DELETE /api/cart/clear` - Clear cart

### Orders
- `GET /api/orders/my-orders` - Get user's orders
- `GET /api/orders/:id` - Get order by ID
- `POST /api/orders` - Create new order
  ```json
  {
    "shippingAddress": {
      "street": "123 Main St",
      "phone": "1234567890",
      "notes": "Optional notes"
    },
    "paymentMethod": "cash_on_delivery"
  }
  ```
- `PUT /api/orders/:id/cancel` - Cancel order

---

## 📱 Platform-Specific Configuration

### Android (Already Configured ✅)
- Base URL: `http://10.0.2.2:5000`
- No additional setup needed

### iOS (If testing on iOS)
1. **Update base URL:**
   ```dart
   // In lib/core/constants/api_constants.dart
   static const String baseUrl = 'http://localhost:5000';
   ```

2. **Allow localhost networking:**
   - iOS Simulator allows localhost by default
   - No additional configuration needed

### Physical Device (Android/iOS)
1. **Find your computer's IP address:**
   ```bash
   # Windows
   ipconfig
   # Look for "IPv4 Address" under your active network

   # Mac/Linux
   ifconfig
   # Look for "inet" under your active network
   ```

2. **Update base URL:**
   ```dart
   // In lib/core/constants/api_constants.dart
   static const String baseUrl = 'http://YOUR_IP_ADDRESS:5000';
   // Example: 'http://192.168.1.100:5000'
   ```

3. **Ensure same network:**
   - Both device and computer must be on the same WiFi

4. **Update backend to allow connections:**
   ```javascript
   // In your backend (server.js or app.js)
   app.listen(5000, '0.0.0.0', () => {
     console.log('Server running on port 5000');
   });
   ```

---

## ✅ Success Checklist

After testing all features, you should have:

- [ ] Successfully registered a new user
- [ ] Logged in and out
- [ ] Auto-login works on app restart
- [ ] Products load and display correctly
- [ ] Search functionality works
- [ ] Category filtering works
- [ ] Product detail page displays full information
- [ ] Add to cart works
- [ ] Cart updates (quantity +/-)
- [ ] Remove from cart works
- [ ] Cart total calculates correctly
- [ ] Checkout creates order successfully
- [ ] Order success page shows order details
- [ ] Order history displays all orders
- [ ] Order detail page shows complete information
- [ ] Cancel order works
- [ ] Profile displays user information
- [ ] Logout clears session

---

## 🚀 Next Steps

Once integration is working:

1. **Test error scenarios:**
   - Invalid credentials
   - Network timeout
   - Invalid product ID
   - Empty cart checkout

2. **Add features:**
   - Order tracking with status updates
   - Product reviews and ratings
   - Wishlist functionality
   - Multiple shipping addresses
   - Payment gateway integration

3. **Performance optimization:**
   - Implement pagination for products
   - Add image caching optimization
   - Optimize API calls (debounce search)

4. **Production readiness:**
   - Add proper error logging
   - Implement analytics
   - Add crash reporting (Firebase Crashlytics)
   - Setup CI/CD pipeline

---

## 📞 Need Help?

If you encounter any issues:

1. **Check console logs:**
   ```bash
   # Flutter console will show API errors
   flutter run --verbose
   ```

2. **Check backend logs:**
   - Look at your backend console for API request logs

3. **Common files to check:**
   - `lib/core/constants/api_constants.dart` - API endpoints
   - `lib/services/api_service.dart` - HTTP client configuration
   - `lib/services/auth_service.dart` - Authentication logic
   - `lib/providers/*_provider.dart` - State management

Happy coding! 🎉
