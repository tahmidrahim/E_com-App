// lib/data/cart_data.dart
import '../screens/home_screen.dart'; // Access to Product class

class CartItem {
  final Product product;
  final int quantity;

  CartItem({required this.product, required this.quantity});
}

// This list stores items globally across the app
List<CartItem> globalCart = [];
