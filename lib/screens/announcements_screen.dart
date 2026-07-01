import 'package:flutter/material.dart';

class AnnouncementsScreen extends StatelessWidget {
  const AnnouncementsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return DefaultTabController(
      length: 2,
      child: Scaffold(
        backgroundColor: const Color(0xFFF7F3E8),
        appBar: AppBar(
          title: const Text(
            "Announcements & Contacts",
            style: TextStyle(fontWeight: FontWeight.bold, fontSize: 18),
          ),
          centerTitle: true,
          elevation: 0,
          backgroundColor: const Color(0xFF2E7D5B),
          foregroundColor: Colors.white,
          bottom: const TabBar(
            indicatorColor: Colors.white,
            labelColor: Colors.white,
            unselectedLabelColor: Colors.white70,
            tabs: [
              Tab(icon: Icon(Icons.campaign_rounded), text: "News"),
              Tab(icon: Icon(Icons.call_rounded), text: "Contacts"),
            ],
          ),
        ),
        body: const TabBarView(
          children: [
            _AnnouncementList(),
            _ContactList(),
          ],
        ),
      ),
    );
  }
}

class _AnnouncementList extends StatelessWidget {
  const _AnnouncementList();

  Color _badgeColor(String tag) {
    switch (tag) {
      case "Safety":
        return Colors.red;
      case "Health":
        return Colors.green;
      case "Academic":
        return Colors.blue;
      case "Facility":
        return Colors.orange;
      case "Support":
        return Colors.purple;
      case "Exam":
        return Colors.deepOrange;
      default:
        return Colors.grey;
    }
  }

  @override
  Widget build(BuildContext context) {
    final announcements = [
      {
        "title": "Campus Security Available 24/7",
        "desc": "Students may contact security for escorts or to report suspicious activity.",
        "tag": "Safety",
        "icon": Icons.security_rounded,
      },
      {
        "title": "University Clinic Services",
        "desc": "Visit Pusat Rawatan Warga for minor illnesses or medical certificates.",
        "tag": "Health",
        "icon": Icons.local_hospital_rounded,
      },
      {
        "title": "IT Helpdesk Support",
        "desc": "Contact IT Helpdesk if you are locked out of your student portal.",
        "tag": "Support",
        "icon": Icons.computer_rounded,
      },
      {
        "title": "Mid-Semester Break",
        "desc": "Mid-semester break starts on July 10. Check the student portal for updates.",
        "tag": "Academic",
        "icon": Icons.event_rounded,
      },
      {
        "title": "Extended Library Hours",
        "desc": "The library will extend operating hours during final examination week.",
        "tag": "Facility",
        "icon": Icons.local_library_rounded,
      },
      {
        "title": "Final Exam Schedule Released",
        "desc": "Students can view their final examination schedule through the student portal.",
        "tag": "Exam",
        "icon": Icons.assignment_rounded,
      },
    ];

    return ListView.builder(
      padding: const EdgeInsets.fromLTRB(16, 16, 16, 90),
      itemCount: announcements.length + 2,
      itemBuilder: (context, index) {
        if (index == 0) {
          return Container(
            margin: const EdgeInsets.only(bottom: 18),
            child: const Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  "Latest Announcements",
                  style: TextStyle(
                    fontSize: 22,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                SizedBox(height: 6),
                Text(
                  "Stay updated with important campus news and official notices.",
                  style: TextStyle(
                    color: Colors.black54,
                    height: 1.4,
                  ),
                ),
              ],
            ),
          );
        }

        if (index == announcements.length + 1) {
          return Container(
            margin: const EdgeInsets.only(top: 8),
            padding: const EdgeInsets.all(18),
            decoration: BoxDecoration(
              color: Colors.amber.withValues(alpha: 0.15),
              borderRadius: BorderRadius.circular(18),
            ),
            child: const Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Icon(
                  Icons.notifications_active_rounded,
                  color: Colors.orange,
                ),
                SizedBox(width: 12),
                Expanded(
                  child: Text(
                    "Reminder: Check your student portal regularly for the latest announcements and examination schedules.",
                    style: TextStyle(
                      fontSize: 13,
                      height: 1.4,
                    ),
                  ),
                ),
              ],
            ),
          );
        }
        final item = announcements[index - 1];

        final badgeColor = _badgeColor(item["tag"] as String);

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
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Container(
                padding: const EdgeInsets.all(12),
                decoration: BoxDecoration(
                  color: const Color(0xFF2E7D5B).withValues(alpha: 0.12),
                  borderRadius: BorderRadius.circular(14),
                ),
                child: Icon(
                  item["icon"] as IconData,
                  color: const Color(0xFF2E7D5B),
                ),
              ),
              const SizedBox(width: 14),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      item["title"] as String,
                      style: const TextStyle(
                        fontWeight: FontWeight.bold,
                        fontSize: 15,
                      ),
                    ),
                    const SizedBox(height: 6),
                    Text(
                      item["desc"] as String,
                      style: const TextStyle(
                        color: Colors.black54,
                        height: 1.4,
                        fontSize: 13,
                      ),
                    ),
                    const SizedBox(height: 10),
                    Container(
                      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
                      decoration: BoxDecoration(
                        color: badgeColor.withValues(alpha: 0.15),
                        borderRadius: BorderRadius.circular(12),
                      ),
                      child: Text(
                        item["tag"] as String,
                        style: TextStyle(
                          color: badgeColor,
                          fontSize: 11,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        );
      },
    );
  }
}

class _ContactList extends StatelessWidget {
  const _ContactList();

  @override
  Widget build(BuildContext context) {
    final contacts = [
      {
        "title": "UMS Security Division",
        "phone": "088-329 440",
        "desc": "For campus safety assistance and emergency reports.",
        "icon": Icons.security_rounded,
      },
      {
        "title": "Pusat Rawatan Warga",
        "phone": "088-329 054",
        "desc": "For medical consultation and health-related support.",
        "icon": Icons.local_hospital_rounded,
      },
      {
        "title": "IT Helpdesk",
        "phone": "088-320 002",
        "desc": "For student portal, login, and system access issues.",
        "icon": Icons.computer_rounded,
      },
      {
        "title": "Student Affairs",
        "phone": "088-200 000",
        "desc": "For student services, welfare, and administrative support.",
        "icon": Icons.contact_page_rounded,
      },
    ];

    return ListView.builder(
      padding: const EdgeInsets.fromLTRB(16, 16, 16, 90),
      itemCount: contacts.length,
      itemBuilder: (context, index) {
        final item = contacts[index];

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
                child: Icon(
                  item["icon"] as IconData,
                  color: const Color(0xFF2E7D5B),
                ),
              ),
              const SizedBox(width: 14),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      item["title"] as String,
                      style: const TextStyle(
                        fontWeight: FontWeight.bold,
                        fontSize: 15,
                      ),
                    ),
                    const SizedBox(height: 4),
                    Text(
                      item["desc"] as String,
                      style: const TextStyle(
                        color: Colors.black54,
                        fontSize: 13,
                        height: 1.4,
                      ),
                    ),
                    const SizedBox(height: 8),
                    Text(
                      item["phone"] as String,
                      style: const TextStyle(
                        color: Color(0xFF2E7D5B),
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ],
                ),
              ),
              const Icon(Icons.call_rounded, color: Color(0xFF2E7D5B)),
            ],
          ),
        );
      },
    );
  }
}