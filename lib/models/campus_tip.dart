class CampusTip {
  final int id;
  final String title;
  final String body;

  CampusTip({
    required this.id,
    required this.title,
    required this.body,
  });

  factory CampusTip.fromJson(Map<String, dynamic> json) {
    return CampusTip(
      id: json['id'],
      title: json['title'],
      body: json['body'],
    );
  }
}