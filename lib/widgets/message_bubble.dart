import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import '../models/message_model.dart';

class MessageBubble extends StatelessWidget {
  final Message message;
  final bool isGroup;

  const MessageBubble({
    super.key,
    required this.message,
    this.isGroup = false,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
      child: Row(
        mainAxisAlignment:
            message.isMe ? MainAxisAlignment.end : MainAxisAlignment.start,
        children: [
          if (!message.isMe && isGroup)
            const CircleAvatar(
              radius: 12,
              backgroundColor: Colors.grey,
              child: Text(
                'U',
                style: TextStyle(fontSize: 10, color: Colors.white),
              ),
            ),
          const SizedBox(width: 8),
          Flexible(
            child: Container(
              constraints: BoxConstraints(
                maxWidth: MediaQuery.of(context).size.width * 0.7,
              ),
              decoration: BoxDecoration(
                color: message.isMe
                    ? const Color(0xFFDCF8C6)
                    : Colors.grey[200],
                borderRadius: BorderRadius.circular(8).copyWith(
                  bottomLeft: message.isMe
                      ? const Radius.circular(8)
                      : const Radius.circular(0),
                  bottomRight: message.isMe
                      ? const Radius.circular(0)
                      : const Radius.circular(8),
                ),
              ),
              padding: const EdgeInsets.all(12),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  if (!message.isMe && isGroup)
                    Padding(
                      padding: const EdgeInsets.only(bottom: 4),
                      child: Text(
                        'User Name',
                        style: const TextStyle(
                          fontWeight: FontWeight.bold,
                          fontSize: 12,
                          color: Color(0xFF075E54),
                        ),
                      ),
                    ),
                  Text(
                    message.text,
                    style: const TextStyle(fontSize: 16),
                  ),
                  const SizedBox(height: 4),
                  Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Text(
                        DateFormat('HH:mm').format(message.time),
                        style: TextStyle(
                          fontSize: 11,
                          color: Colors.grey[600],
                        ),
                      ),
                      const SizedBox(width: 4),
                      if (message.isMe) _buildStatusIcon(),
                    ],
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildStatusIcon() {
    Icon icon;
    Color color;

    switch (message.status) {
      case MessageStatus.sent:
        icon = const Icon(Icons.check, size: 14);
        color = Colors.grey;
        break;
      case MessageStatus.delivered:
        icon = const Icon(Icons.done_all, size: 14);
        color = Colors.grey;
        break;
      case MessageStatus.read:
        icon = const Icon(Icons.done_all, size: 14);
        color = Colors.blue;
        break;
    }

    return Icon(
      icon.icon,
      size: 14,
      color: color,
    );
  }
}