# eStore - Flutter E-Commerce Application

A production-ready Flutter e-commerce application with clean architecture, following industry best practices.

## 🏗️ Project Structure

```
lib/
├── app.dart                          # Root app widget with providers
├── main.dart                         # Application entry point
├── core/                             # Core utilities and configurations
│   ├── constants/
│   │   ├── api_constants.dart       # API endpoints and URLs
│   │   └── app_constants.dart       # App-wide constants
│   ├── theme/
│   │   ├── app_colors.dart          # Color palette
│   │   └── app_theme.dart           # Theme configuration
│   └── utils/
│       └── logger.dart              # Logging utility
├── data/                            # Data layer
│   ├── models/
│   │   └── product_model.dart       # Product data model
│   └── repositories/
│       └── product_repository.dart   # API calls and data fetching
├── providers/                        # State management (Provider)
│   └── product_provider.dart        # Product state management
├── screens/                          # UI screens
│   ├── home/
│   │   └── home_screen.dart         # Product listing screen
│   └── product_detail/
│       └── product_detail_screen.dart # Product details screen
└── widgets/                          # Reusable UI components
    ├── common/
    │   ├── custom_app_bar.dart      # Custom app bar widget
    │   ├── empty_state_widget.dart  # Empty state display
    │   ├── error_widget.dart        # Error display widget
    │   └── loading_widget.dart      # Loading indicator
    └── product/
        ├── category_chip_list.dart  # Category filter chips
        ├── product_card.dart        # Product card widget
        └── product_grid.dart        # Product grid layout
```

## 🎯 Architecture Pattern

This project follows **Clean Architecture** principles with clear separation of concerns:

### **Core Layer**
- Contains app-wide constants, theme configuration, and utilities
- No dependencies on other layers
- Reusable across different features

### **Data Layer**
- **Models**: Plain Dart classes representing API responses
- **Repositories**: Handle all API calls and data operations
- Converts raw data into models
- Centralized error handling

### **Provider Layer (State Management)**
- Uses Provider package for state management
- Manages business logic and UI state
- Communicates with repositories
- Notifies UI of state changes

### **Presentation Layer**
- **Screens**: Full-page views representing app routes
- **Widgets**: Reusable UI components
- Only concerned with displaying data and handling user interactions

## 🔑 Key Features

✅ **Clean Architecture** - Separation of concerns with clear boundaries  
✅ **State Management** - Provider pattern for reactive UI  
✅ **Reusable Components** - DRY principle with widget composition  
✅ **Standardized API** - Centralized API configuration for easy expansion  
✅ **Error Handling** - Graceful error states with retry mechanisms  
✅ **Loading States** - User-friendly loading indicators  
✅ **Empty States** - Informative empty state displays  
✅ **Pull-to-Refresh** - Refresh product list with swipe gesture  
✅ **Category Filtering** - Filter products by category  
✅ **Image Caching** - Optimized image loading with cache  
✅ **Responsive UI** - Material Design 3 with custom theme  
✅ **Navigation Drawer** - Easy access to app sections  
✅ **Product Details** - Detailed product view with hero animations  

## 📦 Dependencies

```yaml
dependencies:
  flutter:
    sdk: flutter
  http: ^1.1.0                    # HTTP client for API calls
  provider: ^6.1.1                # State management
  cached_network_image: ^3.3.0   # Image caching
  flutter_svg: ^2.0.9             # SVG support (future use)
  intl: ^0.19.0                   # Internationalization & formatting
```

## 🚀 Getting Started

### Prerequisites
- Flutter SDK 3.9.2 or higher
- Dart SDK
- iOS Simulator / Android Emulator / Physical Device

### Installation

1. **Clone the repository**
   ```bash
   cd /path/to/estore
   ```

2. **Install dependencies**
   ```bash
   flutter pub get
   ```

3. **Run the app**
   ```bash
   flutter run
   ```

## 🎨 Design Patterns Used

### 1. **Repository Pattern**
   - Abstracts data sources from business logic
   - Makes API calls testable and mockable
   - Centralized data access

### 2. **Provider Pattern**
   - Reactive state management
   - Dependency injection
   - Scoped state access

### 3. **Widget Composition**
   - Small, reusable widgets
   - Single responsibility principle
   - Better maintainability

### 4. **Separation of Concerns**
   - Clear layer boundaries
   - Each layer has specific responsibilities
   - Easy to test and modify

## 📱 Screens

### Home Screen
- Displays product grid
- Category filtering
- Pull-to-refresh
- Search icon (coming soon)
- Cart icon (coming soon)
- Navigation drawer

### Product Detail Screen
- Product image with hero animation
- Product title, price, rating
- Category badge
- Full description
- Add to cart button
- Add to wishlist button

## 🔮 Future Enhancements

The structure is prepared for:
- **Authentication** - User login/register (API endpoints ready)
- **Shopping Cart** - Add/remove items, checkout
- **Wishlist** - Save favorite products
- **User Profile** - User information and orders
- **Search** - Search products by name/description
- **Filters & Sort** - Advanced filtering and sorting
- **Payment Integration** - Checkout process
- **Order History** - View past orders
- **Reviews** - User reviews and ratings

## 🌐 API Integration

### Base URL
```
https://fakestoreapi.com
```

### Endpoints Used
- `GET /products` - Fetch all products
- `GET /products/{id}` - Fetch single product
- `GET /products/category/{category}` - Fetch by category

### Prepared Endpoints (for future)
- `POST /auth/login` - User authentication
- `POST /users` - User registration
- `GET /carts` - Fetch carts
- `GET /carts/user/{id}` - User's cart

## 🧪 Testing

The architecture makes testing straightforward:

- **Unit Tests**: Test repositories and providers
- **Widget Tests**: Test individual widgets
- **Integration Tests**: Test complete user flows

```bash
flutter test
```

## 📄 Code Quality

- ✅ Follows Flutter/Dart style guide
- ✅ Comprehensive documentation
- ✅ Meaningful variable names
- ✅ DRY principle
- ✅ SOLID principles
- ✅ Null safety enabled

## 🤝 Contributing

When adding new features:
1. Follow the existing folder structure
2. Create models for new data types
3. Add repositories for data operations
4. Create providers for state management
5. Build reusable widgets
6. Document your code

## 📞 Support

For issues or questions, please create an issue in the repository.

---

**Built with ❤️ using Flutter**
