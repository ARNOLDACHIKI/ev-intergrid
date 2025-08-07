import 'package:flutter/material.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';
import '../constants/colors.dart';

class SwapStationsScreen extends StatefulWidget {
  @override
  _SwapStationsScreenState createState() => _SwapStationsScreenState();
}

class _SwapStationsScreenState extends State<SwapStationsScreen> {
  GoogleMapController? _mapController;
  int _selectedTabIndex = 0;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Swap Stations'),
        centerTitle: true,
      ),
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.all(16.0),
            child: TextField(
              decoration: InputDecoration(
                hintText: 'Search for stations',
                prefixIcon: Icon(Icons.search),
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(8),
                ),
              ),
            ),
          ),
          Expanded(
            flex: 2,
            child: Stack(
              children: [
                GoogleMap(
                  initialCameraPosition: CameraPosition(
                    target: LatLng(-1.2921, 36.8219),
                    zoom: 12,
                  ),
                  onMapCreated: (controller) {
                    _mapController = controller;
                  },
                  myLocationEnabled: true,
                  myLocationButtonEnabled: false,
                  zoomControlsEnabled: false,
                  markers: {
                    Marker(
                      markerId: MarkerId('westlands'),
                      position: LatLng(-1.2641, 36.8058),
                      infoWindow: InfoWindow(title: 'Westlands Swap Station'),
                    ),
                    Marker(
                      markerId: MarkerId('cbd'),
                      position: LatLng(-1.2921, 36.8219),
                      infoWindow: InfoWindow(title: 'CBD Solar Station'),
                    ),
                  },
                ),
                Positioned(
                  top: 16,
                  right: 16,
                  child: Column(
                    children: [
                      _buildMapButton(Icons.add, () {
                        _mapController?.animateCamera(
                          CameraUpdate.zoomIn(),
                        );
                      }),
                      SizedBox(height: 8),
                      _buildMapButton(Icons.remove, () {
                        _mapController?.animateCamera(
                          CameraUpdate.zoomOut(),
                        );
                      }),
                    ],
                  ),
                ),
                Positioned(
                  bottom: 16,
                  right: 16,
                  child: _buildMapButton(Icons.my_location, () {
                    // Handle location logic
                  }),
                ),
              ],
            ),
          ),
          Container(
            color: Colors.white,
            child: Padding(
              padding: const EdgeInsets.all(16.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      _buildFilterTab('All', 0),
                      SizedBox(width: 12),
                      _buildFilterTab('Swap Stations', 1),
                      SizedBox(width: 12),
                      _buildFilterTab('Charging Points', 2),
                    ],
                  ),
                  SizedBox(height: 12),
                  Row(
                    children: [
                      Icon(Icons.arrow_back_ios, size: 16),
                      Expanded(
                        child: Slider(
                          value: 0.5,
                          onChanged: (value) {},
                          activeColor: AppColors.primary,
                        ),
                      ),
                      Icon(Icons.arrow_forward_ios, size: 16),
                    ],
                  ),
                  SizedBox(height: 12),
                  Text(
                    'Nearby Stations',
                    style: TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  SizedBox(height: 12),
                  _buildStationItem(
                    'Westlands Swap Station',
                    'Mpaka Road, Westlands',
                    8,
                    'No waiting time',
                    2.3,
                  ),
                  SizedBox(height: 12),
                  _buildStationItem(
                    'CBD Solar Station',
                    'Moi Avenue, Nairobi CBD',
                    4,
                    '~5 min waiting time',
                    3.5,
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: 1,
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

  Widget _buildMapButton(IconData icon, VoidCallback onPressed) {
    return CircleAvatar(
      backgroundColor: Colors.white,
      child: IconButton(
        icon: Icon(icon),
        onPressed: onPressed,
      ),
    );
  }

  Widget _buildFilterTab(String label, int index) {
    return GestureDetector(
      onTap: () {
        setState(() {
          _selectedTabIndex = index;
        });
      },
      child: Container(
        padding: EdgeInsets.symmetric(horizontal: 12, vertical: 6),
        decoration: BoxDecoration(
          color: _selectedTabIndex == index
              ? AppColors.primary
              : Colors.grey[200],
          borderRadius: BorderRadius.circular(20),
        ),
        child: Text(
          label,
          style: TextStyle(
            color: _selectedTabIndex == index ? Colors.white : Colors.black,
          ),
        ),
      ),
    );
  }

  Widget _buildStationItem(
      String name,
      String address,
      int slots,
      String waitTime,
      double distance,
      ) {
    return Container(
      padding: EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: Colors.grey[100],
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: Colors.grey[300]!),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(name, style: TextStyle(fontWeight: FontWeight.bold)),
          SizedBox(height: 4),
          Text(address),
          SizedBox(height: 4),
          Text('Available slots: $slots'),
          Text('Wait time: $waitTime'),
          Text('Distance: ${distance.toStringAsFixed(1)} km'),
        ],
      ),
    );
  }
}
