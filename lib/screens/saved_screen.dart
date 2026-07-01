import 'dart:math';

import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

class SavedScreen extends StatefulWidget {
  const SavedScreen({super.key});

  @override
  State<SavedScreen> createState() => _SavedScreenState();
}

class _SavedScreenState extends State<SavedScreen> {
  List<String> savedItems = [];

  @override
  void initState() {
    super.initState();
    _loadData();
  }

  Future<void> _loadData() async {
    final prefs = await SharedPreferences.getInstance();
    final data = prefs.getStringList('favourites') ?? [];

    setState(() {
      savedItems = data;
    });
  }

  Future<void> _removeItem(String item) async {
    final prefs = await SharedPreferences.getInstance();
    final data = prefs.getStringList('favourites') ?? [];

    data.remove(item);
    await prefs.setStringList('favourites', data);

    setState(() {
      savedItems = data;
    });
  }
  
  IconData _getGuideIcon(String title) {
    final t = title.toLowerCase();

    if (t.contains("map")) {
      return Icons.map_rounded;
    }

    if (t.contains("bus")) {
      return Icons.directions_bus_rounded;
    }

    if (t.contains("tip") ||
      t.contains("student id") ||
      t.contains("schedule")) {
    return Icons.lightbulb_rounded;
    }

    if (t.contains("announcement")) {
      return Icons.campaign_rounded;
    }

    if (t.contains("faq")) {
      return Icons.help_outline_rounded;
    }

    return Icons.bookmark_rounded;
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF7F3E8),
      
      appBar: AppBar(
        title: const Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(Icons.bookmark_rounded),
            SizedBox(width: 8),
            Text("Saved Guide"),
          ],
        ),
        centerTitle: true,
      ),

      body: savedItems.isEmpty
          ? const Center(
              child: Padding(
                padding: EdgeInsets.all(24),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Icon(  
                      Icons.bookmark_rounded,
                      size: 90, color: Color(0xFF2E7D5B),
                    ),
                    SizedBox(height: 20),
                    Text(
                      "No Saved Guides",
                      style: TextStyle(
                        fontSize: 22, 
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  SizedBox(height: 8),
                  Text(
                    "Save your favourite campus guides to access them quickly anytime.",
                    textAlign: TextAlign.center,
                    style: TextStyle(
                      color: Colors.black54,
                      height: 1.5,
                    ),
                  )  
                ],
              ),
            ),
          )
          : ListView.builder(
              padding: const EdgeInsets.fromLTRB(16, 16, 16, 90),
              itemCount: savedItems.length + 1,
              itemBuilder: (context, index) {
                if (index == 0){
                  return Container(
                    margin: const EdgeInsets.only(bottom: 16),
                    padding: const EdgeInsets.all(18),
                    decoration: BoxDecoration(
                      gradient: const LinearGradient(
                        colors: [
                        Color(0xFF2E7D5B),
                        Color(0xFFA7C957),
                        ],
                      ),
                      borderRadius: BorderRadius.circular(20),
                    ),
                    child: Text(
                      "${savedItems.length} Saved Guides\nKeep your favourite campus resources here.",
                      style: const TextStyle(
                        color: Colors.white,
                        fontSize: 15,
                        height: 1.5,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  );
                }
                final item = savedItems[index - 1];

                return Card(
                  elevation: 2,
                  margin: const EdgeInsets.symmetric(
                      horizontal: 12, vertical: 8),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(14),
                  ),
                  child: ListTile(
                    leading: Container(
                      padding: const EdgeInsets.all(12),
                      decoration: BoxDecoration(
                        color: Colors.green.withValues(alpha: 0.12),
                        borderRadius: BorderRadius.circular(14),
                      ),
                      child: Icon(
                        _getGuideIcon(item),
                        color: const Color(0xFF2E7D5B),
                      ),
                    ),
                    title: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Container(
                          padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                          decoration: BoxDecoration(
                            color: const Color(0xFF2E7D5B).withValues(alpha: 0.12),
                            borderRadius: BorderRadius.circular(12),
                          ),
                          child: const Text(
                            "SAVED",
                            style: TextStyle(
                              color: Color(0xFF2E7D5B),
                              fontSize: 10,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ),
                        const SizedBox(height: 6),
                        Text(
                          item,
                          maxLines: 2,
                          overflow: TextOverflow.ellipsis,
                          style: const TextStyle(
                            fontWeight: FontWeight.w600,
                            fontSize: 16,
                          ),
                        ),
                      ],
                    ),

                    subtitle: const Padding(
                      padding: EdgeInsets.only(top: 6),
                      child: Text(
                        "Saved for quick access",
                        style: TextStyle(
                          color: Colors.black54,
                          fontSize: 13,
                        ),
                      ),
                    ),

                    trailing: IconButton(
                      icon: Icon(
                        Icons.delete_outline_rounded,
                        color:Colors.grey.shade500,
                      ),
                      onPressed: () => _removeItem(item),
                    ),
                  ),
                );
              },
            ),
    );
  }
}