import 'package:flutter/material.dart';

class BusTimetableScreen extends StatelessWidget {
  const BusTimetableScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return DefaultTabController(
      length: 2,
      child: Scaffold(
        backgroundColor: const Color(0xFFF7F3E8),
        appBar: AppBar(
          title: const Text(
            "Shuttle Bus Timetable", 
            style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
          ),
          centerTitle: true,
          elevation: 0,
          backgroundColor: const Color(0xFF2E7D5B),
          foregroundColor: Colors.white,
          bottom: const TabBar(
            indicatorColor: Colors.white,
            labelColor: Colors.white,
            unselectedLabelColor: Colors.white70,
            indicatorWeight: 3,
            tabs: [
              Tab(icon: Icon(Icons.route), text: "Route A (Academic)"),
              Tab(icon: Icon(Icons.directions_bus), text: "Route B (Residential)"),
            ],
          ),
        ),
        body: const TabBarView(
          children: [
            _RouteList(route: 'A'),
            _RouteList(route: 'B'),
          ],
        ),
      ),
    );
  }
}

class _RouteList extends StatelessWidget {
  final String route;
  const _RouteList({required this.route});

  @override
  Widget build(BuildContext context) {
    // Simulated UMS Route Data
    final List<Map<String, dynamic>> stops = route == 'A'
        ? [
            {"stop": "Kolej Kediaman (KK1)", "time": "08:00 AM", "status": "passed"},
            {"stop": "Faculty of Computing (FKI)", "time": "08:15 AM", "status": "current"},
            {"stop": "Dewan Kuliah Pusat (DKP)", "time": "08:25 AM", "status": "upcoming"},
            {"stop": "UMS Main Library", "time": "08:35 AM", "status": "upcoming"},
            {"stop": "Faculty of Business", "time": "08:45 AM", "status": "upcoming"},
          ]
        : [
            {"stop": "Kolej Kediaman (KK2)", "time": "08:00 AM", "status": "passed"},
            {"stop": "Pusat Rawatan Warga", "time": "08:10 AM", "status": "passed"},
            {"stop": "UMS Mosque", "time": "08:20 AM", "status": "current"},
            {"stop": "Faculty of Science", "time": "08:30 AM", "status": "upcoming"},
            {"stop": "Main Bus Stop", "time": "08:40 AM", "status": "upcoming"},
          ];

    return Column(
      children: [
        // Live "Next Bus" Status Card
        Container(
          width: double.infinity,
          margin: const EdgeInsets.all(16),
          padding: const EdgeInsets.all(20),
          decoration: BoxDecoration(
            gradient: const LinearGradient(
              colors: [Color(0xFF2E7D5B), Color(0xFFA7C957)],
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
            ),
            borderRadius: BorderRadius.circular(16),
            boxShadow: [
              BoxShadow(
                color: Color(0xFF2E7D5B).withValues(alpha: 0.25),
                blurRadius: 10,
                offset: const Offset(0, 5),
              ),
            ],
          ),
          child: Row(
            children: [
              const Icon(Icons.departure_board, color: Colors.white, size: 40),
              const SizedBox(width: 16),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Text("NEXT BUS ARRIVING IN", style: TextStyle(color: Colors.white70, fontSize: 12, fontWeight: FontWeight.bold)),
                    const SizedBox(height: 4),
                    const Text("5 Mins", style: TextStyle(color: Colors.white, fontSize: 24, fontWeight: FontWeight.bold)),
                    const SizedBox(height: 4),
                    Text("📍 Approaching: ${stops.firstWhere((s) => s['status'] == 'current')['stop']}", 
                        style: const TextStyle(color: Colors.white, fontSize: 12),
                        maxLines: 1, overflow: TextOverflow.ellipsis),
                  ],
                ),
              ),
            ],
          ),
        ),

        // Timeline List of Stops
        Expanded(
          child: ListView.builder(
            padding: const EdgeInsets.fromLTRB(16, 0, 16, 16),
            itemCount: stops.length + 1,
            itemBuilder: (context, index) {
              if (index == stops.length){
                return Container(
                  margin: const EdgeInsets.only(top:4, bottom:16),
                  padding: const EdgeInsets.all(16),
                  decoration: BoxDecoration(
                    color: Colors.amber.withValues(alpha: 0.15),
                    borderRadius: BorderRadius.circular(18),
                  ),
                  child: const Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Icon(
                        Icons.lightbulb_rounded,
                        color: Colors.orange,
                        size: 24,
                      ),
                      SizedBox(width: 12),
                      Expanded(
                        child: Text(
                          "Student Tip: Bus stops are usually busier between 7:30-9:00 AM and 4:00-6:00 PM. Arrive a few minutes earlier during peak hours.",
                          style: TextStyle(
                            fontSize: 13,
                            height: 1.4,
                            color: Colors.black87,
                          ),
                        ), 
                      ),
                    ],
                  ),
                );
              }

              final stop = stops[index];
              final isCurrent = stop["status"] == "current";
              final isPassed = stop["status"] == "passed";

              return Container(
                margin: const EdgeInsets.only(bottom: 12),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(12),
                  border: isCurrent ? Border.all(color: const Color(0xFF2E7D5B), width: 2) : null,
                  boxShadow: [
                    BoxShadow(color: Colors.black.withValues(alpha: 0.05), blurRadius: 5, offset: const Offset(0, 2)),
                  ],
                ),
                child: ListTile(
                  leading: Icon(
                        isPassed 
                          ? Icons.check_circle 
                          : (isCurrent ? Icons.directions_bus : Icons.radio_button_unchecked),
                        color: isPassed  
                            ? Colors.grey 
                            : (isCurrent ? const Color(0xFF2E7D5B) : Colors.grey),
                      ),
                  title: Row(
                    children: [
                      Expanded(
                        child: Text(
                          stop["stop"],
                          style: TextStyle(
                            fontWeight: isCurrent ? FontWeight.bold : FontWeight.normal,
                            color: isPassed ? Colors.grey : Colors.black,
                            decoration: isPassed ? TextDecoration.lineThrough : null,
                          ),
                        ),
                      ),
                      if (isCurrent)
                        Container(
                          margin: const EdgeInsets.only(left: 8),
                          padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                          decoration: BoxDecoration(
                            color: const Color(0xFF2E7D5B).withValues(alpha: 0.12),
                            borderRadius: BorderRadius.circular(12),
                          ),
                          child: const Text(
                            "CURRENT",
                            style: TextStyle(
                              color: Color(0xFF2E7D5B),
                              fontSize: 10,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ),
                    ],                         
                  ),
                  trailing: Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 12,
                      vertical: 6,
                    ),
                    decoration: BoxDecoration(
                      color: isCurrent
                        ? const Color(0xFF2E7D5B).withValues(alpha: 0.12)
                        : Colors.grey.withValues(alpha: 0.1),
                      borderRadius: BorderRadius.circular(20),
                    ),
                    child: Text(
                      stop["time"],
                      style: TextStyle(
                        fontWeight: FontWeight.bold,
                        color: isCurrent
                          ? const Color(0xFF2E7D5B)
                          : Colors.grey[700],
                      ),
                    ), 
                  ),
                ),
              );
            },
          ),
        ),
      ],
    );
  }
}