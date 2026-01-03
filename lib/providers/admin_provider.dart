import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import 'dart:convert';
import '../models/resident_model.dart';
import '../models/user_model.dart';

class AdminProvider extends ChangeNotifier {
  List<ResidentModel> _residents = [];
  bool _isLoading = false;
  String? _errorMessage;

  // Getters
  List<ResidentModel> get residents => _residents;
  bool get isLoading => _isLoading;
  String? get errorMessage => _errorMessage;

  final String baseUrl = 'http://127.0.0.1:5000/api';

  /// Fetch all residents
  Future<void> fetchResidents({String? status}) async {
    _isLoading = true;
    _errorMessage = null;
    notifyListeners();

    try {
      final endpoint = status != null 
          ? '$baseUrl/residents?status=$status' 
          : '$baseUrl/residents';
      
      debugPrint('📥 Fetching residents from: $endpoint');
      final response = await http.get(
        Uri.parse(endpoint),
        headers: {'Content-Type': 'application/json'},
      ).timeout(const Duration(seconds: 10));

      debugPrint('✅ Response status: ${response.statusCode}');

      if (response.statusCode == 200) {
        final Map<String, dynamic> data = json.decode(response.body);
        
        // Handle both array and object responses
        final residentsData = data['residents'] ?? data['data'] ?? [];
        
        if (residentsData is List) {
          _residents = residentsData
              .map((item) => ResidentModel.fromJson(item))
              .toList();
        }
        
        debugPrint('✅ Loaded ${_residents.length} residents');
      } else {
        _errorMessage = 'Failed to load residents: ${response.statusCode}';
        debugPrint('❌ Error: $_errorMessage');
      }
    } catch (error) {
      _errorMessage = 'Connection error: $error';
      debugPrint('🚨 Error fetching residents: $error');
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }

  /// Update resident status
  Future<bool> updateResidentStatus(String residentId, String newStatus) async {
    _isLoading = true;
    notifyListeners();

    try {
      final response = await http.patch(
        Uri.parse('$baseUrl/residents/$residentId'),
        headers: {'Content-Type': 'application/json'},
        body: json.encode({'status': newStatus}),
      ).timeout(const Duration(seconds: 10));

      if (response.statusCode == 200) {
        // Update local list
        final index = _residents.indexWhere((r) => r.id == residentId);
        if (index != -1) {
          _residents[index] = ResidentModel.fromJson({
            ..._residents[index].toJson(),
            'status': newStatus,
          });
          notifyListeners();
        }
        debugPrint('✅ Resident status updated');
        return true;
      } else {
        _errorMessage = 'Failed to update resident';
        debugPrint('❌ Error: ${response.body}');
        return false;
      }
    } catch (error) {
      _errorMessage = 'Connection error: $error';
      debugPrint('🚨 Error updating resident: $error');
      return false;
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }

  /// Delete resident
  Future<bool> deleteResident(String residentId) async {
    try {
      final response = await http.delete(
        Uri.parse('$baseUrl/residents/$residentId'),
        headers: {'Content-Type': 'application/json'},
      ).timeout(const Duration(seconds: 10));

      if (response.statusCode == 200 || response.statusCode == 204) {
        _residents.removeWhere((r) => r.id == residentId);
        notifyListeners();
        debugPrint('✅ Resident deleted');
        return true;
      } else {
        _errorMessage = 'Failed to delete resident';
        return false;
      }
    } catch (error) {
      _errorMessage = 'Connection error: $error';
      debugPrint('🚨 Error deleting resident: $error');
      return false;
    }
  }

  /// Get statistics
  Future<Map<String, int>> getStatistics() async {
    try {
      final response = await http.get(
        Uri.parse('$baseUrl/residents/stats'),
        headers: {'Content-Type': 'application/json'},
      ).timeout(const Duration(seconds: 10));

      if (response.statusCode == 200) {
        final data = json.decode(response.body);
        return {
          'total': data['total'] ?? 0,
          'verified': data['verified'] ?? 0,
          'pending': data['pending'] ?? 0,
          'rejected': data['rejected'] ?? 0,
        };
      }
      return {'total': 0, 'verified': 0, 'pending': 0, 'rejected': 0};
    } catch (error) {
      debugPrint('🚨 Error fetching stats: $error');
      return {'total': 0, 'verified': 0, 'pending': 0, 'rejected': 0};
    }
  }
}
