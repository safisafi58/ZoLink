import 'package:flutter/material.dart';

void main() => runApp(const ZoLinkApp());

const blue = Color(0xFF229ED9);
const ink = Color(0xFF17212B);
const muted = Color(0xFF7F8B96);

class ZoLinkApp extends StatelessWidget {
  const ZoLinkApp({super.key});

  @override
  Widget build(BuildContext context) => MaterialApp(
        title: 'ZoLink',
        debugShowCheckedModeBanner: false,
        theme: ThemeData(
          useMaterial3: true,
          colorScheme: ColorScheme.fromSeed(seedColor: blue),
          scaffoldBackgroundColor: const Color(0xFFF4F7FA),
          appBarTheme: const AppBarTheme(
            backgroundColor: Colors.white,
            foregroundColor: ink,
            elevation: 0,
            surfaceTintColor: Colors.transparent,
          ),
        ),
        home: const ZoLinkHomePage(),
      );
}

class ChatItem {
  const ChatItem(this.name, this.message, this.time, this.initials, this.color,
      {this.unread = 0, this.online = false, this.verified = false, this.pinned = false});
  final String name, message, time, initials;
  final Color color;
  final int unread;
  final bool online, verified, pinned;
}

const chats = <ChatItem>[
  ChatItem('Safi Ahmad', 'سلام، څنګه یې؟', '09:42', 'SA', Color(0xFF4E9A83), unread: 2, online: true, pinned: true),
  ChatItem('Family Group', 'Ahmad: سبا به سره ګورو', '09:18', 'FG', Color(0xFFE6A04B), unread: 5, pinned: true),
  ChatItem('ZoLink Updates', 'Welcome to ZoLink! 🎉', '08:55', 'Z', blue, verified: true),
  ChatItem('Maryam', 'عکس درته ولېږم؟', 'Yesterday', 'M', Color(0xFFB17AC8), online: true),
  ChatItem('Design Team', 'You: ډیزاین ډېر ښکلی شو', 'Yesterday', 'DT', Color(0xFF6F87C9), unread: 1),
  ChatItem('Khan', 'Voice message', 'Mon', 'K', Color(0xFFCE7D65)),
  ChatItem('News Channel', 'د نن ورځې مهم خبرونه', 'Sun', 'N', Color(0xFF5C9DAA), verified: true),
];

class ZoLinkHomePage extends StatefulWidget {
  const ZoLinkHomePage({super.key});
  @override
  State<ZoLinkHomePage> createState() => _ZoLinkHomePageState();
}

class _ZoLinkHomePageState extends State<ZoLinkHomePage> {
  int tab = 0;
  bool searching = false;
  final search = TextEditingController();

  @override
  void dispose() {
    search.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final filtered = chats.where((c) =>
        c.name.toLowerCase().contains(search.text.toLowerCase()) ||
        c.message.toLowerCase().contains(search.text.toLowerCase())).toList();
    return Scaffold(
      appBar: AppBar(
        leading: Builder(builder: (context) => IconButton(
          icon: const Icon(Icons.menu_rounded),
          onPressed: () => Scaffold.of(context).openDrawer(),
        )),
        titleSpacing: 0,
        title: searching
            ? TextField(controller: search, autofocus: true, onChanged: (_) => setState(() {}),
                decoration: const InputDecoration(hintText: 'Search chats', border: InputBorder.none))
            : const Text('ZoLink', style: TextStyle(fontSize: 21, fontWeight: FontWeight.w700)),
        actions: [
          IconButton(
            icon: Icon(searching ? Icons.close_rounded : Icons.search_rounded),
            onPressed: () => setState(() { searching = !searching; if (!searching) search.clear(); }),
          ),
          IconButton(icon: const Icon(Icons.more_vert_rounded), onPressed: () => showModalBottomSheet<void>(
            context: context,
            builder: (context) => SafeArea(child: Column(mainAxisSize: MainAxisSize.min, children: [
              ListTile(leading: const Icon(Icons.mark_chat_unread_outlined), title: const Text('Mark all as read'), onTap: () => Navigator.pop(context)),
              ListTile(leading: const Icon(Icons.settings_outlined), title: const Text('Settings'), onTap: () { Navigator.pop(context); setState(() => tab = 3); }),
            ])),
          )),
        ],
      ),
      drawer: Drawer(child: SafeArea(child: Column(crossAxisAlignment: CrossAxisAlignment.stretch, children: [
        Container(color: blue, padding: const EdgeInsets.fromLTRB(20, 28, 20, 22), child: const Column(
          crossAxisAlignment: CrossAxisAlignment.start, children: [
            CircleAvatar(radius: 30, backgroundColor: Colors.white, child: Icon(Icons.link_rounded, color: blue, size: 32)),
            SizedBox(height: 13),
            Text('ZoLink', style: TextStyle(color: Colors.white, fontSize: 21, fontWeight: FontWeight.bold)),
            Text('Connect with everyone', style: TextStyle(color: Colors.white70)),
          ],
        )),
        _drawerItem(Icons.person_outline, 'My Profile'),
        _drawerItem(Icons.people_outline, 'New Group'),
        _drawerItem(Icons.campaign_outlined, 'New Channel'),
        _drawerItem(Icons.bookmark_border, 'Saved Messages'),
        const Divider(),
        ListTile(leading: const Icon(Icons.settings_outlined), title: const Text('Settings'), onTap: () { Navigator.pop(context); setState(() => tab = 3); }),
      ]))),
      body: IndexedStack(index: tab, children: [
        Column(children: [
          Container(color: Colors.white, padding: const EdgeInsets.fromLTRB(16, 8, 16, 13), child: Row(children: [
            _chip('All', true), const SizedBox(width: 8), _chip('Personal', false), const SizedBox(width: 8), _chip('Groups', false),
          ])),
          Expanded(child: filtered.isEmpty
              ? const Center(child: Text('No chats found', style: TextStyle(color: muted)))
              : ListView.separated(
                  padding: const EdgeInsets.only(top: 5, bottom: 90),
                  itemCount: filtered.length,
                  separatorBuilder: (_, __) => const Padding(padding: EdgeInsets.only(left: 82), child: Divider(height: 1, color: Color(0xFFE9EEF2))),
                  itemBuilder: (context, i) => _chatTile(filtered[i]),
                )),
        ]),
        _emptyPage(Icons.people_outline, 'Contacts', 'Your ZoLink contacts will appear here.'),
        _emptyPage(Icons.call_outlined, 'Calls', 'Your recent calls will appear here.'),
        _emptyPage(Icons.settings_outlined, 'Settings', 'Manage your account and preferences.'),
      ]),
      bottomNavigationBar: NavigationBar(
        selectedIndex: tab,
        onDestinationSelected: (i) => setState(() => tab = i),
        backgroundColor: Colors.white,
        indicatorColor: blue.withValues(alpha: 0.13),
        destinations: const [
          NavigationDestination(icon: Icon(Icons.chat_bubble_outline), selectedIcon: Icon(Icons.chat_bubble), label: 'Chats'),
          NavigationDestination(icon: Icon(Icons.people_outline), selectedIcon: Icon(Icons.people), label: 'Contacts'),
          NavigationDestination(icon: Icon(Icons.call_outlined), selectedIcon: Icon(Icons.call), label: 'Calls'),
          NavigationDestination(icon: Icon(Icons.settings_outlined), selectedIcon: Icon(Icons.settings), label: 'Settings'),
        ],
      ),
      floatingActionButton: tab == 0 ? FloatingActionButton(
        backgroundColor: blue, foregroundColor: Colors.white,
        onPressed: () => setState(() => tab = 1),
        child: const Icon(Icons.edit_rounded),
      ) : null,
    );
  }

  Widget _drawerItem(IconData icon, String label) => ListTile(
    leading: Icon(icon, color: muted), title: Text(label), onTap: () => Navigator.pop(context));

  Widget _chip(String label, bool active) => Container(
    padding: const EdgeInsets.symmetric(horizontal: 17, vertical: 8),
    decoration: BoxDecoration(color: active ? blue.withValues(alpha: 0.12) : const Color(0xFFF1F3F5), borderRadius: BorderRadius.circular(20)),
    child: Text(label, style: TextStyle(color: active ? blue : muted, fontWeight: FontWeight.w600, fontSize: 13)));

  Widget _chatTile(ChatItem chat) => InkWell(
    onTap: () => Navigator.push(context, MaterialPageRoute<void>(builder: (_) => ConversationPage(chat: chat))),
    child: Padding(
      padding: const EdgeInsets.symmetric(horizontal: 15, vertical: 11),
      child: Row(children: [
        Stack(clipBehavior: Clip.none, children: [
          CircleAvatar(radius: 27, backgroundColor: chat.color,
            child: Text(chat.initials, style: const TextStyle(color: Colors.white, fontWeight: FontWeight.bold))),
          if (chat.online) Positioned(right: 0, bottom: 0, child: Container(
            width: 13, height: 13, decoration: BoxDecoration(color: const Color(0xFF4CAF75), shape: BoxShape.circle, border: Border.all(color: Colors.white, width: 2)))),
        ]),
        const SizedBox(width: 13),
        Expanded(child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
          Row(children: [
            Flexible(child: Text(chat.name, maxLines: 1, overflow: TextOverflow.ellipsis,
              style: const TextStyle(fontSize: 15.5, fontWeight: FontWeight.w700, color: ink))),
            if (chat.verified) ...[const SizedBox(width: 4), const Icon(Icons.verified_rounded, color: blue, size: 16)],
            const Spacer(),
            Text(chat.time, style: TextStyle(fontSize: 11.5, color: chat.unread > 0 ? blue : muted)),
          ]),
          const SizedBox(height: 5),
          Row(children: [
            Expanded(child: Text(chat.message, maxLines: 1, overflow: TextOverflow.ellipsis, style: const TextStyle(fontSize: 13, color: muted))),
            if (chat.unread > 0) Container(
              constraints: const BoxConstraints(minWidth: 20, minHeight: 20),
              alignment: Alignment.center, padding: const EdgeInsets.symmetric(horizontal: 6),
              decoration: const BoxDecoration(color: blue, shape: BoxShape.circle),
              child: Text(chat.unread.toString(), style: const TextStyle(color: Colors.white, fontSize: 11, fontWeight: FontWeight.bold)),
            ) else if (chat.pinned) const Icon(Icons.push_pin_rounded, size: 15, color: Color(0xFF9AA5AE)),
          ]),
        ])),
      ]),
    ),
  );

  Widget _emptyPage(IconData icon, String title, String message) => Center(child: Column(
    mainAxisSize: MainAxisSize.min, children: [
      Icon(icon, size: 58, color: blue), const SizedBox(height: 14),
      Text(title, style: const TextStyle(fontSize: 21, fontWeight: FontWeight.bold, color: ink)),
      const SizedBox(height: 7), Text(message, textAlign: TextAlign.center, style: const TextStyle(color: muted)),
    ],
  ));
}

class ConversationPage extends StatelessWidget {
  const ConversationPage({super.key, required this.chat});
  final ChatItem chat;

  @override
  Widget build(BuildContext context) => Scaffold(
    appBar: AppBar(titleSpacing: 0, title: Row(children: [
      CircleAvatar(radius: 19, backgroundColor: chat.color,
        child: Text(chat.initials, style: const TextStyle(color: Colors.white, fontSize: 12, fontWeight: FontWeight.bold))),
      const SizedBox(width: 10),
      Expanded(child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
        Text(chat.name, style: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
        Text(chat.online ? 'online' : 'last seen recently', style: const TextStyle(fontSize: 11, color: muted)),
      ])),
    ]), actions: const [
      IconButton(onPressed: null, icon: Icon(Icons.call_outlined)),
      IconButton(onPressed: null, icon: Icon(Icons.more_vert)),
    ]),
    body: Container(color: const Color(0xFFEAF1F5), child: Column(children: [
      const Expanded(child: Center(child: Text('Your messages will appear here.\nStart a conversation!',
        textAlign: TextAlign.center, style: TextStyle(color: muted, height: 1.6)))),
      Container(color: Colors.white, padding: const EdgeInsets.fromLTRB(12, 9, 12, 9), child: Row(children: [
        const Icon(Icons.emoji_emotions_outlined, color: muted, size: 27), const SizedBox(width: 10),
        const Expanded(child: TextField(decoration: InputDecoration(hintText: 'Message', border: InputBorder.none, isDense: true))),
        const Icon(Icons.attach_file_rounded, color: muted, size: 25), const SizedBox(width: 12),
        Container(width: 43, height: 43, decoration: const BoxDecoration(color: blue, shape: BoxShape.circle),
          child: const Icon(Icons.mic_none_rounded, color: Colors.white)),
      ])),
    ])),
  );
}
