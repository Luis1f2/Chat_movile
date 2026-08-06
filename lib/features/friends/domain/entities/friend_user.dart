class FriendUser {
  final int id;
  final String username;
  final DateTime? createdAt;
  final DateTime? updatedAt;

  FriendUser({
    required this.id,
    required this.username,
    this.createdAt,
    this.updatedAt,
  });
}
