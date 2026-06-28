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
      appBar: AppBar(title: const Text("Ask & Find (FAQ)"), elevation: 0),
      body: Column(
        children: [
          // Search Bar
          Padding(
            padding: const EdgeInsets.all(16),
            child: TextField(
              onChanged: (value) => _runFilter(value),
              decoration: InputDecoration(
                hintText: 'e.g. "Where is the library?"',
                prefixIcon: const Icon(Icons.search),
                border: OutlineInputBorder(borderRadius: BorderRadius.circular(12)),
                filled: true,
                fillColor: Colors.white,
              ),
            ),
          ),
          // FAQ List
          Expanded(
            child: ListView.builder(
              itemCount: _filteredFaqs.length,
              itemBuilder: (context, index) => Card(
                margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 6),
                child: ListTile(
                  title: Text(_filteredFaqs[index]['question']!),
                  trailing: const Icon(Icons.arrow_forward_ios, size: 16),
                  onTap: () => showDialog(
                    context: context,
                    builder: (_) => AlertDialog(
                      title: Text(_filteredFaqs[index]['question']!),
                      content: Text(_filteredFaqs[index]['answer']!),
                      actions: [TextButton(onPressed: () => Navigator.pop(context), child: const Text("Close"))],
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