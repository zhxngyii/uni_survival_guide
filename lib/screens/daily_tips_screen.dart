import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

class DailyTipsScreen extends StatefulWidget {
  const DailyTipsScreen({super.key});

  @override
  State<DailyTipsScreen> createState() => _DailyTipsScreenState();
}

class _DailyTipsScreenState extends State<DailyTipsScreen> {
  String _selectedCategory = 'All';
  List<String> _savedTips = [];
  bool _isPremium = false;
  final List<String> _categories = ['All', 'Academic', 'Admin', 'Practical', 'Wellbeing', 'Premium'];

  final List<Map<String, dynamic>> _allTips = [
    {"text": "Bring your student ID card everywhere — library, gym, cafeteria, and labs all require it.", "category": "Admin", "icon": Icons.school, "color": Colors.indigo},
    {"text": "Check your class schedule on the student portal the night before to avoid last-minute surprises.", "category": "Academic", "icon": Icons.calendar_today, "color": Colors.teal},
    {"text": "Charge your laptop fully before long lecture days — power outlets fill up fast.", "category": "Practical", "icon": Icons.battery_charging_full, "color": Colors.green},
    {"text": "Carry a water bottle, especially on hot days walking around the EcoCampus.", "category": "Wellbeing", "icon": Icons.water_drop, "color": Colors.blue},
    {"text": "Check the shuttle bus timetable before heading to class to avoid waiting.", "category": "Practical", "icon": Icons.directions_bus, "color": Colors.orange},
    {"text": "Premium Tip: Find quiet study spaces early during exam weeks to avoid overcrowded libraries.", "category": "Premium", "icon": Icons.workspace_premium_rounded, "color": Colors.amber, "premium": true},
    {"text": "Premium Tip: Prepare your exam checklist one week earlier, including student ID, stationery, venue, and timetable.","category": "Premium", "icon": Icons.workspace_premium_rounded, "color": Colors.amber,"premium": true},
    {"text": "Premium Tip: Save important campus contacts before orientation week so you can access them quickly.", "category": "Premium", "icon": Icons.workspace_premium_rounded, "color": Colors.amber, "premium": true},
  ];

  @override
  void initState() {
    super.initState();
    _loadSavedTips(); 
    _loadPremiumStatus();
  }

  Future<void> _loadSavedTips() async {
    final prefs = await SharedPreferences.getInstance();

    final saved = prefs.getStringList('favourites') ?? [];

    setState(() {
      _savedTips = saved;
    });
  }

  Future<void> _loadPremiumStatus() async {
    final prefs = await SharedPreferences.getInstance();

    setState(() {
      _isPremium = prefs.getBool('is_premium') ?? false;
    });
  }

  void _toggleSave(String tipText) async {
    final prefs = await SharedPreferences.getInstance();
    final List<String> saved = prefs.getStringList('favourites') ?? [];
    if (saved.contains(tipText)) {
      saved.remove(tipText);
    } else {
      saved.add(tipText);
    }
    await prefs.setStringList('favourites', saved);
    
    setState(() {
      _savedTips = saved;
    });
  }

  @override
  Widget build(BuildContext context) {
    final visibleTips = _allTips.where((tip) {
      final isPremiumTip = tip["premium"] == true;

      if (isPremiumTip && !_isPremium) {
        return false;
      }

      return true;
    }).toList();

  final displayedTips = _selectedCategory == 'All'
    ? visibleTips
    : visibleTips.where((t) => t['category'] == _selectedCategory).toList();
    return Scaffold(
      backgroundColor: const Color(0xFFF7F3E8),
      appBar: AppBar(
        title: const Text(
          "Daily Tips for Newbies",
          style: TextStyle(fontWeight: FontWeight.bold, fontSize: 18),
        ), 
        centerTitle: true,
        elevation: 0,
        backgroundColor: const Color(0xFF2E7D5B),
        foregroundColor: Colors.white,
      ),
      body: Column(
        children: [
          // 1. TOP BANNER (Tip of the Day)
          Container(
            margin: const EdgeInsets.all(16),
            padding: const EdgeInsets.all(20),
            decoration: BoxDecoration(
              gradient: const LinearGradient(
                colors:[
                  Color(0xFF2E7D5B), 
                  Color(0xFFA7C957),
                ],
              ),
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
                if (cat == 'Premium' && !_isPremium) {
                  return const SizedBox.shrink();
                }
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
                    trailing: IconButton(
                      icon: Icon(
                        _savedTips.contains(tip['text'])
                          ? Icons.bookmark_rounded
                          : Icons.bookmark_border_rounded,
                        color: const Color(0xFF2E7D5B),
                      ),
                      onPressed: () => _toggleSave(tip['text']),
                    ),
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