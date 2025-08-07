class Battery {
  final String id;
  final int chargePercentage;
  final String type;
  final String health;
  final int remainingKm;
  final DateTime rentalStart;
  final double rentalFee;
  final double avgConsumption;
  final double co2Saved;
  final double moneySaved;
  final String status; // active, available, reserved, charging

  Battery({
    required this.id,
    required this.chargePercentage,
    required this.type,
    required this.health,
    required this.remainingKm,
    required this.rentalStart,
    required this.rentalFee,
    required this.avgConsumption,
    required this.co2Saved,
    required this.moneySaved,
    required this.status,
  });

  factory Battery.fromJson(Map<String, dynamic> json) {
    return Battery(
      id: json['id'],
      chargePercentage: json['charge_percentage'],
      type: json['type'],
      health: json['health'],
      remainingKm: json['remaining_km'],
      rentalStart: DateTime.parse(json['rental_start']),
      rentalFee: json['rental_fee'].toDouble(),
      avgConsumption: json['avg_consumption'].toDouble(),
      co2Saved: json['co2_saved'].toDouble(),
      moneySaved: json['money_saved'].toDouble(),
      status: json['status'],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'charge_percentage': chargePercentage,
      'type': type,
      'health': health,
      'remaining_km': remainingKm,
      'rental_start': rentalStart.toIso8601String(),
      'rental_fee': rentalFee,
      'avg_consumption': avgConsumption,
      'co2_saved': co2Saved,
      'money_saved': moneySaved,
      'status': status,
    };
  }

  Battery copyWith({
    String? id,
    int? chargePercentage,
    String? type,
    String? health,
    int? remainingKm,
    DateTime? rentalStart,
    double? rentalFee,
    double? avgConsumption,
    double? co2Saved,
    double? moneySaved,
    String? status,
  }) {
    return Battery(
      id: id ?? this.id,
      chargePercentage: chargePercentage ?? this.chargePercentage,
      type: type ?? this.type,
      health: health ?? this.health,
      remainingKm: remainingKm ?? this.remainingKm,
      rentalStart: rentalStart ?? this.rentalStart,
      rentalFee: rentalFee ?? this.rentalFee,
      avgConsumption: avgConsumption ?? this.avgConsumption,
      co2Saved: co2Saved ?? this.co2Saved,
      moneySaved: moneySaved ?? this.moneySaved,
      status: status ?? this.status,
    );
  }
}