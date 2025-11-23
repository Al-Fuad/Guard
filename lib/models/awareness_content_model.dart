class AwarenessContentModel {
  final String id;
  final String title;
  final String bodyMarkdown;
  final String category;
  final String? sourceUrl;

  AwarenessContentModel({
    required this.id,
    required this.title,
    required this.bodyMarkdown,
    required this.category,
    this.sourceUrl,
  });

  factory AwarenessContentModel.fromMap(Map<String, dynamic> map) {
    return AwarenessContentModel(
      id: map['id'].toString(),
      title: map['title'] as String,
      bodyMarkdown: map['body_markdown'] as String,
      category: map['category'] as String,
      sourceUrl: map['source_url'] as String?,
    );
  }

  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'id': id,
      'title': title,
      'body_markdown': bodyMarkdown,
      'category': category,
      'source_url': sourceUrl,
    };
  }
}
