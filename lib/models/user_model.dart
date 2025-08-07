class User {
  final String id;
  final String name;
  final String phoneNumber;
  final String? email;
  final Vehicle? vehicle;
  final List<String> activeRentals;
  final List<Transaction> recentTransactions;

  User({
    required this.id,
    required this.name,
    required this.phoneNumber,
    this.email,
    this.vehicle,
    this.activeRentals = const [],
    this.recentTransactions = const [],
  });

  factory User.fromJson(Map<String, dynamic> json) {
    return User(
      id: json['id'],
      name: json['name'],
      phoneNumber: json['phone_number'],
      email: json['email'],
      vehicle: json['vehicle'] != null ? Vehicle.fromJson(json['vehicle']) : null,
      activeRentals: List<String>.from(json['active_rentals'] ?? []),
      recentTransactions: json['recent_transactions'] != null
          ? List<Transaction>.from(
          json['recent_transactions'].map((x) => Transaction.fromJson(x)))
          : [],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'name': name,
      'phone_number': phoneNumber,
      'email': email,
      'vehicle': vehicle?.toJson(),
      'active_rentals': activeRentals,
      'recent_transactions': recentTransactions.map((x) => x.toJson()).toList(),
    };
  }

  User copyWith({
    String? id,
    String? name,
    String? phoneNumber,
    String? email,
    Vehicle? vehicle,
    List<String>? activeRentals,
    List<Transaction>? recentTransactions,
  }) {
    return User(
      id: id ?? this.id,
      name: name ?? this.name,
      phoneNumber: phoneNumber ?? this.phoneNumber,
      email: email ?? this.email,
      vehicle: vehicle ?? this.vehicle,
      activeRentals: activeRentals ?? this.activeRentals,
      recentTransactions: recentTransactions ?? this.recentTransactions,
    );
  }
}

class Vehicle {
  final String type;
  final String model;
  final String registrationNumber;
  final String licenseNumber;

  Vehicle({
    required this.type,
    required this.model,
    required this.registrationNumber,
    required this.licenseNumber,
  });

  factory Vehicle.fromJson(Map<String, dynamic> json) {
    return Vehicle(
      type: json['type'],
      model: json['model'],
      registrationNumber: json['registration_number'],
      licenseNumber: json['license_number'],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'type': type,
      'model': model,
      'registration_number': registrationNumber,
      'license_number': licenseNumber,
    };
  }
}

class Transaction {
  final String id;
  final String title;
  final String location;
  final DateTime time;
  final double amount;
  final String? batteryId;

  Transaction({
    required this.id,
    required this.title,
    required this.location,
    required this.time,
    required this.amount,
    this.batteryId,
  });

  factory Transaction.fromJson(Map<String, dynamic> json) {
    return Transaction(
      id: json['id'],
      title: json['title'],
      location: json['location'],
      time: DateTime.parse(json['time']),
      amount: json['amount'].toDouble(),
      batteryId: json['battery_id'],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'title': title,
      'location': location,
      'time': time.toIso8601String(),
      'amount': amount,
      'battery_id': batteryId,
    };
  }
}