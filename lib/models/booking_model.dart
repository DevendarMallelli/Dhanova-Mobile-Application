import 'package:flutter/widgets.dart';

class Booking {
  final String facility;
  final String date;
  final String time;
  final String status;
  final Color color;
  final String facilityImage;

  Booking({
    required this.facility,
    required this.date,
    required this.time,
    required this.status,
    required this.color,
    required this.facilityImage,
  });
}