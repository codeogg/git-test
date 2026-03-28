import 'package:flutter/material.dart';
import 'models.dart';

void main() {
  runApp(const ExecutiveThreadApp());
}

class ExecutiveThreadApp extends StatelessWidget {
  const ExecutiveThreadApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'The Executive Thread',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        useMaterial3: true,
        colorScheme: ColorScheme.fromSeed(
          seedColor: const Color(0xFF004235),
          primary: const Color(0xFF004235),
          onPrimary: Colors.white,
          primaryContainer: const Color(0xFF005c4b),
          onPrimaryContainer: const Color(0xFF88d2bc),
          secondary: const Color(0xFF536162),
          onSecondary: Colors.white,
          secondaryContainer: const Color(0xFFd6e5e6),
          onSecondaryContainer: const Color(0xFF596768),
          surface: const Color(0xFFf7f9fc),
          onSurface: const Color(0xFF191c1e),
          surfaceContainer: const Color(0xFFeceef1),
          surfaceContainerLowest: Colors.white,
          outline: const Color(0xFF6f7975),
          outlineVariant: const Color(0xFFbec9c4),
        ),
        fontFamily: 'Inter',
        textTheme: const TextTheme(
          headlineLarge: TextStyle(fontFamily: 'Manrope', fontWeight: FontWeight.bold),
          headlineMedium: TextStyle(fontFamily: 'Manrope', fontWeight: FontWeight.bold),
          headlineSmall: TextStyle(fontFamily: 'Manrope', fontWeight: FontWeight.bold),
          titleMedium: TextStyle(fontFamily: 'Inter', fontWeight: FontWeight.w600),
          bodyMedium: TextStyle(fontFamily: 'Inter'),
          labelSmall: TextStyle(fontFamily: 'Inter'),
        ),
      ),
      home: const ChatHomeScreen(),
    );
  }
}

class ChatHomeScreen extends StatefulWidget {
  const ChatHomeScreen({super.key});

  @override
  State<ChatHomeScreen> createState() => _ChatHomeScreenState();
}

class _ChatHomeScreenState extends State<ChatHomeScreen> {
  int _selectedIndex = 0;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Scaffold(
      backgroundColor: theme.colorScheme.surface,
      appBar: AppBar(
        backgroundColor: theme.colorScheme.surfaceContainer,
        elevation: 0,
        leading: IconButton(
          icon: Icon(Icons.menu, color: theme.colorScheme.primary),
          onPressed: () {},
        ),
        title: Text(
          'The Executive Thread',
          style: theme.textTheme.headlineSmall?.copyWith(
            color: theme.colorScheme.primary,
            fontSize: 18,
          ),
        ),
        actions: [
          IconButton(
            icon: Icon(Icons.search, color: theme.colorScheme.primary),
            onPressed: () {},
          ),
          Padding(
            padding: const EdgeInsets.only(right: 16.0),
            child: CircleAvatar(
              radius: 16,
              backgroundImage: const NetworkImage('https://lh3.googleusercontent.com/aida-public/AB6AXuB9AZs75ZqLX78RulkDCK8N8VFDAxJ-ijn0I0IsIPRZxJkxDjqMwaZ4OEGnMBzikq8ok_IkmBv7fOeH1WCr4B_3I3sLbtPpofEfXJ8Cc6ZOF6KG3hsc7-kPElVEyJl8xDQ0FS8VmSL8npJt9pp5LFKH7RlYHDE1uyJMZpndtYXiS7EnFWfSXPSFOOxB1qq-h7MTNEL_cHET8Ewk1xlqtjNmypbqsX2-nz6OAlhD34ISPCC_-NcqPXlZZnVrSHf5dbzzVUQkMWxYCrc'),
              onBackgroundImageError: (_, __) {},
            ),
          ),
        ],
      ),
      body: const ChatListBody(),
      floatingActionButton: Padding(
        padding: const EdgeInsets.only(bottom: 24.0, right: 8.0),
        child: FloatingActionButton(
          onPressed: () {},
          backgroundColor: theme.colorScheme.primary,
          foregroundColor: theme.colorScheme.onPrimary,
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
          child: const Icon(Icons.chat_bubble, size: 28),
        ),
      ),
      bottomNavigationBar: BottomNavigationBar(
        type: BottomNavigationBarType.fixed,
        backgroundColor: theme.colorScheme.surfaceContainer,
        currentIndex: _selectedIndex,
        onTap: (index) => setState(() => _selectedIndex = index),
        selectedItemColor: theme.colorScheme.primary,
        unselectedItemColor: theme.colorScheme.secondary,
        selectedFontSize: 11,
        unselectedFontSize: 11,
        items: const [
          BottomNavigationBarItem(
            icon: Icon(Icons.chat_bubble),
            label: 'Chats',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.group_outlined),
            label: 'Contacts',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.mail_outline),
            label: 'Email',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.settings_outlined),
            label: 'Settings',
          ),
        ],
      ),
    );
  }
}

class ChatListBody extends StatelessWidget {
  const ChatListBody({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        const FilterChipsRow(),
        Expanded(
          child: ListView.builder(
            itemCount: mockChats.length,
            itemBuilder: (context, index) {
              return ChatItemWidget(chat: mockChats[index]);
            },
          ),
        ),
      ],
    );
  }
}

class FilterChipsRow extends StatelessWidget {
  const FilterChipsRow({super.key});

  @override
  Widget build(BuildContext context) {
    final filters = ['All Chats', 'Unread', 'Groups', 'Favorites'];
    final theme = Theme.of(context);

    return Container(
      height: 64,
      padding: const EdgeInsets.symmetric(vertical: 12),
      child: ListView.builder(
        scrollDirection: Axis.horizontal,
        padding: const EdgeInsets.symmetric(horizontal: 16),
        itemCount: filters.length,
        itemBuilder: (context, index) {
          final isFirst = index == 0;
          return Padding(
            padding: const EdgeInsets.only(right: 8.0),
            child: Chip(
              label: Text(
                filters[index],
                style: TextStyle(
                  fontSize: 14,
                  fontWeight: FontWeight.w500,
                  color: isFirst ? const Color(0xFF002019) : theme.colorScheme.onSecondaryContainer,
                ),
              ),
              backgroundColor: isFirst ? const Color(0xFFa7f1da) : theme.colorScheme.secondaryContainer,
              side: BorderSide.none,
              shape: const StadiumBorder(),
              padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 0),
            ),
          );
        },
      ),
    );
  }
}

class ChatItemWidget extends StatelessWidget {
  final Chat chat;
  const ChatItemWidget({super.key, required this.chat});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final isUnread = chat.unreadCount > 0;

    return InkWell(
      onTap: () {},
      child: Container(
        color: isUnread ? theme.colorScheme.surfaceContainerLowest : Colors.transparent,
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
        child: Row(
          children: [
            Stack(
              children: [
                _buildAvatar(theme),
                if (chat.isOnline)
                  Positioned(
                    bottom: 0,
                    right: 0,
                    child: Container(
                      width: 14,
                      height: 14,
                      decoration: BoxDecoration(
                        color: const Color(0xFF10B981),
                        shape: BoxShape.circle,
                        border: Border.all(color: Colors.white, width: 2),
                      ),
                    ),
                  ),
              ],
            ),
            const SizedBox(width: 16),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Expanded(
                        child: Row(
                          children: [
                            Flexible(
                              child: Text(
                                chat.name,
                                style: theme.textTheme.titleMedium?.copyWith(
                                  color: theme.colorScheme.onSurface,
                                  fontSize: 16,
                                  fontWeight: FontWeight.bold,
                                  fontFamily: 'Manrope',
                                ),
                                overflow: TextOverflow.ellipsis,
                              ),
                            ),
                            if (chat.isPinned) ...[
                              const SizedBox(width: 4),
                              Icon(Icons.push_pin, size: 14, color: theme.colorScheme.secondary),
                            ],
                          ],
                        ),
                      ),
                      Text(
                        chat.time,
                        style: TextStyle(
                          fontSize: 12,
                          color: isUnread ? theme.colorScheme.primary : theme.colorScheme.secondary,
                          fontWeight: isUnread ? FontWeight.bold : FontWeight.normal,
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 4),
                  Row(
                    children: [
                      if (chat.isRead) ...[
                        Icon(Icons.done_all, size: 16, color: theme.colorScheme.primary),
                        const SizedBox(width: 4),
                      ],
                      Expanded(
                        child: Text(
                          chat.lastMessage,
                          style: TextStyle(
                            fontSize: 14,
                            color: isUnread ? theme.colorScheme.onSurface : theme.colorScheme.secondary,
                            fontWeight: isUnread ? FontWeight.w600 : FontWeight.normal,
                          ),
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                        ),
                      ),
                      if (isUnread)
                        Container(
                          margin: const EdgeInsets.only(left: 8),
                          padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 2),
                          decoration: BoxDecoration(
                            color: theme.colorScheme.primary,
                            borderRadius: BorderRadius.circular(10),
                          ),
                          constraints: const BoxConstraints(minWidth: 20),
                          child: Text(
                            '${chat.unreadCount}',
                            style: const TextStyle(
                              color: Colors.white,
                              fontSize: 10,
                              fontWeight: FontWeight.bold,
                            ),
                            textAlign: TextAlign.center,
                          ),
                        ),
                    ],
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildAvatar(ThemeData theme) {
    if (chat.avatarUrl != null) {
      return CircleAvatar(
        radius: 28,
        backgroundImage: NetworkImage(chat.avatarUrl!),
        onBackgroundImageError: (_, __) {},
        backgroundColor: theme.colorScheme.surfaceContainer,
      );
    }

    IconData icon;
    Color bgColor;
    Color iconColor;

    switch (chat.type) {
      case ChatType.group:
        icon = Icons.group;
        bgColor = theme.colorScheme.primaryContainer;
        iconColor = theme.colorScheme.onPrimaryContainer;
        break;
      case ChatType.announcement:
        icon = Icons.campaign;
        bgColor = theme.colorScheme.secondaryContainer;
        iconColor = theme.colorScheme.onSecondaryContainer;
        break;
      default:
        icon = Icons.person;
        bgColor = theme.colorScheme.surfaceContainer;
        iconColor = theme.colorScheme.onSurface;
    }

    return CircleAvatar(
      radius: 28,
      backgroundColor: bgColor,
      child: Icon(icon, color: iconColor, size: 28),
    );
  }
}
