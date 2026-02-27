import 'package:flutter/material.dart';
import '../widgets/chat_tile.dart';
import '../providers/chat_provider.dart';
import 'package:provider/provider.dart';
import 'chat_screen.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen>
    with SingleTickerProviderStateMixin {
  late TabController _tabController;

  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: 4, vsync: this);
  }

  @override
  void dispose() {
    _tabController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Chat App'),
        bottom: TabBar(
          controller: _tabController,
          indicatorColor: Colors.white,
          labelStyle: const TextStyle(fontWeight: FontWeight.bold),
          tabs: const [
            Tab(text: 'CHATS'),
            Tab(text: 'STATUS'),
            Tab(text: 'CALLS'),
            Tab(text: 'SETTINGS'),
          ],
        ),
        actions: [
          IconButton(
            icon: const Icon(Icons.search),
            onPressed: () {},
          ),
          IconButton(
            icon: const Icon(Icons.more_vert),
            onPressed: () {},
          ),
        ],
      ),
      body: TabBarView(
        controller: _tabController,
        children: [
          // Chats Tab
          Consumer<ChatProvider>(
            builder: (context, chatProvider, child) {
              return ListView.builder(
                itemCount: chatProvider.chats.length,
                itemBuilder: (context, index) {
                  final chat = chatProvider.chats[index];
                  return ChatTile(
                    chat: chat,
                    onTap: () {
                      chatProvider.markAsRead(chat.id);
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (context) => ChatScreen(
                            chatId: chat.id,
                            chatName: chat.name,
                            isGroup: chat.isGroup,
                          ),
                        ),
                      );
                    },
                  );
                },
              );
            },
          ),
          
          // Status Tab
          const Center(
            child: Text('Status Page - Coming Soon'),
          ),
          
          // Calls Tab
          const Center(
            child: Text('Calls Page - Coming Soon'),
          ),
          
          // Settings Tab
          const Center(
            child: Text('Settings Page - Coming Soon'),
          ),
        ],
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () {},
        child: const Icon(Icons.chat, color: Colors.white),
      ),
    );
  }
}