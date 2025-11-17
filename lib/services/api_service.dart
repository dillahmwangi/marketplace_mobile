import 'dart:convert';
import 'package:http/http.dart' as http;
import 'package:flutter_secure_storage/flutter_secure_storage.dart';

class ApiService {
  static const String baseUrl = 'http://127.0.0.1:8000'; // For web development
  static const String _tokenKey = 'auth_token';

  final FlutterSecureStorage _secureStorage = const FlutterSecureStorage();

  // Get stored token
  Future<String?> getToken() async {
    return await _secureStorage.read(key: _tokenKey);
  }

  // Store token
  Future<void> setToken(String token) async {
    await _secureStorage.write(key: _tokenKey, value: token);
  }

  // Remove token
  Future<void> removeToken() async {
    await _secureStorage.delete(key: _tokenKey);
  }

  // Get headers with auth token
  Future<Map<String, String>> _getHeaders({bool includeAuth = true}) async {
    Map<String, String> headers = {
      'Content-Type': 'application/json',
      'Accept': 'application/json',
    };

    if (includeAuth) {
      String? token = await getToken();
      if (token != null) {
        headers['Authorization'] = 'Bearer $token';
      }
    }

    return headers;
  }

  // Handle API response
  dynamic _handleResponse(http.Response response) {
    if (response.statusCode >= 200 && response.statusCode < 300) {
      return json.decode(response.body);
    } else {
      throw Exception('API Error: ${response.statusCode} - ${response.body}');
    }
  }

  // Authentication Methods
  Future<Map<String, dynamic>> login(String email, String password) async {
    final response = await http.post(
      Uri.parse('$baseUrl/api/login'),
      headers: await _getHeaders(includeAuth: false),
      body: json.encode({
        'email': email,
        'password': password,
      }),
    );

    final data = _handleResponse(response);

    // Store token if login successful
    if (data['success'] == true && data['token'] != null) {
      await setToken(data['token']);
    }

    return data;
  }

  Future<Map<String, dynamic>> register(String name, String email, String password) async {
    final response = await http.post(
      Uri.parse('$baseUrl/api/register'),
      headers: await _getHeaders(includeAuth: false),
      body: json.encode({
        'name': name,
        'email': email,
        'password': password,
        'password_confirmation': password,
      }),
    );

    final data = _handleResponse(response);

    // Store token if registration successful
    if (data['success'] == true && data['token'] != null) {
      await setToken(data['token']);
    }

    return data;
  }

  Future<Map<String, dynamic>> logout() async {
    final response = await http.post(
      Uri.parse('$baseUrl/api/logout'),
      headers: await _getHeaders(),
    );

    final data = _handleResponse(response);

    // Remove token on logout
    if (data['success'] == true) {
      await removeToken();
    }

    return data;
  }

  // Product Methods
  Future<Map<String, dynamic>> getProducts({
    int page = 1,
    String? category,
    String? search,
  }) async {
    final queryParams = <String, String>{};
    queryParams['page'] = page.toString();
    if (category != null) queryParams['category'] = category;
    if (search != null) queryParams['search'] = search;

    final uri = Uri.parse('$baseUrl/api/products').replace(queryParameters: queryParams);

    final response = await http.get(
      uri,
      headers: await _getHeaders(),
    );

    return _handleResponse(response);
  }

  Future<Map<String, dynamic>> getProduct(int productId) async {
    final response = await http.get(
      Uri.parse('$baseUrl/api/products/$productId'),
      headers: await _getHeaders(),
    );

    return _handleResponse(response);
  }

  Future<Map<String, dynamic>> getCategories() async {
    final response = await http.get(
      Uri.parse('$baseUrl/api/categories'),
      headers: await _getHeaders(),
    );

    return _handleResponse(response);
  }

  // Cart Methods
  Future<Map<String, dynamic>> getCart() async {
    final response = await http.get(
      Uri.parse('$baseUrl/api/cart/get'),
      headers: await _getHeaders(),
    );

    return _handleResponse(response);
  }

  Future<Map<String, dynamic>> addToCart(int productId, int quantity) async {
    final response = await http.post(
      Uri.parse('$baseUrl/api/cart/add'),
      headers: await _getHeaders(),
      body: json.encode({
        'product_id': productId,
        'quantity': quantity,
      }),
    );

    return _handleResponse(response);
  }

  Future<Map<String, dynamic>> updateCartItem(int itemId, int quantity) async {
    final response = await http.put(
      Uri.parse('$baseUrl/api/cart/items/$itemId'),
      headers: await _getHeaders(),
      body: json.encode({
        'quantity': quantity,
      }),
    );

    return _handleResponse(response);
  }

  Future<Map<String, dynamic>> removeFromCart(int itemId) async {
    final response = await http.delete(
      Uri.parse('$baseUrl/api/cart/items/$itemId'),
      headers: await _getHeaders(),
    );

    return _handleResponse(response);
  }

  Future<Map<String, dynamic>> clearCart() async {
    final response = await http.delete(
      Uri.parse('$baseUrl/api/cart/clear'),
      headers: await _getHeaders(),
    );

    return _handleResponse(response);
  }

  // Order Methods
  Future<Map<String, dynamic>> createOrder(Map<String, dynamic> orderData) async {
    final response = await http.post(
      Uri.parse('$baseUrl/api/orders'),
      headers: await _getHeaders(),
      body: json.encode(orderData),
    );

    return _handleResponse(response);
  }

  Future<Map<String, dynamic>> getOrders() async {
    final response = await http.get(
      Uri.parse('$baseUrl/api/orders/get'),
      headers: await _getHeaders(),
    );

    return _handleResponse(response);
  }

  Future<Map<String, dynamic>> getOrder(int orderId) async {
    final response = await http.get(
      Uri.parse('$baseUrl/api/orders/$orderId'),
      headers: await _getHeaders(),
    );

    return _handleResponse(response);
  }

  // User Profile Methods
  Future<Map<String, dynamic>> getProfile() async {
    final response = await http.get(
      Uri.parse('$baseUrl/api/user/profile'),
      headers: await _getHeaders(),
    );

    return _handleResponse(response);
  }

  Future<Map<String, dynamic>> updateProfile(Map<String, dynamic> profileData) async {
    final response = await http.put(
      Uri.parse('$baseUrl/api/user/profile'),
      headers: await _getHeaders(),
      body: json.encode(profileData),
    );

    return _handleResponse(response);
  }

  // Password Reset
  Future<Map<String, dynamic>> forgotPassword(String email) async {
    final response = await http.post(
      Uri.parse('$baseUrl/api/forgot-password'),
      headers: await _getHeaders(includeAuth: false),
      body: json.encode({
        'email': email,
      }),
    );

    return _handleResponse(response);
  }

  Future<Map<String, dynamic>> resetPassword(String token, String email, String password) async {
    final response = await http.post(
      Uri.parse('$baseUrl/api/reset-password'),
      headers: await _getHeaders(includeAuth: false),
      body: json.encode({
        'token': token,
        'email': email,
        'password': password,
        'password_confirmation': password,
      }),
    );

    return _handleResponse(response);
  }
}
