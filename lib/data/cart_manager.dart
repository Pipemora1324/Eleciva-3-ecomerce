import '../models/cart_item.dart';
import '../models/product.dart';

class CartManager {
  CartManager._internal();
  static final CartManager _instance = CartManager._internal();
  factory CartManager() => _instance;

  final List<CartItem> _items = [];

  List<CartItem> get items => List.unmodifiable(_items);

  int get totalItemCount =>
      _items.fold(0, (sum, item) => sum + item.quantity);

  double get totalPrice =>
      _items.fold(0.0, (sum, item) => sum + item.totalPrice);

  void addProduct(Product product) {
    final existingIndex =
        _items.indexWhere((item) => item.product.id == product.id);
    if (existingIndex >= 0) {
      _items[existingIndex].quantity++;
    } else {
      _items.add(CartItem(product: product));
    }
  }

  void removeItem(int productId) {
    _items.removeWhere((item) => item.product.id == productId);
  }

  void decrementQuantity(int productId) {
    final index =
        _items.indexWhere((item) => item.product.id == productId);
    if (index >= 0) {
      if (_items[index].quantity > 1) {
        _items[index].quantity--;
      } else {
        _items.removeAt(index);
      }
    }
  }

  void clearCart() {
    _items.clear();
  }

  bool containsProduct(int productId) {
    return _items.any((item) => item.product.id == productId);
  }
}