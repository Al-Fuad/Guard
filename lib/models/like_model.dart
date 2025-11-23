class LikeModel {
  final String userId;
  final String reportId;
  final bool type; // true = like, false = dislike

  LikeModel({required this.userId, required this.reportId, required this.type});

  factory LikeModel.fromMap(Map<String, dynamic> map) {
    return LikeModel(
      userId: map['user_id'] as String,
      reportId: map['report_id'] as String,
      type: map['type'] as bool,
    );
  }

  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'user_id': userId,
      'report_id': reportId,
      'type': type,
    };
  }
}
