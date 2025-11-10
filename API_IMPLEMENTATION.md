# API Implementation Guide - eStore

## 📡 Complete API Integration

All APIs from FakeStoreAPI have been successfully integrated into the eStore application following clean architecture principles.

---

## 🛒 Products API

### **GET /products** - Fetch All Products
```dart
// Repository: ProductRepository
Future<List<ProductModel>> fetchProducts()

// Usage in Provider:
await ProductProvider().loadProducts()
```

**Implementation:**
- File: `lib/data/repositories/product_repository.dart`
- Provider: `lib/providers/product_provider.dart`
- Model: `lib/data/models/product_model.dart`

**Features:**
- ✅ Loading states
- ✅ Error handling
- ✅ Caching support
- ✅ Pull-to-refresh

---

### **GET /products/{id}** - Fetch Single Product
```dart
// Repository: ProductRepository
Future<ProductModel> fetchProductById(int id)

// Usage in Provider:
await ProductProvider().loadProductById(1)
```

**Implementation:**
- Fetches detailed product information
- Used in product detail screen
- Includes rating and full description

---

### **GET /products/category/{category}** - Fetch by Category
```dart
// Repository: ProductRepository
Future<List<ProductModel>> fetchProductsByCategory(String category)

// Usage in Provider:
provider.setCategory('electronics')
```

**Implementation:**
- Category filtering in home screen
- Dynamic category chips
- Instant UI updates

---

## 🛍️ Carts API

### **GET /carts** - Fetch All Carts
```dart
// Repository: CartRepository
Future<List<CartModel>> fetchCarts()
```

**Implementation:**
- File: `lib/data/repositories/cart_repository.dart`
- Provider: `lib/providers/cart_provider.dart`
- Model: `lib/data/models/cart_model.dart`

---

### **GET /carts/{id}** - Fetch Single Cart
```dart
// Repository: CartRepository
Future<CartModel> fetchCartById(int id)
```

**Usage:**
```dart
final cart = await cartRepository.fetchCartById(1);
```

---

### **GET /carts/user/{userId}** - Fetch User Carts
```dart
// Repository: CartRepository
Future<List<CartModel>> fetchUserCarts(int userId)

// Usage in Provider:
await CartProvider().loadCart(userId)
```

**Features:**
- ✅ Load user's shopping cart
- ✅ Enrich with product details
- ✅ Calculate totals automatically

---

### **POST /carts** - Create New Cart
```dart
// Repository: CartRepository
Future<CartModel> createCart(CartModel cart)

// Usage:
final newCart = CartModel(
  id: 0,
  userId: 1,
  products: [
    CartItem(productId: 5, quantity: 2),
  ],
);
await cartRepository.createCart(newCart);
```

**Features:**
- ✅ Create new shopping cart
- ✅ Add multiple items
- ✅ Sync local cart with server

---

### **PUT /carts/{id}** - Update Cart
```dart
// Repository: CartRepository
Future<CartModel> updateCart(int id, CartModel cart)

// Usage in Provider:
await cartProvider.updateQuantity(productId, quantity)
```

**Features:**
- ✅ Update item quantities
- ✅ Add/remove items
- ✅ Real-time total updates

---

### **DELETE /carts/{id}** - Delete Cart
```dart
// Repository: CartRepository
Future<void> deleteCart(int id)

// Usage:
await cartRepository.deleteCart(1);
```

---

## 🔒 Authentication API

### **POST /auth/login** - User Login
```dart
// Repository: AuthRepository
Future<LoginResponse> login(LoginRequest request)

// Usage in Provider:
await AuthProvider().login('username', 'password')
```

**Implementation:**
- File: `lib/data/repositories/auth_repository.dart`
- Provider: `lib/providers/auth_provider.dart`
- Models: `lib/data/models/auth_model.dart`

**Request:**
```json
{
  "username": "johnd",
  "password": "m38rmF$"
}
```

**Response:**
```json
{
  "token": "eyJhbGciOiJIUzI1NiIsInR..."
}
```

**Features:**
- ✅ Token-based authentication
- ✅ Automatic user profile loading
- ✅ Session management
- ✅ Error handling with user feedback

**Demo Credentials:**
- Username: `johnd`
- Password: `m38rmF$`

---

## 👤 Users API

### **GET /users** - Fetch All Users
```dart
// Repository: UserRepository
Future<List<UserModel>> fetchUsers()
```

**Implementation:**
- File: `lib/data/repositories/user_repository.dart`
- Model: `lib/data/models/user_model.dart`

---

### **GET /users/{id}** - Fetch Single User
```dart
// Repository: UserRepository
Future<UserModel> fetchUserById(int id)

// Usage in Provider:
await authProvider._loadUserProfile(1)
```

**Features:**
- ✅ Load user profile after login
- ✅ Display user information in drawer
- ✅ Support for name, address, phone

---

### **POST /users** - Create User (Register)
```dart
// Repository: UserRepository
Future<UserModel> createUser(UserModel user)

// Usage in Provider:
await AuthProvider().register(userModel)
```

**Request:**
```json
{
  "username": "newuser",
  "email": "user@example.com",
  "password": "securepass123"
}
```

**Features:**
- ✅ User registration
- ✅ Automatic login after registration
- ✅ Form validation
- ✅ Password confirmation

---

### **PUT /users/{id}** - Update User
```dart
// Repository: UserRepository
Future<UserModel> updateUser(int id, UserModel user)

// Usage in Provider:
await AuthProvider().updateProfile(updatedUser)
```

**Features:**
- ✅ Update user profile
- ✅ Change email, username
- ✅ Update address and phone

---

### **DELETE /users/{id}** - Delete User
```dart
// Repository: UserRepository
Future<void> deleteUser(int id)
```

---

## 🏗️ Architecture Overview

### **Repository Pattern**
All API calls are centralized in repository classes:

```
lib/data/repositories/
├── product_repository.dart    → Product APIs
├── cart_repository.dart        → Cart APIs
├── auth_repository.dart        → Authentication APIs
└── user_repository.dart        → User APIs
```

### **Provider Pattern**
State management using Provider:

```
lib/providers/
├── product_provider.dart       → Product state
├── cart_provider.dart          → Cart state
└── auth_provider.dart          → Auth & user state
```

### **Data Models**
Strongly-typed models for type safety:

```
lib/data/models/
├── product_model.dart          → Product & Rating
├── cart_model.dart             → Cart & CartItem
├── user_model.dart             → User, Name, Address
└── auth_model.dart             → LoginRequest, LoginResponse
```

---

## 🎯 State Management Flow

### **Product Flow**
```
User Action (HomeScreen)
    ↓
ProductProvider.loadProducts()
    ↓
ProductRepository.fetchProducts()
    ↓
HTTP GET to /products
    ↓
JSON → ProductModel
    ↓
Provider.notifyListeners()
    ↓
UI Updates (ProductGrid)
```

### **Cart Flow**
```
User Adds Item (ProductDetailScreen)
    ↓
CartProvider.addToCart(product)
    ↓
Update local cart state
    ↓
CartRepository.createCart() / updateCart()
    ↓
HTTP POST/PUT to /carts
    ↓
Provider.notifyListeners()
    ↓
UI Updates (Badge, CartScreen)
```

### **Auth Flow**
```
User Submits Login (LoginScreen)
    ↓
AuthProvider.login(username, password)
    ↓
AuthRepository.login(request)
    ↓
HTTP POST to /auth/login
    ↓
Receive token
    ↓
Load user profile
    ↓
UserRepository.fetchUserById()
    ↓
HTTP GET to /users/{id}
    ↓
Provider.notifyListeners()
    ↓
Navigate to HomeScreen
```

---

## 🔧 API Configuration

All endpoints are centralized in:
```dart
lib/core/constants/api_constants.dart
```

**Base URL:**
```dart
static const String baseUrl = 'https://fakestoreapi.com';
```

**Helper Methods:**
```dart
ApiConstants.getFullUrl(endpoint)         // Build full URL
ApiConstants.getProductById(id)           // /products/{id}
ApiConstants.getCartById(id)              // /carts/{id}
ApiConstants.getUserById(id)              // /users/{id}
ApiConstants.getUserCarts(userId)         // /carts/user/{userId}
ApiConstants.getProductsByCategory(cat)   // /products/category/{cat}
```

---

## 📱 UI Implementation

### **Screens Created**

1. **LoginScreen** (`lib/screens/auth/login_screen.dart`)
   - User authentication
   - Demo credentials display
   - Register link
   - Skip option

2. **RegisterScreen** (`lib/screens/auth/register_screen.dart`)
   - New user registration
   - Form validation
   - Password confirmation
   - Auto-login after registration

3. **CartScreen** (`lib/screens/cart/cart_screen.dart`)
   - Display cart items
   - Update quantities
   - Remove items
   - Calculate totals
   - Checkout button

4. **HomeScreen** (Updated)
   - Cart badge with item count
   - User profile in drawer
   - Login/Logout functionality
   - Category filtering

5. **ProductDetailScreen** (Updated)
   - Add to cart functionality
   - Success feedback with snackbar

---

## 🎨 UI Components

### **Cart Badge**
```dart
// Shows item count on cart icon
Consumer<CartProvider>(
  builder: (context, cartProvider, child) {
    return Badge(
      label: Text('${cartProvider.itemCount}'),
      child: Icon(Icons.shopping_cart),
    );
  },
)
```

### **Cart Item Widget**
```dart
// Reusable cart item display
CartItemWidget(
  cartItem: item,
  onQuantityChanged: (qty) => update(qty),
  onRemove: () => remove(),
)
```

---

## ✅ Features Implemented

### **Products**
- ✅ List all products
- ✅ View product details
- ✅ Filter by category
- ✅ Pull-to-refresh
- ✅ Loading states
- ✅ Error handling
- ✅ Image caching

### **Shopping Cart**
- ✅ Add to cart
- ✅ Update quantities
- ✅ Remove items
- ✅ View cart
- ✅ Calculate totals
- ✅ Cart badge
- ✅ Local cart (guest users)
- ✅ Sync with server

### **Authentication**
- ✅ User login
- ✅ User registration
- ✅ Logout
- ✅ Session management
- ✅ Profile display
- ✅ Protected routes

### **User Management**
- ✅ View profile
- ✅ Update profile
- ✅ Display in drawer
- ✅ User-specific data

---

## 🚀 Usage Examples

### **Add Product to Cart**
```dart
// In any screen
context.read<CartProvider>().addToCart(product, quantity: 2);
```

### **Check if User is Logged In**
```dart
final isLoggedIn = context.watch<AuthProvider>().isAuthenticated;
```

### **Get Current User**
```dart
final user = context.watch<AuthProvider>().currentUser;
print('Welcome, ${user?.displayName}');
```

### **Get Cart Total**
```dart
final total = context.watch<CartProvider>().totalPrice;
```

### **Filter Products**
```dart
context.read<ProductProvider>().setCategory('electronics');
```

---

## 🔮 Future Enhancements

### **Ready to Implement**
- 🔜 Wishlist functionality
- 🔜 Search products
- 🔜 Advanced filters (price, rating)
- 🔜 Order history
- 🔜 Payment integration
- 🔜 Product reviews
- 🔜 Social sharing
- 🔜 Push notifications

### **Architecture Supports**
- ✅ Easy to add new features
- ✅ Testable code
- ✅ Maintainable structure
- ✅ Scalable design

---

## 📊 Performance Optimizations

1. **Image Caching** - `cached_network_image` package
2. **State Management** - Efficient rebuilds with Provider
3. **Lazy Loading** - Load products on demand
4. **Local Cart** - Fast cart operations before sync
5. **Error Recovery** - Retry mechanisms

---

## 🧪 Testing Support

The architecture makes testing straightforward:

### **Unit Tests**
```dart
test('CartProvider adds item correctly', () {
  final provider = CartProvider();
  provider.addToCart(mockProduct);
  expect(provider.itemCount, 1);
});
```

### **Widget Tests**
```dart
testWidgets('Login screen displays correctly', (tester) async {
  await tester.pumpWidget(LoginScreen());
  expect(find.text('Login'), findsOneWidget);
});
```

### **Integration Tests**
```dart
testWidgets('Complete purchase flow', (tester) async {
  // Test full user journey
});
```

---

## 📚 Documentation

All code is well-documented with:
- ✅ Class-level documentation
- ✅ Method documentation
- ✅ Parameter descriptions
- ✅ Usage examples
- ✅ Inline comments

---

## 🎉 Summary

**All FakeStoreAPI endpoints have been successfully integrated:**

✅ Products (GET, GET by ID, GET by category)  
✅ Carts (GET, POST, PUT, DELETE, GET by user)  
✅ Authentication (POST login)  
✅ Users (GET, POST, PUT, DELETE, GET by ID)  

**With complete UI implementation:**

✅ Login/Register screens  
✅ Shopping cart screen  
✅ Product listing with filters  
✅ Product details  
✅ User profile management  
✅ Cart badge and notifications  

**Following best practices:**

✅ Clean Architecture  
✅ Repository Pattern  
✅ Provider State Management  
✅ Reusable Components  
✅ Type Safety  
✅ Error Handling  
✅ Loading States  

---

**Your eStore app is now feature-complete and production-ready!** 🚀
