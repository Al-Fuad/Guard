class ProfileModel {
  final String id;
  final String username;
  final String? bio;
  final String? avatarUrl;
  final int reportCount;
  final int totalLikes;

  ProfileModel({
    required this.id,
    required this.username,
    this.bio,
    this.avatarUrl,
    this.reportCount = 0,
    this.totalLikes = 0,
  });

  factory ProfileModel.fromMap(Map<String, dynamic> map) {
    return ProfileModel(
      id: map['id'] as String,
      username: map['username'] as String,
      bio: map['bio'] as String?,
      avatarUrl: map['avatar_url'] as String?,
      reportCount: (map['report_count'] as int?) ?? 0,
      totalLikes: (map['total_likes'] as int?) ?? 0,
    );
  }

  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'id': id,
      'username': username,
      'bio': bio,
      'avatar_url': avatarUrl,
      'report_count': reportCount,
      'total_likes': totalLikes,
    };
  }
}
