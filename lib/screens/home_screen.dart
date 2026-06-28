import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';
import '../services/api_service.dart';
import '../models/campus_tip.dart';
import 'map_screen.dart';
import 'bus_timetable_screen.dart';
import 'daily_tips_screen.dart';
import 'announcements_screen.dart';
import 'faq_screen.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  List<CampusTip> _tips = [];
  bool _isLoading = true;
  String? _errorMessage;

  @override
  void initState() {
    super.initState();
    _fetchTips();
  }

  Future<void> _fetchTips() async {
    try {
      final apiData = await ApiService().fetchTips();
      debugPrint("Successfully loaded ${apiData.length} API posts.");

      final List<CampusTip> myCustomTips = [
        CampusTip(
          id: 1,
          title: '🗺️ Interactive Campus Map',
          body: 'Getting around a massive EcoCampus can be overwhelming for first-year students. Use this feature to map out the shortest walking routes between your college and your faculty.',
        ),
        CampusTip(
          id: 2,
          title: '🚌 Shuttle Bus Timetable',
          body: 'Never miss your bus again. The campus shuttle is the lifeline for students living in residential colleges. View live routes and timings here.',
        ),
        CampusTip(
          id: 3,
          title: '💡 Daily Tips for Newbies',
          body: 'Always carry your physical Student ID; you cannot enter the library or exam halls without it. Plug points in older lecture halls can be limited, so always charge your laptop to 100% before leaving your room.',
        ),
        CampusTip(
          id: 4,
          title: '📢 Announcements & Contacts',
          body: 'Campus Security: Available 24/7 for escorts or reporting suspicious activity.\nUniversity Clinic: For sudden illnesses or medical leave certificates.\nIT Helpdesk: If you get locked out of your student portal.',
        ),
        CampusTip(
          id: 5,
          title: '❓ Ask & Find (FAQ)',
          body: 'Avoid the confusion of course registration week! Whether you need to know how to add/drop a subject, where to find your academic advisor at FKI, or how to claim your student activity points, search here.',
        ),
      ];

      setState(() {
        _tips = myCustomTips;
        _isLoading = false;
      });
    } catch (e) {
      setState(() {
        _errorMessage = "Unable to load campus tips.";
        _isLoading = false;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    if (_isLoading) return const Scaffold(body: Center(child: CircularProgressIndicator()));
    if (_errorMessage != null) return Scaffold(body: Center(child: Text(_errorMessage!)));

    return Scaffold(
      appBar: AppBar(
        title: const Text("Uni Survival Guide", style: TextStyle(fontWeight: FontWeight.bold)), 
        centerTitle: true, 
        elevation: 2
      ),
      body: ListView.builder(
        itemCount: _tips.length,
        itemBuilder: (context, index) {
          final tip = _tips[index];
          return Card(
            elevation: 2,
            margin: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
            child: ListTile(
              contentPadding: const EdgeInsets.all(12),
              leading: CircleAvatar(backgroundColor: Colors.indigo, child: Text(tip.title[0], style: const TextStyle(color: Colors.white))),
              title: Text(tip.title, maxLines: 1, overflow: TextOverflow.ellipsis, style: const TextStyle(fontWeight: FontWeight.bold)),
              subtitle: Text(tip.body, maxLines: 2, overflow: TextOverflow.ellipsis),
              trailing: const Icon(Icons.arrow_forward_ios, size: 16),
              
              // --- THIS IS THE UPDATED ONTAP LOGIC ---
              // Inside your ListView.builder onTap:
onTap: () {
  if (tip.id == 2) {
    Navigator.push(context, MaterialPageRoute(builder: (_) => const BusTimetableScreen()));
  } else if (tip.id == 1) {
    Navigator.push(context, MaterialPageRoute(builder: (_) => const MapScreen()));
  } else if (tip.id == 3) {
    Navigator.push(context, MaterialPageRoute(builder: (_) => const DailyTipsScreen()));
  } 
  // Add this new block:
  else if (tip.id == 4) { 
    Navigator.push(context, MaterialPageRoute(builder: (_) => const AnnouncementsScreen()));
  }
    // Inside your ListView.builder onTap:
  else if (tip.id == 5) { // Assign ID 5 to "Ask & Find" in your list
    Navigator.push(context, MaterialPageRoute(builder: (_) => const FaqScreen()));
  }
},
              // Change your onTap logic to this:
            ),
          );
        },
      ),
    );
  }
}

// --- THIS IS THE DETAIL SCREEN THAT GOES BELOW IT ---
class TipDetailScreen extends StatefulWidget {
  final CampusTip tip;
  const TipDetailScreen({super.key, required this.tip});
  @override
  State<TipDetailScreen> createState() => _TipDetailScreenState();
}

class _TipDetailScreenState extends State<TipDetailScreen> {
  bool _isSaved = false;
  Future<void> _saveTip() async {
    final prefs = await SharedPreferences.getInstance();
    final List<String> saved = prefs.getStringList('favourites') ?? [];
    if (!saved.contains(widget.tip.title)) {
      saved.add(widget.tip.title);
      await prefs.setStringList('favourites', saved);
    }
    setState(() => _isSaved = true);
    if (mounted) ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text("Saved to favourites")));
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text(widget.tip.title)),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Container(
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(color: Colors.indigo.withValues(alpha: 0.1), borderRadius: BorderRadius.circular(12)),
              child: Text(widget.tip.body, style: const TextStyle(fontSize: 16, height: 1.5)),
            ),
            const Spacer(),
            SizedBox(
              width: double.infinity,
              child: ElevatedButton.icon(
                icon: Icon(_isSaved ? Icons.check : Icons.bookmark),
                onPressed: _isSaved ? null : _saveTip,
                label: Text(_isSaved ? "Saved ✔" : "Save to Favourites"),
                style: ElevatedButton.styleFrom(padding: const EdgeInsets.all(14), shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12))),
              ),
            ),
          ],
        ),
      ),
    );
  }
}