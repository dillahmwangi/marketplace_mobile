import 'package:flutter/material.dart';
import '../services/api_service.dart';
import '../models/product.dart';

class ProductProvider with ChangeNotifier {
  final ApiService _apiService = ApiService();

  bool _isLoading = false;
  List<Product> _products = [];
  List<Map<String, dynamic>> _categories = [];
  Product? _selectedProduct;
  String? _error;
  int _currentPage = 1;
  bool _hasMorePages = true;
  String? _currentCategory;
  String? _searchQuery;

  bool get isLoading => _isLoading;
  List<Product> get products => _products;
  List<Map<String, dynamic>> get categories => _categories;
  Product? get selectedProduct => _selectedProduct;
  String? get error => _error;
  bool get hasMorePages => _hasMorePages;

  ProductProvider() {
    loadCategories();
    loadProducts();
  }

  Future<void> loadCategories() async {
    try {
      final response = await _apiService.getCategories();

      if (response['success'] == true) {
        _categories = List<Map<String, dynamic>>.from(response['data']);
        _error = null;
      } else {
        _error = response['message'] ?? 'Failed to load categories';
      }
    } catch (e) {
      _error = e.toString();
    }
    notifyListeners();
  }

  Future<void> loadProducts({
    bool refresh = false,
    String? category,
    String? search,
  }) async {
    if (refresh) {
      _currentPage = 1;
      _products = [];
      _hasMorePages = true;
    }

    if (category != null) {
      _currentCategory = category;
      _currentPage = 1;
      _products = [];
      _hasMorePages = true;
    }

    if (search != null) {
      _searchQuery = search;
      _currentPage = 1;
      _products = [];
      _hasMorePages = true;
    }

    if (!_hasMorePages && !refresh) return;

    _isLoading = true;
    _error = null;
    notifyListeners();

    try {
      final response = await _apiService.getProducts(
        page: _currentPage,
        category: _currentCategory,
        search: _searchQuery,
      );

      if (response['success'] == true) {
        final productsData = response['data'] as List;
        final newProducts = productsData.map((item) => Product.fromJson(item)).toList();

        if (_currentPage == 1) {
          _products = newProducts;
        } else {
          _products.addAll(newProducts);
        }

        // For now, assume no pagination since API doesn't return pagination info
        _hasMorePages = false;
        _currentPage++;
        _error = null;
      } else {
        _error = response['message'] ?? 'Failed to load products';
      }
    } catch (e) {
      _error = e.toString();
    }

    _isLoading = false;
    notifyListeners();
  }

  Future<void> loadProduct(int productId) async {
    _isLoading = true;
    _error = null;
    notifyListeners();

    try {
      final response = await _apiService.getProduct(productId);

      if (response['success'] == true) {
        _selectedProduct = Product.fromJson(response['data']);
        _error = null;
      } else {
        _error = response['message'] ?? 'Failed to load product';
      }
    } catch (e) {
      _error = e.toString();
    }

    _isLoading = false;
    notifyListeners();
  }

  void clearSelectedProduct() {
    _selectedProduct = null;
    notifyListeners();
  }

  void clearFilters() {
    _currentCategory = null;
    _searchQuery = null;
    loadProducts(refresh: true);
  }

  void clearError() {
    _error = null;
    notifyListeners();
  }
}
