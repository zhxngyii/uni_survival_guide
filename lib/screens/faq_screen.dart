import 'package:flutter/material.dart';

class FaqScreen extends StatefulWidget {
  const FaqScreen({super.key});

  @override
  State<FaqScreen> createState() => _FaqScreenState();
}

class _FaqScreenState extends State<FaqScreen> {
  // Your FAQ Database
  final List<Map<String, String>> _allFaqs = [
    {"question": "When does course registration open?", "answer": "Course registration typically opens 2 weeks before the semester starts via SMPWeb."},
    {"question": "Where is the health clinic?", "answer": "The university clinic is located near the Stadium."},
    {"question": "How do I get my student ID card?", "answer": "Visit the UMS Security Division office with your offer letter."},
    {"question": "What Wi-Fi network should I use?", "answer": "Connect to 'eduroam' using your matric number and password."},
    {"question": "Where can I eat on campus?", "answer": "Cafeterias are available in KKTPAR, KKTM, KKTF and at Faculty buildings."},
  ];

  List<Map<String, String>> _filteredFaqs = [];

  @override
  void initState() {
    super.initState();
    _filteredFaqs = _allFaqs;
  }

  void _runFilter(String enteredKeyword) {
    List<Map<String, String>> results = [];
    if (enteredKeyword.isEmpty) {
      results = _allFaqs;
    } else {
      results = _allFaqs.where((faq) => faq['question']!.toLowerCase().contains(enteredKeyword.toLowerCase())).toList();
    }
    setState(() => _filteredFaqs = results);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF7F3EB),
      appBar: AppBar(
        title: const Text(
          "Ask & Find (FAQ)",
          style: TextStyle(fontWeight: FontWeight.bold, fontSize: 18),
        ),
        centerTitle: true, 
        elevation: 0,
        backgroundColor: const Color(0xFF2E7F5B),
        foregroundColor: Colors.white,
    ),
      body: Column(
        children: [
          // Search Bar
          Padding(
            padding: const EdgeInsets.all(16),
            child: TextField(
              decoration: InputDecoration(
                hintText: 'Search FAQs...',
                prefixIcon: const Icon(
                  Icons.search_rounded,
                  color: Color(0xFF2E7D5B),
                ),
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(18),
                  borderSide: BorderSide.none,
                ),
                filled: true,
                fillColor: Colors.white,
                contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 16),
              ),
            ),
          ),
          // FAQ List
          Expanded(
            child: ListView.builder(
              itemCount: _filteredFaqs.length,
              itemBuilder: (context, index) => Card(
                elevation: 0,
                color: Colors.white,
                margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(18),
                ),
                child: ListTile(
                  contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
                  leading: Container(
                    padding: const EdgeInsets.all(10),
                    decoration: BoxDecoration(
                      color: const Color(0xFF2E7D5B).withValues(alpha: 0.12),
                      borderRadius: BorderRadius.circular(14),
                    ),
                    child: const Icon(
                      Icons.help_outline_rounded,
                      color: Color(0xFF2E7D5B),
                    ),
                  ),
                  title: Text(
                    _filteredFaqs[index]['question']!,
                    style: const TextStyle(fontWeight: FontWeight.bold),
                  ),
                  trailing: const Icon(Icons.arrow_forward_ios, size: 16),
                  onTap: () => showDialog(
                    context: context,
                    builder: (_) => AlertDialog(
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(20),
                      ),
                      title: Text(_filteredFaqs[index]['question']??"FAQ"),
                      content: Text(_filteredFaqs[index]['answer']??"No answer available."),
                      actions: [
                        TextButton(
                          style: TextButton.styleFrom(
                            foregroundColor: const Color(0xFF2E7D5B),
                          ),
                          onPressed: () => Navigator.pop(context),
                          child: const Text("Close"),
                        ),
                      ],
                    ),
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}