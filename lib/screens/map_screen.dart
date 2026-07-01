import 'package:flutter/material.dart';
import 'package:flutter_map/flutter_map.dart';
import 'package:latlong2/latlong.dart';
import 'package:shared_preferences/shared_preferences.dart';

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
    {"name": "Faculty of Computing (FKI)", "lat": 6.0364, "lng": 116.1222, "icon": Icons.computer, "color": Colors.blue,"description": "Attend lectures, tutorials, and consultations here. Most Computing students spend the majority of their classes in this faculty.", "category":"Faculty", "hours": "Mon - Fri | 8:00 AM - 5:00 PM",  "tip": "Arrive early for lectures and check your timetable before going to class."},
    {"name": "Dewan Kuliah Pusat (DKP)", "lat": 6.0461, "lng": 116.1302, "icon": Icons.school, "color": Colors.orange,"description": "A central lecture complex where large lectures, examinations, orientation sessions, and university events are commonly held.", "category":"Lecture Hall", "hours": "Mon - Fri | 8:00 AM - 10:00 PM (Based on Class Schedule)", "tip": "Check your class venue carefully because many large lectures and exams are held here."},
    {"name": "Library", "lat": 6.0339, "lng": 116.1180, "icon": Icons.local_library, "color": Colors.brown, "description": "Borrow books, access online journals, reserve discussion rooms, or find a quiet place for self-study and group discussions.", "category": "Facility", "hours": "8:30 AM - 10:00 PM","tip": "Bring your student ID card to borrow books and access library facilities."},
    {"name": "Pusat Rawatan Warga (Clinic)", "lat": 6.0416, "lng": 116.1260, "icon": Icons.local_hospital, "color": Colors.red, "description": "Visit the university clinic for medical consultations, minor illnesses, health advice, or official medical certificates. Basic healthcare services are available for UMS students.", "category":"Healthcare", "hours": "8:00 AM - 10:00 PM","tip": "Bring your student ID when seeking medical assistance or requesting a medical certificate."},
    {"name": "UMS Mosque", "lat": 6.0380, "lng": 116.1253, "icon": Icons.mosque, "color": Colors.green, "description": "The iconic Pink Mosque of UMS provides a peaceful place for daily prayers, Friday prayers, and religious activities for students and staff.", "category":"Religious", "hours": "Open Daily", "tip": "Plan your schedule early on Fridays as the area may be more crowded during prayer time."},
    {"name": "Cafeteria", "lat": 6.0465, "lng": 116.1251, "icon": Icons.restaurant, "color": Colors.purple, "description": "Enjoy a variety of affordable meals, drinks, and local cuisine. Most food stalls operate throughout weekdays and are popular during lunch hours.", "category":"Food", "hours": "Mon - Fri | 7:00 AM - 9:00 PM","tip": "Visit before peak lunch hours to avoid long queues."},
    {"name": "Main Bus Stop", "lat": 6.0370, "lng": 116.1170, "icon": Icons.directions_bus, "color": Colors.indigo, "description": "The main shuttle bus stop connecting faculties, residential colleges, and campus facilities. Check the bus timetable before travelling.", "category":"Transport", "hours": "Daily | Shuttle Bus Schedule", "tip": "Check the bus timetable before leaving, especially during peak class hours."},
    {"name": "Faculty of Engineering (FKJ)", "lat": 6.0351, "lng": 116.1222, "icon": Icons.engineering, "color": Colors.deepOrange,"description": "Home to engineering programmes, laboratories, workshops, and student consultation rooms for Engineering students.", "category":"Faculty", "hours": "Mon - Fri | 8:00 AM - 5:00 PM", "tip": "Use the faculty notice boards and student groups to stay updated on lab sessions."},
    {"name": "Faculty of Science (FSSA)", "lat": 6.0331, "lng": 116.1206, "icon": Icons.science, "color": Colors.teal,"description": "The faculty offering science programmes with laboratories, lecture rooms, and research facilities for students.", "category":"Faculty", "hours": "Mon - Fri | 8:00 AM - 5:00 PM", "tip": "Prepare your lab coat or required materials before attending laboratory classes."},
    {"name": "Faculty of Business (FPEP)", "lat": 6.0327, "lng": 116.1129, "icon": Icons.business_center, "color": Colors.amber,"description": "Provides business, economics, and entrepreneurship programmes with lecture rooms, discussion spaces, and student support services.", "category":"Faculty", "hours": "Mon - Fri | 8:00 AM - 5:00 PM", "tip": "Check faculty announcements regularly for business events, talks, and academic updates."},
    {"name": "Faculty of Psychology (FPP)", "lat": 6.0296, "lng": 116.1189, "icon": Icons.psychology, "color": Colors.pink, "description": "Offers psychology-related courses, research facilities, consultation rooms, and student learning spaces.", "category":"Faculty", "hours": "Mon - Fri | 8:00 AM - 5:00 PM", "tip": "Confirm consultation times with lecturers before visiting their offices."},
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

  void _showLocationInfo(Map<String, dynamic> loc) {
    showModalBottomSheet(
      context: context,
      backgroundColor: Colors.transparent,
      builder: (context) {
        return Container(
          margin: const EdgeInsets.all(16),
          padding: const EdgeInsets.all(20),
          decoration: BoxDecoration(
            color: const Color(0xFFFFFBF2),
            borderRadius: BorderRadius.circular(24),
          ),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  Container(
                    padding: const EdgeInsets.all(12),
                    decoration: BoxDecoration(
                      color: loc["color"].withValues(alpha: 0.15),
                      borderRadius: BorderRadius.circular(16),
                    ),
                    child: Icon(
                      loc["icon"],
                      color: loc["color"],
                      size: 28,
                    ),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: Text(
                      loc["name"],
                      style: const TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                ],
              ),

              const SizedBox(height: 16),

              const Text(
                "Description",
                style: TextStyle(
                  fontWeight: FontWeight.bold,
                  fontSize: 14,
                ),
              ),

              const SizedBox(height: 6),

              Text(
                loc["description"],
                style: const TextStyle(
                  fontSize: 14,
                  color: Colors.black54,
                  height: 1.4,
                ),
              ),

              const SizedBox(height: 16),

              Row(
                children: [
                  const Icon(
                    Icons.category_rounded,
                    color: Color(0xFF2E7D5B),
                    size: 20,
                  ),
                  const SizedBox(width: 8),
                  Text(
                    loc["category"],
                    style: const TextStyle(
                      fontWeight: FontWeight.bold,
                      color: Color(0xFF2E7D5B),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 14),
              
              Row(
                children: [
                  const Icon(
                    Icons.access_time_rounded,
                    color: Color(0xFF2E7D5B),
                    size: 20,
                  ),
                  const SizedBox(width: 8),
                  Expanded(
                    child:Text(
                      loc["hours"],
                      style: const TextStyle(
                        color: Colors.black54,
                        fontSize: 13,
                      ),
                    ),
                  ),
                ],
              ),

              const SizedBox(height: 14),
              
              Container(
                padding: const EdgeInsets.all(14),
                decoration: BoxDecoration(
                  color: Colors.amber.withValues(alpha: 0.15),
                  borderRadius: BorderRadius.circular(16),
                ),
                child: Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Icon(
                      Icons.lightbulb_rounded,
                      color: Colors.orange,
                      size: 20,
                    ),
                    const SizedBox(width: 10),
                      Expanded(
                      child: Text(
                        loc["tip"],
                        style: const TextStyle(
                          color: Colors.black87,
                          fontSize: 13,
                          height: 1.4,
                        ),
                      ),
                    ),
                  ],
                ), 
              ),

              const SizedBox(height: 18),

              Row(
                children: [
                  const Icon(Icons.location_on_rounded, color: Color(0xFF2E7D5B), size: 20),
                  const SizedBox(width: 8),
                  Expanded(
                    child: Text(
                      "Latitude: ${loc["lat"]}, Longitude: ${loc["lng"]}",
                      style: const TextStyle(
                        color: Colors.black54,
                        fontSize: 13,
                      ),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 18),

              SizedBox(
                width: double.infinity,
                child: ElevatedButton.icon(
                  onPressed: () {
                    Navigator.pop(context);
                    _goToLocation(loc["lat"], loc["lng"]);
                  },
                  icon: const Icon(Icons.location_searching_rounded),
                  label: const Text("View on Map"),
                  style: ElevatedButton.styleFrom(
                    backgroundColor: const Color(0xFF2E7D5B),
                    foregroundColor: Colors.white,
                    padding: const EdgeInsets.all(14),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(16),
                    ),
                  ),
                ),
              ),
            ],
          ),
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF2E7D5B), // Soft background so the white cards pop
      appBar: AppBar(
        title: const Text("Interactive Campus Map", style: TextStyle(fontSize: 18)),
        centerTitle: true,
        elevation: 0,
        actions: [
          IconButton(
            icon: const Icon(Icons.bookmark_add_rounded),
            onPressed: () async {
              final prefs = await SharedPreferences.getInstance();
              final saved = prefs.getStringList('favourites') ?? [];

              if (!saved.contains("Interactive Campus Map")) {  
                saved.add("Interactive Campus Map");
                await prefs.setStringList('favourites', saved);
              }

              if (context.mounted) {
                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(content: Text("Saved to Guides")),
                );
              }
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
                    child: GestureDetector(
                      onTap: ()=>_showLocationInfo(loc),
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
                          ),
                        ],
                      ),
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
                              loc["description"], 
                              style: const TextStyle(color: Colors.grey, fontSize: 12)
                            ),
                            
                            // Category Badge & Arrow on the Right
                            trailing: Row(
                              mainAxisSize: MainAxisSize.min,
                              children: [
                                Container(
                                  padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
                                  decoration: BoxDecoration(
                                    color: Colors.amber.withValues(alpha: 0.1),
                                    borderRadius: BorderRadius.circular(12),
                                  ),
                                  child: Text(
                                    loc["category"],
                                    style: const TextStyle(
                                      color: Colors.orange,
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
                            onTap: () => _showLocationInfo(loc),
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
        backgroundColor: const Color(0xFF2E7D5B),
        icon: const Icon(Icons.gps_fixed, color: Colors.white),
        label: const Text("Where am I?", style: TextStyle(color: Colors.white)),
      ),
    );
  }
}