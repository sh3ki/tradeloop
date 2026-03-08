import 'package:flutter/material.dart';
import '../theme/app_theme.dart';
import '../data/mock_data.dart';
import '../models/trade_model.dart';

class MessagesScreen extends StatelessWidget {
  const MessagesScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final convos = MockData.conversations;
    return Scaffold(
      appBar: AppBar(
        title: const Text('Messages', style: TextStyle(fontWeight: FontWeight.w800)),
        centerTitle: false,
        flexibleSpace: Container(decoration: BoxDecoration(gradient: AppTheme.heroGradient)),
        foregroundColor: Colors.white,
      ),
      body: ListView.separated(
        padding: const EdgeInsets.symmetric(vertical: 8),
        itemCount: convos.length,
        separatorBuilder: (_, __) => Divider(indent: 78, height: 1, color: Colors.grey.shade200),
        itemBuilder: (_, i) => _ConvoTile(conversation: convos[i]),
      ),
    );
  }
}

class _ConvoTile extends StatelessWidget {
  final Conversation conversation;
  const _ConvoTile({required this.conversation});

  @override
  Widget build(BuildContext context) {
    final c = conversation;
    final last = c.lastMessage;
    return ListTile(
      contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 6),
      onTap: () => Navigator.push(context, MaterialPageRoute(builder: (_) => _ChatDetailScreen(conversation: c))),
      leading: Stack(children: [
        Container(
          width: 52, height: 52,
          decoration: BoxDecoration(color: AppTheme.primary.withOpacity(0.1), shape: BoxShape.circle),
          child: Center(child: Text(c.user.avatar, style: const TextStyle(fontSize: 26))),
        ),
        if (c.unreadCount > 0) Positioned(right: 0, top: 0, child: Container(
          width: 16, height: 16,
          decoration: BoxDecoration(color: AppTheme.secondary, shape: BoxShape.circle),
          child: Center(child: Text('${c.unreadCount}', style: const TextStyle(color: Colors.white, fontSize: 10, fontWeight: FontWeight.w700))),
        )),
      ]),
      title: Row(children: [
        Text(c.user.name, style: const TextStyle(fontWeight: FontWeight.w700, fontSize: 15)),
        if (c.user.verified) ...[const SizedBox(width: 4), Icon(Icons.verified, color: AppTheme.primary, size: 14)],
      ]),
      subtitle: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
        Text(c.listing.title, style: TextStyle(fontSize: 12, color: AppTheme.secondary, fontWeight: FontWeight.w600)),
        if (last != null) Text(last.text, style: TextStyle(fontSize: 13, color: Colors.grey.shade600), maxLines: 1, overflow: TextOverflow.ellipsis),
      ]),
      trailing: Column(mainAxisAlignment: MainAxisAlignment.center, children: [
        if (last != null) Text(last.time, style: TextStyle(fontSize: 11, color: Colors.grey.shade500)),
        const SizedBox(height: 4),
        Icon(Icons.chevron_right, color: Colors.grey.shade400),
      ]),
    );
  }
}

class _ChatDetailScreen extends StatefulWidget {
  final Conversation conversation;
  const _ChatDetailScreen({required this.conversation});

  @override
  State<_ChatDetailScreen> createState() => _ChatDetailScreenState();
}

class _ChatDetailScreenState extends State<_ChatDetailScreen> {
  late final List<ChatMessage> _messages;
  final _ctrl = TextEditingController();
  final _scroll = ScrollController();
  int _msgId = 100;

  @override
  void initState() {
    super.initState();
    _messages = List.from(widget.conversation.messages);
  }

  void _send() {
    if (_ctrl.text.trim().isEmpty) return;
    setState(() {
      _messages.add(ChatMessage(id: 'm$_msgId', senderId: 'u0', text: _ctrl.text.trim(), time: 'Now'));
      _msgId++;
    });
    _ctrl.clear();
    Future.delayed(const Duration(milliseconds: 100), () {
      if (_scroll.hasClients) _scroll.animateTo(_scroll.position.maxScrollExtent, duration: const Duration(milliseconds: 300), curve: Curves.easeOut);
    });
  }

  @override
  void dispose() { _ctrl.dispose(); _scroll.dispose(); super.dispose(); }

  @override
  Widget build(BuildContext context) {
    final c = widget.conversation;
    return Scaffold(
      appBar: AppBar(
        title: Row(children: [
          Text(c.user.avatar, style: const TextStyle(fontSize: 24)),
          const SizedBox(width: 8),
          Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
            Text(c.user.name, style: const TextStyle(fontSize: 16, fontWeight: FontWeight.w700)),
            Text(c.listing.title, style: const TextStyle(fontSize: 12, color: Colors.white70)),
          ]),
        ]),
        flexibleSpace: Container(decoration: BoxDecoration(gradient: AppTheme.heroGradient)),
        foregroundColor: Colors.white,
      ),
      body: Column(children: [
        Container(
          padding: const EdgeInsets.all(12),
          color: AppTheme.primary.withOpacity(0.06),
          child: Row(children: [
            Text(c.listing.emoji, style: const TextStyle(fontSize: 28)),
            const SizedBox(width: 10),
            Expanded(child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
              Text(c.listing.title, style: const TextStyle(fontWeight: FontWeight.w700)),
              Text('\$${c.listing.price.toStringAsFixed(0)}', style: TextStyle(color: AppTheme.primary, fontWeight: FontWeight.w800)),
            ])),
          ]),
        ),
        Expanded(child: ListView.builder(
          controller: _scroll,
          padding: const EdgeInsets.all(12),
          itemCount: _messages.length,
          itemBuilder: (_, i) {
            final msg = _messages[i];
            final isMe = msg.senderId == 'u0';
            return Padding(
              padding: const EdgeInsets.only(bottom: 8),
              child: Row(
                mainAxisAlignment: isMe ? MainAxisAlignment.end : MainAxisAlignment.start,
                children: [
                  Flexible(child: Container(
                    padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 10),
                    decoration: BoxDecoration(
                      gradient: isMe ? AppTheme.heroGradient : null,
                      color: isMe ? null : Colors.white,
                      borderRadius: BorderRadius.only(
                        topLeft: const Radius.circular(16),
                        topRight: const Radius.circular(16),
                        bottomLeft: Radius.circular(isMe ? 16 : 4),
                        bottomRight: Radius.circular(isMe ? 4 : 16),
                      ),
                      boxShadow: AppTheme.softShadow,
                    ),
                    child: Text(msg.text, style: TextStyle(color: isMe ? Colors.white : Colors.black87, fontSize: 14)),
                  )),
                ],
              ),
            );
          },
        )),
        Container(
          padding: const EdgeInsets.fromLTRB(12, 8, 12, 16),
          decoration: BoxDecoration(color: Colors.white, boxShadow: AppTheme.cardShadow),
          child: Row(children: [
            Expanded(child: TextField(
              controller: _ctrl,
              decoration: InputDecoration(
                hintText: 'Type a message...',
                filled: true, fillColor: AppTheme.surface,
                contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
                border: OutlineInputBorder(borderRadius: BorderRadius.circular(24), borderSide: BorderSide.none),
              ),
            )),
            const SizedBox(width: 8),
            GestureDetector(
              onTap: _send,
              child: Container(
                width: 44, height: 44,
                decoration: BoxDecoration(gradient: AppTheme.greenGradient, shape: BoxShape.circle),
                child: const Icon(Icons.send_rounded, color: Colors.white, size: 20),
              ),
            ),
          ]),
        ),
      ]),
    );
  }
}
