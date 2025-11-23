class ReportModel {
  final String id;
  final String userId;
  final String title;
  final String description;
  final String category;
  final String status; // Pending, Verified, Spam
  final int likeCount;
  final int dislikeCount;
  final DateTime createdAt;
  final bool anonymous;

  ReportModel({
    required this.id,
    required this.userId,
    required this.title,
    required this.description,
    required this.category,
    required this.status,
    required this.likeCount,
    required this.dislikeCount,
    required this.createdAt,
    required this.anonymous,
  });

  factory ReportModel.fromMap(Map<String, dynamic> map) {
    return ReportModel(
      id: map['id'].toString(),
      userId: map['user_id'] as String,
      title: map['title'] as String,
      description: map['description'] as String,
      category: map['category'] as String,
      status: map['status'] as String,
      likeCount: (map['like_count'] as int?) ?? 0,
      dislikeCount: (map['dislike_count'] as int?) ?? 0,
      createdAt: DateTime.parse(map['created_at'] as String),
      anonymous: (map['anonymous'] as bool?) ?? false,
    );
  }

  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'id': id,
      'user_id': userId,
      'title': title,
      'description': description,
      'category': category,
      'status': status,
      'like_count': likeCount,
      'dislike_count': dislikeCount,
      'created_at': createdAt.toIso8601String(),
      'anonymous': anonymous,
    };
  }

  ReportModel copyWith({int? likeCount, int? dislikeCount, String? status}) {
    return ReportModel(
      id: id,
      userId: userId,
      title: title,
      description: description,
      category: category,
      status: status ?? this.status,
      likeCount: likeCount ?? this.likeCount,
      dislikeCount: dislikeCount ?? this.dislikeCount,
      createdAt: createdAt,
      anonymous: anonymous,
    );
  }
}
