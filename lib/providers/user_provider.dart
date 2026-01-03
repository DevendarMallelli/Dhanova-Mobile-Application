import 'package:flutter/material.dart';
import '../models/resident_model.dart';

class UserProvider extends ChangeNotifier {
  final List<ResidentModel> _residents = [
    ResidentModel(
      id: '1',
      fullName: 'John Smith',
      flatNumber: 'A-101',
      phone: '9876543210',
      email: 'john.smith@example.com',
      status: ResidentStatus.active,
      block: 'A',
      floor: '1',
      ownershipType: 'Owner',
    ),
    ResidentModel(
      id: '2',
      fullName: 'Emily Davis',
      flatNumber: 'B-205',
      phone: '9876543211',
      email: 'emily.davis@example.com',
      status: ResidentStatus.verified,
      block: 'B',
      floor: '2',
      ownershipType: 'Tenant',
    ),
    ResidentModel(
      id: '3',
      fullName: 'Michael Brown',
      flatNumber: 'C-301',
      phone: '9876543212',
      email: 'michael.brown@example.com',
      status: ResidentStatus.pending,
      block: 'C',
      floor: '3',
      ownershipType: 'Owner',
    ),
    ResidentModel(
      id: '4',
      fullName: 'Sarah Wilson',
      flatNumber: 'A-102',
      phone: '9876543213',
      email: 'sarah.wilson@example.com',
      status: ResidentStatus.active,
      block: 'A',
      floor: '1',
      ownershipType: 'Tenant',
    ),
  ];

  final List<Map<String, dynamic>> _events = [
    {
      'id': '1',
      'title': 'Community BBQ',
      'date': '2025-01-25',
      'time': '6:00 PM',
      'location': 'Community Garden',
      'attendees': 45,
    },
    {
      'id': '2',
      'title': 'Maintenance Notice',
      'date': '2025-01-22',
      'time': '9:00 AM',
      'location': 'Building A',
      'attendees': 0,
    },
  ];

  List<ResidentModel> get residents => _residents;
  List<Map<String, dynamic>> get events => _events;

  void addResident(ResidentModel resident) {
    _residents.add(resident);
    notifyListeners();
  }

  void addEvent(Map<String, dynamic> event) {
    _events.add(event);
    notifyListeners();
  }
}