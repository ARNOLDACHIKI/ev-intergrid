import 'package:flutter/material.dart';
import '../constants/colors.dart';
import '../widgets/battery_indicator.dart';
import '../widgets/action_button.dart';

class BatteryDetailsScreen extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('My Batteries'),
        centerTitle: true,
      ),
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.all(16.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Current Battery Section
              Text(
                'Current Battery',
                style: TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                ),
              ),
              SizedBox(height: 16),
              BatteryIndicator(
                percentage: 75,
                remainingKm: '45',
              ),
              Row(
                children: [
                  Text(
                    'Battery ID: BT-2954',
                    style: TextStyle(
                      fontSize: 14,
                      color: Colors.grey[600],
                    ),
                  ),
                  Spacer(),
                  Text(
                    'Health: Excellent',
                    style: TextStyle(
                      fontSize: 14,
                      color: AppColors.primary,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ],
              ),
              SizedBox(height: 24),

              // Action Buttons
              Row(
                children: [
                  Expanded(
                    child: ActionButton(
                      label: 'Find Swap Station',
                      onPressed: () {
                        // Navigate to swap stations screen
                      },
                    ),
                  ),
                  SizedBox(width: 16),
                  Expanded(
                    child: ActionButton(
                      label: 'View History',
                      onPressed: () {},
                      backgroundColor: Colors.grey[300]!,
                      textColor: Colors.black87,
                    ),
                  ),
                ],
              ),
              SizedBox(height: 32),

              // Battery Details Section
              Text(
                'Battery Details',
                style: TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                ),
              ),
              SizedBox(height: 16),
              _buildDetailRow('Type:', 'Lithium-ion 60V'),
              _buildDetailRow('Rental Start:', 'Today, 8:30 AM'),
              _buildDetailRow('Rental Fee:', 'KSh 350 / day'),
              _buildDetailRow('Mileage:', '45 km'),
              SizedBox(height: 32),

              // Performance Stats Section
              Text(
                'Performance Stats',
                style: TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                ),
              ),
              SizedBox(height: 16),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  _buildStatCard(
                    'Avg. Consumption',
                    '1.2',
                    'kWh/km',
                    AppColors.primary,
                  ),
                  _buildStatCard(
                    'CO₂ Saved',
                    '3.8',
                    'kg today',
                    Colors.teal,
                  ),
                  _buildStatCard(
                    'Money Saved',
                    '420',
                    'KSh vs. fuel',
                    Colors.amber[700]!,
                  ),
                ],
              ),
              SizedBox(height: 32),

              // Rental History Section
              Text(
                'Rental History',
                style: TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                ),
              ),
              SizedBox(height: 16),
              _buildRentalHistoryItem(
                'Battery Swap',
                'Westlands Station',
                'Yesterday, 4:30 PM',
                'BT-2193',
              ),
              Divider(),
              _buildRentalHistoryItem(
                'Battery Swap',
                'CBD Station',
                'Mar 5, 2025, 9:15 AM',
                'BT-1785',
              ),
            ],
          ),
        ),
      ),
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: 2, // Batteries tab
        selectedItemColor: AppColors.primary,
        unselectedItemColor: Colors.grey,
        type: BottomNavigationBarType.fixed,
        items: [
          BottomNavigationBarItem(
            icon: Icon(Icons.home),
            label: 'Home',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.map),
            label: 'Map',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.battery_full),
            label: 'Batteries',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.bar_chart),
            label: 'Stats',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.person),
            label: 'Profile',
          ),
        ],
      ),
    );
  }

  Widget _buildDetailRow(String label, String value) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8.0),
      child: Row(
        children: [
          Text(
            label,
            style: TextStyle(
              fontSize: 16,
              color: Colors.grey[700],
            ),
          ),
          Spacer(),
          Text(
            value,
            style: TextStyle(
              fontSize: 16,
              fontWeight: FontWeight.w500,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildStatCard(String title, String value, String unit, Color color) {
    return Container(
      width: 100,
      padding: EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: Colors.grey[100],
        borderRadius: BorderRadius.circular(12),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          Text(
            title,
            style: TextStyle(
              fontSize: 12,
              color: Colors.grey[600],
            ),
            textAlign: TextAlign.center,
          ),
          SizedBox(height: 8),
          Text(
            value,
            style: TextStyle(
              fontSize: 24,
              fontWeight: FontWeight.bold,
              color: color,
            ),
          ),
          Text(
            unit,
            style: TextStyle(
              fontSize: 12,
              color: Colors.grey[600],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildRentalHistoryItem(
      String title,
      String location,
      String time,
      String batteryId,
      ) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8.0),
      child: Row(
        children: [
          Container(
            width: 4,
            height: 40,
            color: AppColors.primary,
          ),
          SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: TextStyle(
                    fontWeight: FontWeight.bold,
                    fontSize: 16,
                  ),
                ),
                Text(
                  '$location\n$time',
                  style: TextStyle(
                    color: Colors.grey[600],
                    fontSize: 12,
                  ),
                ),
              ],
            ),
          ),
          Text(
            batteryId,
            style: TextStyle(
              fontWeight: FontWeight.bold,
            ),
          ),
        ],
      ),
    );
  }
}