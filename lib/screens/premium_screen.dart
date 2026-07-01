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
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(20),
        ),
        title: const Text("Upgrade to Premium"),
        content: const Text(
          "Unlock offline access, priority saved guides, and an ad-free experience for RM9.90/month.",
        ),
        actions: [
          TextButton(
            style: TextButton.styleFrom(
              foregroundColor: const Color(0xFF2E7D5B),
            ),
            onPressed: () => Navigator.pop(context),
            child: const Text("Cancel"),
          ),
          ElevatedButton(
            style: ElevatedButton.styleFrom(
              backgroundColor: const Color(0xFF2E7D5B),
              foregroundColor: Colors.white,
            ),
            onPressed: () async {
              await prefs.setBool('is_premium', true);
              if (!mounted) return;
              setState(() => _isPremium = true);
              Navigator.pop(context);
            },
            child: const Text("Subscribe"),
          ),
        ],
      ),
    );
  }

  Future<void> _cancelPremium() async {
    final prefs = await SharedPreferences.getInstance();

    final confirm = await showDialog<bool>(
      context: context,
      builder: (context) => AlertDialog(
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(20),
        ),
        title: const Text("Cancel Premium?"),
        content: const Text(
          "Are you sure you want to cancel your Premium membership?",
        ),
        actions: [
          TextButton(
            style: TextButton.styleFrom(
              foregroundColor: const Color(0xFF2E7D5B),
            ),
            onPressed: () => Navigator.pop(context, false),
            child: const Text("Keep Premium"),
          ),
          ElevatedButton(
            style: ElevatedButton.styleFrom(
              backgroundColor: Colors.red,
              foregroundColor: Colors.white,
            ),
            onPressed: () => Navigator.pop(context, true),
            child: const Text("Cancel Premium"),
          ),
        ],
      ),
    );

    if (confirm != true) return;

    await prefs.setBool('is_premium', false);

    if (!mounted) return;

    setState(() {
      _isPremium = false;
    });
  }

  Widget _benefitItem(IconData icon, String title, String desc) {
    return Container(
      margin: const EdgeInsets.only(bottom: 14),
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
      child: Row(
        children: [
          Container(
            padding: const EdgeInsets.all(12),
            decoration: BoxDecoration(
              color: const Color(0xFF2E7D5B).withValues(alpha: 0.12),
              borderRadius: BorderRadius.circular(14),
            ),
            child: Icon(icon, color: const Color(0xFF2E7D5B)),
          ),
          const SizedBox(width: 14),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(title, style: const TextStyle(fontWeight: FontWeight.bold)),
                const SizedBox(height: 4),
                Text(
                  desc,
                  style: const TextStyle(color: Colors.black54, fontSize: 13),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF7F3E8),
      appBar: AppBar(
        title: const Text(
          "Premium",
          style: TextStyle(fontWeight: FontWeight.bold, fontSize: 18),
        ),
        centerTitle: true,
        elevation: 0,
        backgroundColor: const Color(0xFF2E7D5B),
        foregroundColor: Colors.white,
      ),
      body: ListView(
        padding: const EdgeInsets.fromLTRB(16, 16, 16, 90),
        children: [
          Container(
            padding: const EdgeInsets.all(22),
            decoration: BoxDecoration(
              gradient: const LinearGradient(
                colors: [Color(0xFF2E7D5B), Color(0xFFA7C957)],
              ),
              borderRadius: BorderRadius.circular(24),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Icon(
                  _isPremium
                      ? Icons.verified_rounded
                      : Icons.workspace_premium_rounded,
                  color: Colors.white,
                  size: 42,
                ),
                const SizedBox(height: 14),
                Text(
                  _isPremium ? "Premium Activated" : "Upgrade to Premium",
                  style: const TextStyle(
                    color: Colors.white,
                    fontSize: 24,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const SizedBox(height: 8),
                Text(
                  _isPremium
                      ? "You now have access to premium campus survival features."
                      : "Unlock extra features to make your campus life easier.",
                  style: const TextStyle(color: Colors.white70, height: 1.4),
                ),
              ],
            ),
          ),

          const SizedBox(height: 24),

          const Text(
            "Premium Benefits",
            style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
          ),

          const SizedBox(height: 14),

          _benefitItem(
            Icons.offline_pin_rounded,
            "Offline Access",
            "View saved guides and tips even without internet connection.",
          ),
          _benefitItem(
            Icons.bookmark_rounded,
            "Priority Saved Guides",
            "Keep important campus information organised for quick access.",
          ),
          _benefitItem(
            Icons.block_rounded,
            "Ad-Free Experience",
            "Use the app smoothly without unnecessary distractions.",
          ),
          _benefitItem(
            Icons.tips_and_updates_rounded,
            "Exclusive Survival Hacks",
            "Get additional student tips for academic and campus life.",
          ),

          const SizedBox(height: 8),

          Container(
            padding: const EdgeInsets.all(18),
            decoration: BoxDecoration(
              color: Colors.amber.withValues(alpha: 0.15),
              borderRadius: BorderRadius.circular(18),
            ),
            child: Text(
              _isPremium
                ? "Your Premium membership is currently active.\nYou can cancel anytime from this page."
                : "RM9.90 / month\nCancel anytime. Designed for students who want extra convenience.",
              style: const TextStyle(
                height: 1.5,
                fontWeight: FontWeight.w600,
              ),
            ),
          ),

          const SizedBox(height: 20),

          SizedBox(
            width: double.infinity,
            child: ElevatedButton(
              onPressed: _isPremium ? _cancelPremium : _upgrade,
              style: ElevatedButton.styleFrom(
                backgroundColor: const Color(0xFF2E7D5B),
                foregroundColor: Colors.white,
                disabledBackgroundColor: Colors.grey.shade300,
                disabledForegroundColor: Colors.grey.shade600,
                padding: const EdgeInsets.all(16),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(16),
                ),
              ),
              child: Text(
                _isPremium ? "Cancel Premium" : "Upgrade Now",
                style: const TextStyle(fontWeight: FontWeight.bold),
              ),
            ),
          ),
        ],
      ),
    );
  }
}