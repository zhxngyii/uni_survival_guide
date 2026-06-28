import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

class DailyTipsScreen extends StatefulWidget {
  const DailyTipsScreen({super.key});

  @override
  State<DailyTipsScreen> createState() => _DailyTipsScreenState();
}

class _DailyTipsScreenState extends State<DailyTipsScreen> {
  String _selectedCategory = 'All';
  final List<String> _categories = ['All', 'Academic', 'Admin', 'Practical', 'Wellbeing'];

  final List<Map<String, dynamic>> _allTips = [
    {"text": "Bring your student ID card everywhere — library, gym, cafeteria, and labs all require it.", "category": "Admin", "icon": Icons.school, "color": Colors.indigo},
    {"text": "Check your class schedule on the student portal the night before to avoid last-minute surprises.", "category": "Academic", "icon": Icons.calendar_today, "color": Colors.teal},
    {"text": "Charge your laptop fully before long lecture days — power outlets fill up fast.", "category": "Practical", "icon": Icons.battery_charging_full, "color": Colors.green},
    {"text": "Carry a water bottle, especially on hot days walking around the EcoCampus.", "category": "Wellbeing", "icon": Icons.water_drop, "color": Colors.blue},
    {"text": "Check the shuttle bus timetable before heading to class to avoid waiting.", "category": "Practical", "icon": Icons.directions_bus, "color": Colors.orange},
  ];

  void _toggleSave(String tipText) async {
    final prefs = await SharedPreferences.getInstance();
    final List<String> saved = prefs.getStringList('favourites') ?? [];
    if (saved.contains(tipText)) {
      saved.remove(tipText);
    } else {
      saved.add(tipText);
    }
    await prefs.setStringList('favourites', saved);
    setState(() {});
  }

  @override
  Widget build(BuildContext context) {
    final displayedTips = _selectedCategory == 'All' 
        ? _allTips 
        : _allTips.where((t) => t['category'] == _selectedCategory).toList();

    return Scaffold(
      backgroundColor: const Color(0xFFF4F7FC),
      appBar: AppBar(title: const Text("Daily Tips for Newbies"), elevation: 0),
      body: Column(
        children: [
          // 1. TOP BANNER (Tip of the Day)
          Container(
            margin: const EdgeInsets.all(16),
            padding: const EdgeInsets.all(20),
            decoration: BoxDecoration(
              color: const Color(0xFF1558CB),
              borderRadius: BorderRadius.circular(16),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(children: const [Icon(Icons.star, color: Colors.orangeAccent, size: 16), SizedBox(width: 5), Text("TIP OF THE DAY", style: TextStyle(color: Colors.white70, fontSize: 12, fontWeight: FontWeight.bold))]),
                const SizedBox(height: 10),
                Text(_allTips[0]['text'], style: const TextStyle(color: Colors.white, fontSize: 16, fontWeight: FontWeight.bold)),
              ],
            ),
          ),

          // 2. FILTER CHIPS
          SizedBox(
            height: 50,
            child: ListView.builder(
              scrollDirection: Axis.horizontal,
              itemCount: _categories.length,
              itemBuilder: (context, index) {
                final cat = _categories[index];
                return Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 4),
                  child: FilterChip(
                    label: Text(cat),
                    selected: _selectedCategory == cat,
                    onSelected: (bool selected) => setState(() => _selectedCategory = cat),
                  ),
                );
              },
            ),
          ),

          // 3. LIST OF TIPS
          Expanded(
            child: ListView.builder(
              itemCount: displayedTips.length,
              itemBuilder: (context, index) {
                final tip = displayedTips[index];
                return Container(
                  margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                  decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(12)),
                  child: ListTile(
                    leading: Icon(tip['icon'], color: tip['color']),
                    title: Text(tip['text']),
                    subtitle: Padding(
                      padding: const EdgeInsets.only(top: 8.0),
                      child: Text(tip['category'].toUpperCase(), style: const TextStyle(fontSize: 10, fontWeight: FontWeight.bold, color: Colors.blue)),
                    ),
                    trailing: IconButton(icon: const Icon(Icons.bookmark_border), onPressed: () => _toggleSave(tip['text'])),
                  ),
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}