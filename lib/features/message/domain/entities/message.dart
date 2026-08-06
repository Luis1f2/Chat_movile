class Message {
  final int id;
  final int senderId;
  final int receiverId;
  final String content;
  final DateTime? timestamp;
  final String status;

  const Message({
    required this.id,
    required this.senderId,
    required this.receiverId,
    required this.content,
    required this.timestamp,
    required this.status,
  });
}
