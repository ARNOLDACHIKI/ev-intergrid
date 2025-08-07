import 'package:flutter/material.dart';
import '../constants/colors.dart';

class StationItem extends StatelessWidget {
  final String name;
  final String address;
  final int availableBatteries;
  final String waitingTime;
  final double distance;
  final VoidCallback? onNavigate;
  final VoidCallback? onReserve;

  const StationItem({
    Key? key,
    required this.name,
    required this.address,
    required this.availableBatteries,
    required this.waitingTime,
    required this.distance,
    this.onNavigate,
    this.onReserve,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.all(16),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(8),
        border: Border.all(color: Colors.grey[300]!),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                name,
                style: TextStyle(
                  fontWeight: FontWeight.bold,
                  fontSize: 16,
                ),
              ),
              Text(
                '${distance.toStringAsFixed(1)} km',
                style: TextStyle(
                  color: AppColors.primary,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ],
          ),
          SizedBox(height: 4),
          Text(
            address,
            style: TextStyle(
              color: Colors.grey[600],
              fontSize: 14,
            ),
          ),
          SizedBox(height: 12),
          Row(
            children: [
              Icon(
                Icons.battery_full,
                color: AppColors.primary,
                size: 16,
              ),
              SizedBox(width: 4),
              Text(
                '$availableBatteries batteries available',
                style: TextStyle(
                  fontSize: 12,
                ),
              ),
              Spacer(),
              Icon(
                Icons.access_time,
                color: Colors.grey[600],
                size: 16,
              ),
              SizedBox(width: 4),
              Text(
                waitingTime,
                style: TextStyle(
                  fontSize: 12,
                ),
              ),
            ],
          ),
          SizedBox(height: 16),
          Row(
            children: [
              Expanded(
                child: ElevatedButton(
                  onPressed: onNavigate,
                  style: ElevatedButton.styleFrom(
                    backgroundColor: AppColors.primary,
                    foregroundColor: Colors.white,
                    padding: EdgeInsets.symmetric(vertical: 8),
                  ),
                  child: Text('Navigate'),
                ),
              ),
              SizedBox(width: 8),
              Expanded(
                child: ElevatedButton(
                  onPressed: onReserve,
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.grey[300],
                    foregroundColor: Colors.black87,
                    padding: EdgeInsets.symmetric(vertical: 8),
                  ),
                  child: Text('Reserve'),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}