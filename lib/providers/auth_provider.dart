// IMPORTANT: Add the http package to your pubspec.yaml file first:
// dependencies:
//   http: ^1.2.1
import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import '../models/user_model.dart'; // Assuming your UserModel is correctly defined here

class AuthProvider extends ChangeNotifier {
  UserModel? _currentUser;
  bool _isLoading = false;
  String? _authToken; // Token to be stored for authenticated API calls

  // --- Public Getters ---
  String? _errorMessage; // To store error messages from the API
  String? get errorMessage => _errorMessage;

  UserModel? get currentUser => _currentUser;
  bool get isLoading => _isLoading;
  bool get isAuthenticated => _currentUser != null;
  UserRole? get role => _currentUser?.role;
  String? get authToken => _authToken;

  /// Logs the user in by calling the backend API.
  Future<bool> login(String credential, String password) async {
    _isLoading = true;
    notifyListeners();

    // Use 'http://10.0.2.2:5000/api/auth/login' for the Android emulator
    final url = Uri.parse('http://127.0.0.1:5000/api/auth/login');

    try {
      final response = await http.post(
        url,
        headers: {'Content-Type': 'application/json'},
        
        body: json.encode({
          'emailOrPhone': credential,
          'password': password,
        }),
      );

      if (response.statusCode == 200) {
        final responseData = json.decode(response.body);
        _authToken = responseData['token'];
        _currentUser = UserModel.fromJson(responseData['user']);

        _isLoading = false;
        notifyListeners();
        return true; // Login successful
      } else {
        final responseData = json.decode(response.body);
        _errorMessage = responseData['message'] ?? 'Login failed';
        debugPrint('Login failed with status ${response.statusCode}: ${response.body}');
        _isLoading = false;
        notifyListeners();
        return false; // Login failed
      }
    } catch (error) {
      _errorMessage = "Could not connect to the server. Please check your connection.";
      debugPrint('An error occurred during login: $error');
      _isLoading = false;
      notifyListeners();
      return false; 
    }
  }

  /// Registers a new user by sending JSON data to the backend API.
  Future<bool> register(Map<String, dynamic> registrationData) async {
    _isLoading = true;
    _errorMessage = null; // Clear previous errors
    notifyListeners();
    print( registrationData); // Debug print to check the data being sent

    // Endpoint for registration, consistent with the login endpoint
    final url = Uri.parse('http://127.0.0.1:5000/api/auth/nativeregister');

    try {
      // Make the HTTP POST request with JSON data
      final response = await http.post(
        url,
        headers: {'Content-Type': 'application/json'},
        body: json.encode(registrationData), // Encode the map to a JSON string
      );

      if (response.statusCode == 201) { // 201 Created is a success for registration
        _isLoading = false;
        notifyListeners();
        return true;
      } else {
        // If it fails, store the error message from the API.
        final responseData = json.decode(response.body);
        _errorMessage = responseData['message'] ?? 'An unknown error occurred.';
        debugPrint('Registration failed with status ${response.statusCode}: ${response.body}');
        _isLoading = false;
        notifyListeners();
        return false;
      }
    } catch (error) {
      _errorMessage = 'Could not connect to the server. Please check your network.';
      debugPrint('An error occurred during registration: $error');
      _isLoading = false;
      notifyListeners();
      return false;
    }
  }

  /// Logs the user out by clearing their data from the provider.
  void logout() {
    _currentUser = null;
    _authToken = null;
    // TODO: Also clear the token from secure storage here.
    notifyListeners();
  }
}
