/// Pengumuman kampus.
class Announcement {
  final int id;
  final String title;
  final String body;
  final String author;
  final String category;
  final DateTime publishedAt;

  const Announcement({
    required this.id,
    required this.title,
    required this.body,
    required this.author,
    required this.category,
    required this.publishedAt,
  });

  factory Announcement.fromJson(Map<String, dynamic> json) {
    return Announcement(
      id: json['id'] as int,
      title: json['title'] as String,
      body: json['body'] as String,
      author: json['author'] as String,
      category: json['category'] as String,
      publishedAt: DateTime.parse(json['published_at'] as String),
    );
  }
}
