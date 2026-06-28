import 'package:flutter/material.dart';

class BusTimetableScreen extends StatelessWidget {
  const BusTimetableScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return DefaultTabController(
      length: 2,
      child: Scaffold(
        backgroundColor: const Color(0xFFF5F7FA),
        appBar: AppBar(
          title: const Text("Shuttle Bus Timetable", style: TextStyle(fontSize: 18)),
          centerTitle: true,
          elevation: 0,
          bottom: const TabBar(
            indicatorColor: Colors.white,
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
              colors: [Colors.blue, Colors.indigo],
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
            ),
            borderRadius: BorderRadius.circular(16),
            boxShadow: [
              BoxShadow(
                color: Colors.indigo.withValues(alpha: 0.3),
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
            padding: const EdgeInsets.symmetric(horizontal: 16),
            itemCount: stops.length,
            itemBuilder: (context, index) {
              final stop = stops[index];
              final isCurrent = stop["status"] == "current";
              final isPassed = stop["status"] == "passed";

              return Container(
                margin: const EdgeInsets.only(bottom: 12),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(12),
                  border: isCurrent ? Border.all(color: Colors.blue, width: 2) : null,
                  boxShadow: [
                    BoxShadow(color: Colors.black.withValues(alpha: 0.05), blurRadius: 5, offset: const Offset(0, 2)),
                  ],
                ),
                child: ListTile(
                  leading: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Icon(
                        isPassed ? Icons.check_circle : (isCurrent ? Icons.directions_bus : Icons.radio_button_unchecked),
                        color: isPassed ? Colors.grey : (isCurrent ? Colors.blue : Colors.indigo),
                      ),
                    ],
                  ),
                  title: Text(
                    stop["stop"],
                    style: TextStyle(
                      fontWeight: isCurrent ? FontWeight.bold : FontWeight.normal,
                      color: isPassed ? Colors.grey : Colors.black,
                      decoration: isPassed ? TextDecoration.lineThrough : null,
                    ),
                  ),
                  trailing: Container(
                    padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                    decoration: BoxDecoration(
                      color: isCurrent ? Colors.blue.withValues(alpha: 0.1) : Colors.grey.withValues(alpha: 0.1),
                      borderRadius: BorderRadius.circular(20),
                    ),
                    child: Text(
                      stop["time"],
                      style: TextStyle(
                        fontWeight: FontWeight.bold,
                        color: isCurrent ? Colors.blue : Colors.grey[700],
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