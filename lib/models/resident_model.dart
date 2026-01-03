enum ResidentStatus { verified, pending, rejected, active, inactive }

class ResidentModel {
  final String id;
  final String fullName;
  final String flatNumber;
  final String phone;
  final String email;
  final ResidentStatus status;
  final String block;
  final String floor;
  final String ownershipType;

  ResidentModel({
    required this.id,
    required this.fullName,
    required this.flatNumber,
    required this.phone,
    required this.email,
    required this.status,
    required this.block,
    required this.floor,
    required this.ownershipType,
  });

  factory ResidentModel.fromJson(Map<String, dynamic> json) {
    return ResidentModel(
      id: json['id'] ?? '',
      fullName: json['fullName'] ?? json['name'] ?? '',
      flatNumber: json['flatNumber'] ?? json['flat_number'] ?? '',
      phone: json['phone'] ?? '',
      email: json['email'] ?? '',
      status: _parseStatus(json['status']),
      block: json['block'] ?? '',
      floor: json['floor'] ?? '',
      ownershipType: json['ownershipType'] ?? json['ownership_type'] ?? 'Owner',
    );
  }

  static ResidentStatus _parseStatus(dynamic statusValue) {
    if (statusValue == null) return ResidentStatus.pending;
    final statusString = statusValue.toString().toLowerCase();
    return ResidentStatus.values.firstWhere(
      (status) => status.name == statusString,
      orElse: () => ResidentStatus.pending,
    );
  }

  String get statusDisplayName {
    switch (status) {
      case ResidentStatus.verified:
        return 'Verified';
      case ResidentStatus.pending:
        return 'Pending';
      case ResidentStatus.rejected:
        return 'Rejected';
      case ResidentStatus.active:
        return 'Active';
      case ResidentStatus.inactive:
        return 'Inactive';
    }
  }

  Map<String, dynamic> toJson() => {
        'id': id,
        'fullName': fullName,
        'flatNumber': flatNumber,
        'phone': phone,
        'email': email,
        'status': status.name,
        'block': block,
        'floor': floor,
        'ownershipType': ownershipType,
      };
}
