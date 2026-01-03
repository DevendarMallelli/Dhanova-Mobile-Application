import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import '../models/resident_model.dart';

class ResidentProvider extends ChangeNotifier {
  List<ResidentModel> _residents = [];
  bool _isLoading = false;
  String? _errorMessage;

  // Public Getters
  List<ResidentModel> get residents => _residents;
  bool get isLoading => _isLoading;
  String? get errorMessage => _errorMessage;

  /// Fetch all residents from the API
  Future<bool> fetchAllResidents({
    String? authToken,
    String? userRole,
    String? email,
    String? fullname,
  }) async {
    _isLoading = true;
    _errorMessage = null;
    notifyListeners();

    // Build URL with query parameters
    final uri = Uri.parse('http://127.0.0.1:5000/api/admin/nativeresidents');
    final url = uri.replace(
      queryParameters: {
        if (userRole != null) 'role': userRole,
        if (email != null) 'email': email,
  
      },
    );

    try {
      final headers = {
        'Content-Type': 'application/json',
      };

      // Add auth token if provided
      if (authToken != null) {
        headers['Authorization'] = 'Bearer $authToken';
      }

      // Add user details as headers
      if (userRole != null) {
        headers['X-User-Role'] = userRole;
      }
      if (email != null) {
        headers['X-User-Email'] = email;
      }
      if (fullname != null) {
        headers['X-User-Name'] = fullname;
      }

      final response = await http.get(
        url,
        headers: headers,
      );

      if (response.statusCode == 200) {
        final responseData = json.decode(response.body);
        
        // Parse the users/residents list from the API response
        List<dynamic> usersData = responseData['users'] ?? [];
        
        _residents = usersData
            .map((userData) => ResidentModel.fromJson(userData))
            .toList();

        _isLoading = false;
        notifyListeners();
        return true;
      } else {
        final responseData = json.decode(response.body);
        _errorMessage = responseData['message'] ?? 'Failed to fetch residents';
        debugPrint('Fetch residents failed with status ${response.statusCode}: ${response.body}');
        _isLoading = false;
        notifyListeners();
        return false;
      }
    } catch (error) {
      _errorMessage = 'Could not connect to the server. Please check your connection.';
      debugPrint('An error occurred while fetching residents: $error');
      _isLoading = false;
      notifyListeners();
      return false;
    }
  }

  /// Add a new resident
  Future<bool> addResident(ResidentModel resident) async {
    _residents.add(resident);
    notifyListeners();
    return true;
  }

  /// Update an existing resident
  Future<bool> updateResident(String id, ResidentModel resident) async {
    final index = _residents.indexWhere((r) => r.id == id);
    if (index != -1) {
      _residents[index] = resident;
      notifyListeners();
      return true;
    }
    return false;
  }

  /// Delete a resident
  Future<bool> deleteResident(String id) async {
    _residents.removeWhere((r) => r.id == id);
    notifyListeners();
    return true;
  }

  /// Clear all residents
  void clearResidents() {
    _residents = [];
    notifyListeners();
  }
}
