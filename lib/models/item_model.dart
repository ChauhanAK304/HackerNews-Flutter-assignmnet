class ItemModel {
  final int id;
  final String by;
  final int? descendants; // Sirf stories ke liye (total comment count)
  final List<int> kids;   // Comments ki IDs
  final int score;        // Story ke points
  final int time;
  final String title;     // Story ka title
  final String type;      // "story" ya "comment"
  final String? text;     // Comment ka content (HTML format mein)
  final String? url;      // Story ka link

  ItemModel({
    required this.id,
    required this.by,
    this.descendants,
    this.kids = const [],
    required this.score,
    required this.time,
    required this.title,
    required this.type,
    this.text,
    this.url,
  });

  // JSON se Object banane ke liye factory method
  factory ItemModel.fromJson(Map<String, dynamic> json) {
    return ItemModel(
      id: json['id'] ?? 0,
      by: json['by'] ?? "Anonymous",
      descendants: json['descendants'],
      // Agar kids null hai toh empty list return karega
      kids: json['kids'] != null ? List<int>.from(json['kids']) : [],
      score: json['score'] ?? 0,
      time: json['time'] ?? 0,
      title: json['title'] ?? "",
      type: json['type'] ?? "item",
      text: json['text'],
      url: json['url'],
    );
  }
}