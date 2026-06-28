import 'package:flutter/material.dart';

class AnnouncementsScreen extends StatelessWidget {
  const AnnouncementsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return DefaultTabController(
      length: 2,
      child: Scaffold(
        appBar: AppBar(
          title: const Text("Announcements & Contacts"),
          bottom: const TabBar(tabs: [Tab(text: "Announcements"), Tab(text: "Contacts")]),
        ),
        body: TabBarView(
          children: [
            // Tab 1: Announcements
            ListView(
              padding: const EdgeInsets.all(16),
              children: const [
                ListTile(leading: Icon(Icons.campaign), title: Text("Campus Security: Available 24/7 for escorts or reporting suspicious activity.")),
                ListTile(leading: Icon(Icons.campaign), title: Text("University Clinic: For sudden illnesses or medical leave certificates.")),
                ListTile(leading: Icon(Icons.campaign), title: Text("IT Helpdesk: If you get locked out of your student portal.")),
                ListTile(leading: Icon(Icons.campaign), title: Text("Student Portal: Mid-semester break starts July 10th.")),
                ListTile(leading: Icon(Icons.campaign), title: Text("UMS Facilities: Library will have extended hours during finals.")),
                ListTile(leading: Icon(Icons.campaign), title: Text("Final Exams: Schedule released on the portal.")),
              ],
            ),
            // Tab 2: Contacts
            ListView(
              padding: const EdgeInsets.all(16),
              children: const [
                ListTile(leading: Icon(Icons.security), title: Text("UMS Security Division"), subtitle: Text("088-329 440")),
                ListTile(leading: Icon(Icons.local_hospital), title: Text("Pusat Rawatan Warga"), subtitle: Text(" 088-329 054")),
                ListTile(leading: Icon(Icons.computer), title: Text("IT Helpdesk"), subtitle: Text("088-320 002")),
                ListTile(leading: Icon(Icons.contact_page), title: Text("Student Affairs"), subtitle: Text("088-200 000")),
              ],
            ),
          ],
        ),
      ),
    );
  }
}