import 'package:flutter/material.dart';
import '../models/chat_model.dart';
import '../models/message_model.dart';

class ChatProvider extends ChangeNotifier {
  List<Chat> _chats = [];
  Map<String, List<Message>> _messages = {};

  List<Chat> get chats => _chats;
  Map<String, List<Message>> get messages => _messages;

  ChatProvider() {
    _loadMockData();
  }

  void _loadMockData() {
    // Mock Chats
    _chats = [
      Chat(
        id: '1',
        name: 'John Doe',
        lastMessage: 'Hey, how are you?',
        time: '10:30 AM',
        avatar: 'JD',
        isOnline: true,
        unreadCount: 2,
      ),
      Chat(
        id: '2',
        name: 'Sarah Smith',
        lastMessage: 'See you tomorrow!',
        time: '9:45 AM',
        avatar: 'SS',
        isOnline: false,
      ),
      Chat(
        id: '3',
        name: 'Mike Johnson',
        lastMessage: 'Thanks for the help',
        time: 'Yesterday',
        avatar: 'MJ',
        isOnline: true,
      ),
      Chat(
        id: '4',
        name: 'Team Group',
        lastMessage: 'Alice: Meeting at 3 PM',
        time: 'Yesterday',
        avatar: '👥',
        isGroup: true,
        participants: ['Alice', 'Bob', 'Charlie'],
      ),
      Chat(
        id: '5',
        name: 'Emma Wilson',
        lastMessage: 'Great!',
        time: 'Yesterday',
        avatar: 'EW',
        isOnline: false,
      ),
    ];

    // Mock Messages for each chat
    for (var chat in _chats) {
      _messages[chat.id] = _generateMockMessages(chat.id);
    }
  }

  List<Message> _generateMockMessages(String chatId) {
    return [
      Message(
        id: '${chatId}_1',
        text: 'Hey there!',
        time: DateTime.now().subtract(const Duration(hours: 2)),
        isMe: false,
        status: MessageStatus.read,
      ),
      Message(
        id: '${chatId}_2',
        text: 'Hi! How are you?',
        time: DateTime.now().subtract(const Duration(hours: 1, minutes: 50)),
        isMe: true,
        status: MessageStatus.read,
      ),
      Message(
        id: '${chatId}_3',
        text: 'I\'m good, thanks! How about you?',
        time: DateTime.now().subtract(const Duration(hours: 1, minutes: 45)),
        isMe: false,
        status: MessageStatus.delivered,
      ),
      Message(
        id: '${chatId}_4',
        text: 'Doing great! Working on the new project.',
        time: DateTime.now().subtract(const Duration(hours: 1, minutes: 40)),
        isMe: true,
        status: MessageStatus.delivered,
      ),
      Message(
        id: '${chatId}_5',
        text: 'That sounds interesting!',
        time: DateTime.now().subtract(const Duration(hours: 1, minutes: 35)),
        isMe: false,
        status: MessageStatus.delivered,
      ),
    ];
  }

  void sendMessage(String chatId, String text) {
    if (text.trim().isEmpty) return;

    final newMessage = Message(
      id: DateTime.now().toString(),
      text: text,
      time: DateTime.now(),
      isMe: true,
      status: MessageStatus.sent,
    );

    _messages[chatId]?.insert(0, newMessage);
    
    // Update last message in chat list
    final chatIndex = _chats.indexWhere((chat) => chat.id == chatId);
    if (chatIndex != -1) {
      final updatedChat = Chat(
        id: _chats[chatIndex].id,
        name: _chats[chatIndex].name,
        lastMessage: text,
        time: 'Just now',
        avatar: _chats[chatIndex].avatar,
        isOnline: _chats[chatIndex].isOnline,
        unreadCount: 0,
        isGroup: _chats[chatIndex].isGroup,
        participants: _chats[chatIndex].participants,
      );
      _chats[chatIndex] = updatedChat;
      
      // Move chat to top
      final chat = _chats.removeAt(chatIndex);
      _chats.insert(0, chat);
    }

    notifyListeners();

    // Simulate reply after 2 seconds
    Future.delayed(const Duration(seconds: 2), () {
      final replyMessage = Message(
        id: DateTime.now().toString(),
        text: 'Thanks for your message!',
        time: DateTime.now(),
        isMe: false,
        status: MessageStatus.sent,
      );
      
      _messages[chatId]?.insert(0, replyMessage);
      
      // Update last message in chat list
      if (chatIndex != -1) {
        _chats[0] = Chat(
          id: _chats[0].id,
          name: _chats[0].name,
          lastMessage: 'Thanks for your message!',
          time: 'Just now',
          avatar: _chats[0].avatar,
          isOnline: _chats[0].isOnline,
          unreadCount: 1,
          isGroup: _chats[0].isGroup,
          participants: _chats[0].participants,
        );
      }
      
      notifyListeners();
    });
  }

  void markAsRead(String chatId) {
    final chatIndex = _chats.indexWhere((chat) => chat.id == chatId);
    if (chatIndex != -1 && _chats[chatIndex].unreadCount > 0) {
      final updatedChat = Chat(
        id: _chats[chatIndex].id,
        name: _chats[chatIndex].name,
        lastMessage: _chats[chatIndex].lastMessage,
        time: _chats[chatIndex].time,
        avatar: _chats[chatIndex].avatar,
        isOnline: _chats[chatIndex].isOnline,
        unreadCount: 0,
        isGroup: _chats[chatIndex].isGroup,
        participants: _chats[chatIndex].participants,
      );
      _chats[chatIndex] = updatedChat;
      notifyListeners();
    }
  }
}