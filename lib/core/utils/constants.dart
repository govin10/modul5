class AppConstants {
  // App Info
  static const String appName = 'MJ Print';
  static const String appVersion = '1.0.0';
  
  // API Endpoints
  static const String baseUrl = 'https://jsonplaceholder.typicode.com';
  static const String productsEndpoint = '/products';
  static const String usersEndpoint = '/users';
  static const String postsEndpoint = '/posts';
  
  // Storage Keys
  static const String authTokenKey = 'auth_token';
  static const String userDataKey = 'user_data';
  static const String themeModeKey = 'theme_mode';
  static const String cartItemsKey = 'cart_items';
  static const String locationProviderKey = 'location_provider';
  
  // Default Values
  static const double defaultProductPrice = 0.0;
  static const int defaultQuantity = 1;
  static const String defaultCurrency = 'Rp';
  
  // Order Status
  static const String orderPending = 'pending';
  static const String orderProcessing = 'processing';
  static const String orderShipped = 'shipped';
  static const String orderDelivered = 'delivered';
  static const String orderCancelled = 'cancelled';
  
  // Location
  static const double defaultLatitude = -7.250445;
  static const double defaultLongitude = 112.768845;
  static const String defaultAddress = 'Malang, Jawa Timur';
  
  // Colors
  static const int primaryColor = 0xFF2196F3;
  static const int secondaryColor = 0xFF03A9F4;
  static const int accentColor = 0xFF00BCD4;
  static const int successColor = 0xFF4CAF50;
  static const int warningColor = 0xFFFF9800;
  static const int errorColor = 0xFFF44336;
  
  // Font Sizes
  static const double fontSizeSmall = 12.0;
  static const double fontSizeMedium = 14.0;
  static const double fontSizeLarge = 16.0;
  static const double fontSizeXLarge = 18.0;
  static const double fontSizeXXLarge = 20.0;
  
  // Spacing
  static const double spacingSmall = 8.0;
  static const double spacingMedium = 16.0;
  static const double spacingLarge = 24.0;
  static const double spacingXLarge = 32.0;
}

class SupabaseConstants {
  static const String supabaseUrl = 'https://your-project.supabase.co';
  static const String supabaseAnonKey = 'your-anon-key';
  
  // Table Names
  static const String usersTable = 'users';
  static const String productsTable = 'products';
  static const String ordersTable = 'orders';
  static const String cartItemsTable = 'cart_items';
  static const String locationsTable = 'locations';
}

class HiveConstants {
  static const String settingsBox = 'settings';
  static const String cartBox = 'cart';
  static const String productsBox = 'products';
  static const String ordersBox = 'orders';
}