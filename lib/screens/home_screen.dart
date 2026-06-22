import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../services/api_service.dart';
import '../models/campus_tip.dart';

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
      final data = await ApiService().fetchTips();

      setState(() {
        _tips = data;
        _isLoading = false;
      });
    } catch (e) {
      setState(() {
        _errorMessage =
            "Unable to load campus tips. Check internet connection.";
        _isLoading = false;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    if (_isLoading) {
      return const Scaffold(
        body: Center(child: CircularProgressIndicator()),
      );
    }

    if (_errorMessage != null) {
      return Scaffold(
        body: Center(
          child: Text(
            _errorMessage!,
            textAlign: TextAlign.center,
          ),
        ),
      );
    }

    return Scaffold(
      appBar: AppBar(
        title: const Text("Uni Survival Guide"),
      ),

      body: ListView.builder(
        itemCount: _tips.length,
        itemBuilder: (context, index) {
          final tip = _tips[index];

          return Card(
            elevation: 2,
            margin: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(16),
            ),
            child: ListTile(
              contentPadding: const EdgeInsets.all(12),

              leading: CircleAvatar(
                backgroundColor: Colors.indigo,
                child: Text(
                  tip.title.isNotEmpty ? tip.title[0] : "?",
                  style: const TextStyle(color: Colors.white),
                ),
              ),

              title: Text(
                tip.title,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: const TextStyle(fontWeight: FontWeight.bold),
              ),

              subtitle: Text(
                tip.body,
                maxLines: 2,
                overflow: TextOverflow.ellipsis,
              ),

              trailing: const Icon(Icons.arrow_forward_ios, size: 16),

              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (_) => TipDetailScreen(tip: tip),
                  ),
                );
              },
            ),
          );
        },
      ),
    );
  }
}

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

    final List<String> saved =
        prefs.getStringList('favourites') ?? [];

    if (!saved.contains(widget.tip.title)) {
      saved.add(widget.tip.title);
      await prefs.setStringList('favourites', saved);
    }

    setState(() {
      _isSaved = true;
    });

    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text("Saved to favourites")),
    );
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
              decoration: BoxDecoration(
                color: Colors.indigo.withOpacity(0.1),
                borderRadius: BorderRadius.circular(12),
              ),
              child: Text(
                widget.tip.body,
                style: const TextStyle(
                  fontSize: 16,
                  height: 1.5,
                ),
              ),
            ),

            const Spacer(),

            SizedBox(
              width: double.infinity,
              child: ElevatedButton.icon(
                icon: Icon(_isSaved ? Icons.check : Icons.bookmark),
                onPressed: _isSaved ? null : _saveTip,
                label: Text(
                  _isSaved ? "Saved ✔" : "Save to Favourites",
                ),
                style: ElevatedButton.styleFrom(
                  padding: const EdgeInsets.all(14),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}