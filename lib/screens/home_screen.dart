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

  List<String> _savedGuides = [];
  bool _isPremium = false;
  @override
  void initState() {
    super.initState();
    _fetchTips();
    _loadSavedGuides();
    _loadPremium();
  }

  String _cleanTitle(String title) {
    return title.replaceAll(RegExp(r'^[^\w]+'), '').trim();
  }

  Future<void> _fetchTips() async {
    try {
      final apiData = await ApiService().fetchTips();
      debugPrint("Successfully loaded ${apiData.length} API posts.");

      final List<CampusTip> myCustomTips = [
        CampusTip(
          id: 1,
          title: '🗺️ Interactive Campus Map',
          body: 'Find the shortest walking routes between faculties, colleges, and campus facilities.',
        ),
        CampusTip(
          id: 2,
          title: '🚌 Shuttle Bus Timetable',
          body: 'View shuttle routes, arrival times, and campus bus schedules in one place.',
        ),
        CampusTip(
          id: 3,
          title: '💡 Daily Tips for Newbies',
          body: 'Discover useful study, campus life, and survival tips for new students every day.',
        ),
        CampusTip(
          id: 4,
          title: '📢 Announcements & Contacts',
          body: 'Stay updated with campus announcements, emergency notices, and important contacts.',
        ),
        CampusTip(
          id: 5,
          title: '❓ Ask & Find (FAQ)',
          body: 'Search common questions about campus services, registration, facilities and student life.',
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

 IconData _getIcon(int id) {
  switch (id) {
    case 1:
      return Icons.map;
    case 2:
      return Icons.directions_bus;
    case 3:
      return Icons.lightbulb;
    case 4:
      return Icons.campaign;
    case 5:
      return Icons.help_outline;
    default:
      return Icons.school;
    }
  }

  Future<void> _saveGuide(String title) async {
    final prefs = await SharedPreferences.getInstance();
    final saved = prefs.getStringList('favourites') ?? [];

    final cleanTitle = _cleanTitle(title);

    if (saved.contains(cleanTitle)) {
      saved.remove(cleanTitle);
    } else {
      saved.add(cleanTitle);
    }
    
    await prefs.setStringList('favourites', saved);

    setState((){
      _savedGuides = saved;
    });
  }

  Future<void> _loadSavedGuides() async {
    final prefs = await SharedPreferences.getInstance();
    final saved = prefs.getStringList('favourites') ?? [];

    setState(() {
      _savedGuides = saved;
    });
  }

  Future<void> _loadPremium() async {
    final prefs = await SharedPreferences.getInstance();
    setState(() {
      _isPremium = prefs.getBool('is_premium') ?? false;
    });
  }

  @override
  Widget build(BuildContext context) {
    if (_isLoading) {
      return const Scaffold(body: Center(child: CircularProgressIndicator()));
    }

    if (_errorMessage != null) {
      return Scaffold(body: Center(child: Text(_errorMessage!)));
    }

    return Scaffold(
      backgroundColor: const Color(0xFFF7F3E8),
      appBar: AppBar(
        title: const Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(
              Icons.school_rounded,
              color: Colors.white,
              size: 26,
            ),
            SizedBox(width: 8),
            Text(
              "Uni Survival Guide",
              style: TextStyle(
                fontWeight: FontWeight.bold,
              ),
            ),
          ],
        ),
        centerTitle: true,
        elevation: 0,
        backgroundColor: const Color(0xFF2E7D5B),
        foregroundColor: Colors.white,
      ),
      body: ListView(
        padding: const EdgeInsets.fromLTRB(
          16,
          16,
          16,
          90,
        ),
        children: [
          Container(
            padding: const EdgeInsets.all(20),
            decoration: BoxDecoration(
              gradient: const LinearGradient(
                colors: [
                 Color(0xFF2E7D5B),
                 Color(0xFFA7C957),
                ],
              ),
            borderRadius: BorderRadius.circular(24),
            ),
            child: Stack(
              children: [
                Positioned(
                  right: -5,
                  top: -5,
                  child: Icon(
                    Icons.school_rounded,
                    size: 90,
                    color: Colors.white.withValues(alpha: 0.12),
                  ),
                ),
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Text(
                      "Welcome, New Student 👋",
                      style: TextStyle(
                        color: Colors.white,
                        fontSize: 22,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    const SizedBox(height: 8),
                    const Text(
                      "Your all-in-one campus companion for navigating university life.",
                      style: TextStyle(
                        color: Colors.white70,
                        fontSize: 15,
                        height: 1.4,
                      ),
                    ),
                    if (_isPremium) ...[
                      const SizedBox(height: 12),
                      Container(
                        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                        decoration: BoxDecoration(
                          color: Colors.white.withValues(alpha: 0.18),
                          borderRadius: BorderRadius.circular(20),
                        ),
                        child: const Row(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            Icon(
                              Icons.workspace_premium_rounded,
                              color: Colors.amber,
                              size: 18,
                            ),
                            SizedBox(width: 6),
                            Text(
                              "Premium Member",
                              style: TextStyle(
                                color: Colors.white,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ],
                ),
              ],
            ),
          ),

          const SizedBox(height: 24),
          const Text(
            "Today’s Tip",
            style: TextStyle(
              fontSize: 18,
              fontWeight: FontWeight.bold,
            ),
          ),

          const SizedBox(height: 12),

          Container(
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(18),
              boxShadow: [
                BoxShadow(
                  color: Colors.black.withValues(alpha: 0.05),
                  blurRadius: 10,
                  offset: const Offset(0, 4),
                ),
              ],
            ),
            child: const Row(
              children: [
                CircleAvatar(
                  backgroundColor: Color(0xFFE8F5E9),
                  child: Icon(
                    Icons.tips_and_updates_rounded,
                    color: Color(0xFF2E7D5B),
                  ),
                ),
                SizedBox(width: 12),
                Expanded(
                  child: Text(
                    "Always bring your student ID when visiting campus facilities.",
                    style: TextStyle(
                      color: Colors.black54,
                      fontSize: 13,
                      height: 1.3,
                    ),
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 24),

          const Text(
            "Quick Access",
            style: TextStyle(
              fontSize: 20,
              fontWeight: FontWeight.bold,
            ),
          ),

          const SizedBox(height: 4),
          const Text(
            "Choose a category to explore campus resources.",
            style: TextStyle(
              color: Colors.black54,
              fontSize: 13,
            ),
          ),
        
          const SizedBox(height: 16),

          ..._tips.map((tip) {
            return Container(
              margin: const EdgeInsets.only(bottom: 14),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(18),
                boxShadow: [
                  BoxShadow(
                    color: Colors.black.withValues(alpha: 0.06),
                    blurRadius: 10,
                    offset: const Offset(0, 4),
                  ),
                ],
              ),
              child: ListTile(
                contentPadding: const EdgeInsets.symmetric(
                  horizontal: 16,
                  vertical: 12,
                ),
                leading: Container(
                  width: 54,
                  height: 54,
                  decoration: BoxDecoration(
                    gradient: const LinearGradient(
                      colors: [Color(0xFF2E7D5B), Color(0xFFA7C957)],
                      ),
                    borderRadius: BorderRadius.circular(18),
                  ),
                  child: Icon(
                    _getIcon(tip.id),
                    color: Colors.white,
                    size: 28,
                  ),
                ),
                title: Text(
                  _cleanTitle(tip.title),
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: const TextStyle(
                    fontWeight: FontWeight.bold,
                    fontSize: 15,
                  ),
                ),
                subtitle: Padding(
                  padding: const EdgeInsets.only(top: 8),
                  child: Text(
                    tip.body,
                    textAlign: TextAlign.justify,
                    maxLines: 3,
                    overflow: TextOverflow.ellipsis,
                    style: const TextStyle(
                      height: 1.4,
                      color: Colors.black54,
                      fontSize: 12,
                    ),
                  ),
                ),
                trailing: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    IconButton(
                      icon: Icon(
                        _savedGuides.contains(_cleanTitle(tip.title))
                          ? Icons.bookmark_rounded
                          : Icons.bookmark_border_rounded,
                        color: Color(0xFF2E7D5B),
                      ),
                      onPressed: () => _saveGuide(tip.title),
                    ),
                    const Icon(Icons.arrow_forward_ios, size: 16),
                  ],
                ),

                onTap: (){
                  if (tip.id == 1) {
                    Navigator.push(context, MaterialPageRoute(builder: (_) => const MapScreen()));
                  } else if (tip.id == 2) {
                    Navigator.push(context, MaterialPageRoute(builder: (_) => const BusTimetableScreen()));
                  } else if (tip.id == 3) {
                    Navigator.push(context, MaterialPageRoute(builder: (_) => const DailyTipsScreen()));
                  } else if (tip.id == 4) {
                    Navigator.push(context, MaterialPageRoute(builder: (_) => const AnnouncementsScreen()));
                  } else if (tip.id == 5) {
                    Navigator.push(context, MaterialPageRoute(builder: (_) => const FaqScreen()));
                  }
                },
              ),
            );
          }),
        ],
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