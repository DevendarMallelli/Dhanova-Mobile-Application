import 'package:flutter/material.dart';

class Visitor {
  final String name;
  final String purpose;
  final String unit;
  final String time;
  final String status;
  final Color color;
  final String visitorType;
  final String? phone;
  final String? idNumber;
  final String? vehicleNumber;
  final String? company;

  Visitor({
    required this.name,
    required this.purpose,
    required this.unit,
    required this.time,
    required this.status,
    required this.color,
    required this.visitorType,
    this.phone,
    this.idNumber,
    this.vehicleNumber,
    this.company,
  });
}