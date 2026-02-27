class Message {
  final String id;
  final String text;
  final DateTime time;
  final bool isMe;
  final MessageStatus status;
  final String? imageUrl;

  Message({
    required this.id,
    required this.text,
    required this.time,
    required this.isMe,
    this.status = MessageStatus.sent,
    this.imageUrl,
  });
}

enum MessageStatus { sent, delivered, read }