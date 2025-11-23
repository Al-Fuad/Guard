class FollowModel {
  final String followerId;
  final String followedId;

  FollowModel({required this.followerId, required this.followedId});

  factory FollowModel.fromMap(Map<String, dynamic> map) {
    return FollowModel(
      followerId: map['follower_id'] as String,
      followedId: map['followed_id'] as String,
    );
  }

  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'follower_id': followerId,
      'followed_id': followedId,
    };
  }
}
