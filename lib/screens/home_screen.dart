import 'package:flutter/material.dart';
import '../widgets/battery_indicator.dart';
import '../widgets/action_button.dart';
import '../constants/colors.dart';
import 'swap_station_screens.dart';
import 'battery_details_screen.dart';

class HomeScreen extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('EV Intelligrid'),
        centerTitle: true,
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'Good morning,',
                      style: TextStyle(
                        fontSize: 16,
                        color: Colors.grey[600],
                      ),
                    ),
                    Text(
                      'John Kamau',
                      style: TextStyle(
                        fontSize: 20,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ],
                ),
                Spacer(),
                CircleAvatar(
                  backgroundColor: Colors.grey[300],
                  radius: 25,
                ),
              ],
            ),
            SizedBox(height: 24),
            Text(
              'Current Battery',
              style: TextStyle(
                fontSize: 16,
                fontWeight: FontWeight.w500,
              ),
            ),
            SizedBox(height: 8),
            BatteryIndicator(
              percentage: 75,
              remainingKm: '45',
            ),
            SizedBox(height: 16),
            Row(
              children: [
                Expanded(
                  child: ActionButton(
                    label: 'Find Swap Station',
                    onPressed: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (context) => SwapStationsScreen(),
                        ),
                      );
                    },
                  ),
                ),
                SizedBox(width: 12),
                Expanded(
                  child: ActionButton(
                    label: 'Reserve Battery',
                    onPressed: () {},
                    backgroundColor: Colors.grey[300]!,
                    textColor: Colors.black87,
                  ),
                ),
              ],
            ),
            SizedBox(height: 24),
            Text(
              'Quick Access',
              style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.bold,
              ),
            ),
            SizedBox(height: 16),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceAround,
              children: [
                _buildQuickAccessItem(
                  context,
                  icon: Icons.battery_full,
                  label: 'My Batteries',
                  onTap: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (context) => BatteryDetailsScreen(),
                      ),
                    );
                  },
                ),
                _buildQuickAccessItem(
                  context,
                  icon: Icons.bar_chart,
                  label: 'Usage Stats',
                  onTap: () {},
                ),
                _buildQuickAccessItem(
                  context,
                  icon: Icons.map,
                  label: 'Plan Trip',
                  onTap: () {},
                ),
                _buildQuickAccessItem(
                  context,
                  icon: Icons.payments,
                  label: 'Pay',
                  onTap: () {},
                ),
              ],
            ),
            SizedBox(height: 24),
            Text(
              'Recent Transactions',
              style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.bold,
              ),
            ),
            SizedBox(height: 16),
            _buildTransactionItem(
              title: 'Battery Swap',
              location: 'Westlands Station',
              time: 'Today, 8:15 AM',
              amount: 'KSh 350',
            ),
            Divider(),
            _buildTransactionItem(
              title: 'Battery Charge',
              location: 'Nairobi CBD Station',
              time: 'Yesterday, 4:30 PM',
              amount: 'KSh 200',
            ),
          ],
        ),
      ),
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: 0,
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

  Widget _buildQuickAccessItem(
      BuildContext context, {
        required IconData icon,
        required String label,
        required VoidCallback onTap,
      }) {
    return GestureDetector(
      onTap: onTap,
      child: Column(
        children: [
          Container(
            width: 50,
            height: 50,
            decoration: BoxDecoration(
              color: Colors.grey[200],
              borderRadius: BorderRadius.circular(25),
            ),
            child: Icon(
              icon,
              color: AppColors.primary,
            ),
          ),
          SizedBox(height: 8),
          Text(
            label,
            style: TextStyle(fontSize: 12),
          ),
        ],
      ),
    );
  }

  Widget _buildTransactionItem({
    required String title,
    required String location,
    required String time,
    required String amount,
  }) {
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
            amount,
            style: TextStyle(
              fontWeight: FontWeight.bold,
            ),
          ),
        ],
      ),
    );
  }
}