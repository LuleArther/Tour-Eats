class Reservation {
  final String id;
  final String restaurantId;
  final String restaurantName;
  final DateTime dateTime;
  final int partySize;
  final String customerName;
  final String customerEmail;
  final String customerPhone;
  final String specialRequests;
  final ReservationStatus status;
  final DateTime createdAt;

  Reservation({
    required this.id,
    required this.restaurantId,
    required this.restaurantName,
    required this.dateTime,
    required this.partySize,
    required this.customerName,
    required this.customerEmail,
    required this.customerPhone,
    required this.specialRequests,
    required this.status,
    required this.createdAt,
  });

  factory Reservation.fromJson(Map<String, dynamic> json) {
    return Reservation(
      id: json['id'],
      restaurantId: json['restaurantId'],
      restaurantName: json['restaurantName'],
      dateTime: DateTime.parse(json['dateTime']),
      partySize: json['partySize'],
      customerName: json['customerName'],
      customerEmail: json['customerEmail'],
      customerPhone: json['customerPhone'],
      specialRequests: json['specialRequests'],
      status: ReservationStatus.values.byName(json['status']),
      createdAt: DateTime.parse(json['createdAt']),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'restaurantId': restaurantId,
      'restaurantName': restaurantName,
      'dateTime': dateTime.toIso8601String(),
      'partySize': partySize,
      'customerName': customerName,
      'customerEmail': customerEmail,
      'customerPhone': customerPhone,
      'specialRequests': specialRequests,
      'status': status.name,
      'createdAt': createdAt.toIso8601String(),
    };
  }
}

enum ReservationStatus {
  pending,
  confirmed,
  cancelled,
  completed,
}