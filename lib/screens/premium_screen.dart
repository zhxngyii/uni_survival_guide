import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

class PremiumScreen extends StatefulWidget {
  const PremiumScreen({super.key});

  @override
  State<PremiumScreen> createState() => _PremiumScreenState();
}

class _PremiumScreenState extends State<PremiumScreen> {
  bool _isPremium = false;

  @override
  void initState() {
    super.initState();
    _loadStatus();
  }

  Future<void> _loadStatus() async {
    final prefs = await SharedPreferences.getInstance();
    setState(() {
      _isPremium = prefs.getBool('is_premium') ?? false;
    });
  }

  Future<void> _upgrade() async {
    final prefs = await SharedPreferences.getInstance();

    await showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text("Upgrade to Premium"),
        content: const Text(
          "Unlock exclusive campus survival features:\n\n"
          "• Offline access to tips\n"
          "• Priority saved items\n"
          "• Ad-free experience\n\n"
          "Subscription: RM9.90/month",
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text("Cancel"),
          ),
          ElevatedButton(
            onPressed: () async {
              await prefs.setBool('is_premium', true);
             if (!mounted) return; // Add this line
             setState(() => _isPremium = true);
Navigator.pop(context);
            },
            child: const Text("Subscribe"),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Premium")),

      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                gradient: const LinearGradient(
                  colors: [Colors.indigo, Colors.blue],
                ),
                borderRadius: BorderRadius.circular(12),
              ),
              child: Text(
                _isPremium
                    ? "You are a Premium Member ✔"
                    : "Upgrade to Premium",
                style: const TextStyle(
                  color: Colors.white,
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),

            const SizedBox(height: 20),

            const Text(
              "Premium Benefits",
              style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.bold,
              ),
            ),

            const SizedBox(height: 10),

            const Text("✔ Offline campus survival tips"),
            const Text("✔ Priority access to saved items"),
            const Text("✔ Ad-free experience"),
            const Text("✔ Exclusive university hacks"),

            const Spacer(),

            SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                onPressed: _isPremium ? null : _upgrade,
                style: ElevatedButton.styleFrom(
                  padding: const EdgeInsets.all(14),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                ),
                child: Text(
                  _isPremium
                      ? "Already Premium ✔"
                      : "Upgrade Now (RM9.90)",
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}