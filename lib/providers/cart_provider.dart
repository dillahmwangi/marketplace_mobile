import 'package:flutter/material.dart';
import '../services/api_service.dart';

class CartItem {
  final int id;
  final int productId;
  final String productName;
  final String productImage;
  final double unitPrice;
  final int quantity;
  final double total;

  CartItem({
    required this.id,
    required this.productId,
    required this.productName,
    required this.productImage,
    required this.unitPrice,
    required this.quantity,
    required this.total,
  });

  factory CartItem.fromJson(Map<String, dynamic> json) {
    return CartItem(
      id: json['id'],
      productId: json['product_id'],
      productName: json['product']['title'] ?? '',
      productImage: json['product']['image_path'] ?? '',
      unitPrice: double.parse(json['unit_price'].toString()),
      quantity: json['quantity'],
      total: double.parse(json['total'].toString()),
    );
  }
}

class CartProvider with ChangeNotifier {
  final ApiService _apiService = ApiService();

  bool _isLoading = false;
  List<CartItem> _items = [];
  double _total = 0.0;
  int _itemCount = 0;
  String? _error;

  bool get isLoading => _isLoading;
  List<CartItem> get items => _items;
  double get total => _total;
  int get itemCount => _itemCount;
  String? get error => _error;
  bool get isEmpty => _items.isEmpty;

  CartProvider() {
    loadCart();
  }

  Future<void> loadCart() async {
    _isLoading = true;
    _error = null;
    notifyListeners();

    try {
      final response = await _apiService.getCart();

      if (response['success'] == true) {
        final cartData = response['data'];
        _items = (cartData['items'] as List)
            .map((item) => CartItem.fromJson(item))
            .toList();
        _total = double.parse(cartData['total_value'].toString());
        _itemCount = cartData['total_items'] ?? _calculateItemCount();
        _error = null;
      } else {
        _error = response['message'] ?? 'Failed to load cart';
      }
    } catch (e) {
      _error = e.toString();
    }

    _isLoading = false;
    notifyListeners();
  }

  int _calculateItemCount() {
    return _items.fold(0, (sum, item) => sum + item.quantity);
  }

  Future<bool> addToCart(int productId, int quantity) async {
    _isLoading = true;
    _error = null;
    notifyListeners();

    try {
      final response = await _apiService.addToCart(productId, quantity);

      if (response['success'] == true) {
        await loadCart(); // Reload cart to get updated data
        _error = null;
        _isLoading = false;
        notifyListeners();
        return true;
      } else {
        _error = response['message'] ?? 'Failed to add item to cart';
        _isLoading = false;
        notifyListeners();
        return false;
      }
    } catch (e) {
      _error = e.toString();
      _isLoading = false;
      notifyListeners();
      return false;
    }
  }

  Future<bool> updateCartItem(int itemId, int quantity) async {
    if (quantity <= 0) {
      return removeFromCart(itemId);
    }

    _isLoading = true;
    _error = null;
    notifyListeners();

    try {
      final response = await _apiService.updateCartItem(itemId, quantity);

      if (response['success'] == true) {
        await loadCart(); // Reload cart to get updated data
        _error = null;
        _isLoading = false;
        notifyListeners();
        return true;
      } else {
        _error = response['message'] ?? 'Failed to update cart item';
        _isLoading = false;
        notifyListeners();
        return false;
      }
    } catch (e) {
      _error = e.toString();
      _isLoading = false;
      notifyListeners();
      return false;
    }
  }

  Future<bool> removeFromCart(int itemId) async {
    _isLoading = true;
    _error = null;
    notifyListeners();

    try {
      final response = await _apiService.removeFromCart(itemId);

      if (response['success'] == true) {
        await loadCart(); // Reload cart to get updated data
        _error = null;
        _isLoading = false;
        notifyListeners();
        return true;
      } else {
        _error = response['message'] ?? 'Failed to remove item from cart';
        _isLoading = false;
        notifyListeners();
        return false;
      }
    } catch (e) {
      _error = e.toString();
      _isLoading = false;
      notifyListeners();
      return false;
    }
  }

  Future<bool> clearCart() async {
    _isLoading = true;
    _error = null;
    notifyListeners();

    try {
      final response = await _apiService.clearCart();

      if (response['success'] == true) {
        _items = [];
        _total = 0.0;
        _itemCount = 0;
        _error = null;
        _isLoading = false;
        notifyListeners();
        return true;
      } else {
        _error = response['message'] ?? 'Failed to clear cart';
        _isLoading = false;
        notifyListeners();
        return false;
      }
    } catch (e) {
      _error = e.toString();
      _isLoading = false;
      notifyListeners();
      return false;
    }
  }

  void clearError() {
    _error = null;
    notifyListeners();
  }
}
