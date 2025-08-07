import 'package:google_maps_flutter/google_maps_flutter.dart';

class Station {
  final String id;
  final String name;
  final String address;
  final LatLng location;
  final double distance;
  final int availableBatteries;
  final String waitingTime;
  final StationType type;
  final bool isOpen;
  final String operatingHours;

  Station({
    required this.id,
    required this.name,
    required this.address,
    required this.location,
    required this.distance,
    required this.availableBatteries,
    required this.waitingTime,
    required this.type,
    required this.isOpen,
    required this.operatingHours,
  });

  factory Station.fromJson(Map<String, dynamic> json) {
    return Station(
      id: json['id'],
      name: json['name'],
      address: json['address'],
      location: LatLng(
        json['latitude'].toDouble(),
        json['longitude'].toDouble(),
      ),
      distance: json['distance'].toDouble(),
      availableBatteries: json['available_batteries'],
      waitingTime: json['waiting_time'],
      type: StationType.values.firstWhere(
            (e) => e.toString().split('.').last == json['type'],
        orElse: () => StationType.swapStation,
      ),
      isOpen: json['is_open'],
      operatingHours: json['operating_hours'],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'name': name,
      'address': address,
      'latitude': location.latitude,
      'longitude': location.longitude,
      'distance': distance,
      'available_batteries': availableBatteries,
      'waiting_time': waitingTime,
      'type': type.toString().split('.').last,
      'is_open': isOpen,
      'operating_hours': operatingHours,
    };
  }
}

enum StationType {
  swapStation,
  chargingStation,
  solarStation,
}