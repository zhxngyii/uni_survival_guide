import 'package:flutter/material.dart';
import 'package:flutter_map/flutter_map.dart';
import 'package:latlong2/latlong.dart';

class MapScreen extends StatefulWidget {
  const MapScreen({super.key});

  @override
  State<MapScreen> createState() => _MapScreenState();
}

class _MapScreenState extends State<MapScreen> {
  final MapController _mapController = MapController();
  final TextEditingController _searchController = TextEditingController();
  bool _isSatellite = false;

  // UMS Simulated Current Location (FKI)
  final LatLng _myLocation = const LatLng(6.0364, 116.1222);

  // UPDATED: Added "block" and "category" to match your new UI design!
  final List<Map<String, dynamic>> _locations = [
    {"name": "Faculty of Computing (FKI)", "lat": 6.0364, "lng": 116.1222, "icon": Icons.computer, "color": Colors.blue},
    {"name": "Dewan Kuliah Pusat (DKP)", "lat": 6.0461, "lng": 116.1302, "icon": Icons.school, "color": Colors.orange},
    {"name": "Library", "lat": 6.0339, "lng": 116.1180, "icon": Icons.local_library, "color": Colors.brown},
    {"name": "Pusat Rawatan Warga (Clinic)", "lat": 6.0416, "lng": 116.1260, "icon": Icons.local_hospital, "color": Colors.red},
    {"name": "UMS Mosque", "lat": 6.0380, "lng": 116.1253, "icon": Icons.mosque, "color": Colors.green},
    {"name": "Cafeteria", "lat": 6.0465, "lng": 116.1251, "icon": Icons.restaurant, "color": Colors.purple},
    {"name": "Main Bus Stop", "lat": 6.0370, "lng": 116.1170, "icon": Icons.directions_bus, "color": Colors.indigo},
    {"name": "Faculty of Engineering (FKJ)", "lat": 6.0351, "lng": 116.1222, "icon": Icons.engineering, "color": Colors.deepOrange},
    {"name": "Faculty of Science (FSSA)", "lat": 6.0331, "lng": 116.1206, "icon": Icons.science, "color": Colors.teal},
    {"name": "Faculty of Business (FPEP)", "lat": 6.0327, "lng": 116.1129, "icon": Icons.business_center, "color": Colors.amber},
    {"name": "Faculty of Psychology (FPP)", "lat": 6.0296, "lng": 116.1189, "icon": Icons.psychology, "color": Colors.pink},
  ];

  List<Map<String, dynamic>> _filteredLocations = [];
  bool _isSearching = false;

  @override
  void initState() {
    super.initState();
    _filteredLocations = _locations;
  }

  void _filterSearch(String query) {
    setState(() {
      if (query.isEmpty) {
        _filteredLocations = _locations;
        _isSearching = false;
      } else {
        _isSearching = true;
        _filteredLocations = _locations
            .where((loc) => loc["name"].toString().toLowerCase().contains(query.toLowerCase()))
            .toList();
      }
    });
  }

  void _goToLocation(double lat, double lng) {
    _mapController.move(LatLng(lat, lng), 17.0);
    FocusScope.of(context).unfocus();
    setState(() {
      _isSearching = false;
      _searchController.clear();
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF5F7FA), // Soft background so the white cards pop
      appBar: AppBar(
        title: const Text("Interactive Campus Map", style: TextStyle(fontSize: 18)),
        centerTitle: true,
        elevation: 0,
        actions: [
          IconButton(
            icon: Icon(_isSatellite ? Icons.map : Icons.satellite_alt),
            tooltip: "Toggle Map View",
            onPressed: () {
              setState(() {
                _isSatellite = !_isSatellite;
              });
            },
          ),
        ],
      ),
      body: Stack(
        children: [
          // 1. Map Layer
          FlutterMap(
            mapController: _mapController,
            options: MapOptions(
              initialCenter: _myLocation,
              initialZoom: 15.0,
            ),
            children: [
              TileLayer(
                urlTemplate: _isSatellite
                    ? 'https://server.arcgisonline.com/ArcGIS/rest/services/World_Imagery/MapServer/tile/{z}/{y}/{x}'
                    : 'https://tile.openstreetmap.org/{z}/{x}/{y}.png',
                userAgentPackageName: 'com.example.uni_survival_guide',
              ),
              MarkerLayer(
                markers: _locations.map((loc) {
                  return Marker(
                    point: LatLng(loc["lat"], loc["lng"]),
                    width: 80,
                    height: 80,
                    child: Column(
                      children: [
                        Icon(loc["icon"], color: loc["color"], size: 30),
                        Container(
                          padding: const EdgeInsets.all(2),
                          color: Colors.white.withValues(alpha: 0.8),
                          child: Text(
                            loc["name"].toString().split(" ").first,
                            style: const TextStyle(fontSize: 10, fontWeight: FontWeight.bold),
                          ),
                        )
                      ],
                    ),
                  );
                }).toList(),
              ),
              MarkerLayer(
                markers: [
                  Marker(
                    point: _myLocation,
                    width: 50,
                    height: 50,
                    child: const Icon(Icons.my_location, color: Colors.blueAccent, size: 30),
                  )
                ],
              )
            ],
          ),

          // 2. Search Bar & Dropdown UI
          Positioned(
            top: 15,
            left: 15,
            right: 15,
            child: Column(
              children: [
                // Modern Search Bar
                Container(
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(20),
                    boxShadow: [
                      BoxShadow(
                        color: Colors.black.withValues(alpha: 0.1),
                        blurRadius: 10,
                        offset: const Offset(0, 4),
                      ),
                    ],
                  ),
                  child: TextField(
                    controller: _searchController,
                    onChanged: _filterSearch,
                    decoration: InputDecoration(
                      hintText: "Search buildings, facilities...",
                      prefixIcon: const Icon(Icons.search, color: Colors.grey),
                      suffixIcon: _isSearching
                          ? IconButton(
                              icon: const Icon(Icons.clear, color: Colors.grey),
                              onPressed: () {
                                _searchController.clear();
                                _filterSearch("");
                                FocusScope.of(context).unfocus();
                              })
                          : null,
                      border: InputBorder.none,
                      contentPadding: const EdgeInsets.symmetric(horizontal: 20, vertical: 15),
                    ),
                  ),
                ),
                
                const SizedBox(height: 10),

                // Beautiful Premium Card List (Matches your Image!)
                if (_isSearching && _searchController.text.isNotEmpty)
                  Container(
                    constraints: const BoxConstraints(maxHeight: 400),
                    child: ListView.builder(
                      shrinkWrap: true,
                      itemCount: _filteredLocations.length,
                      itemBuilder: (context, index) {
                        final loc = _filteredLocations[index];
                        
                        return Container(
                          margin: const EdgeInsets.only(bottom: 10),
                          decoration: BoxDecoration(
                            color: Colors.white,
                            borderRadius: BorderRadius.circular(16),
                            boxShadow: [
                              BoxShadow(
                                color: Colors.black.withValues(alpha: 0.05),
                                spreadRadius: 0,
                                blurRadius: 10,
                                offset: const Offset(0, 4),
                              ),
                            ],
                          ),
                          child: ListTile(
                            contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                            
                            // Left Icon with soft colored background
                            leading: Container(
                              padding: const EdgeInsets.all(10),
                              decoration: BoxDecoration(
                                color: loc["color"].withValues(alpha: 0.15),
                                borderRadius: BorderRadius.circular(10),
                              ),
                              child: Icon(loc["icon"], color: loc["color"], size: 24),
                            ),
                            
                            // Title & Subtitle
                            title: Text(
                              loc["name"], 
                              style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 14)
                            ),
                            subtitle: Text(
                              loc["block"], 
                              style: const TextStyle(color: Colors.grey, fontSize: 12)
                            ),
                            
                            // Category Badge & Arrow on the Right
                            trailing: Row(
                              mainAxisSize: MainAxisSize.min,
                              children: [
                                Container(
                                  padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
                                  decoration: BoxDecoration(
                                    color: Colors.blue.withValues(alpha: 0.1),
                                    borderRadius: BorderRadius.circular(12),
                                  ),
                                  child: Text(
                                    loc["category"],
                                    style: const TextStyle(
                                      color: Colors.blue,
                                      fontSize: 10,
                                      fontWeight: FontWeight.bold,
                                      letterSpacing: 0.5,
                                    ),
                                  ),
                                ),
                                const SizedBox(width: 8),
                                const Icon(Icons.keyboard_arrow_down, color: Colors.grey),
                              ],
                            ),
                            onTap: () => _goToLocation(loc["lat"], loc["lng"]),
                          ),
                        );
                      },
                    ),
                  ),
              ],
            ),
          ),
        ],
      ),
      floatingActionButton: FloatingActionButton.extended(
        onPressed: () => _goToLocation(_myLocation.latitude, _myLocation.longitude),
        backgroundColor: Colors.indigo,
        icon: const Icon(Icons.gps_fixed, color: Colors.white),
        label: const Text("Where am I?", style: TextStyle(color: Colors.white)),
      ),
    );
  }
}