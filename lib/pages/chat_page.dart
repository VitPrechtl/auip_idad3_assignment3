import 'package:flutter/material.dart';

class ChatMessage {
  final String text;
  final bool isUser;
  ChatMessage(this.text, {this.isUser = false});
}

class ChatPage extends StatefulWidget {
  const ChatPage({super.key});

  @override
  State<ChatPage> createState() => _ChatPageState();
}

class _ChatPageState extends State<ChatPage> {
  final List<ChatMessage> _messages = [
    ChatMessage('Welcome to the hotel assistant! How can we help you today?'),
  ];
  final TextEditingController _controller = TextEditingController();

  void _send(String text) {
    if (text.trim().isEmpty) return;
    setState(() {
      _messages.add(ChatMessage(text, isUser: true));
    });
    _controller.clear();
    Future.delayed(const Duration(milliseconds: 500), () {
      _reply(text);
    });
  }

  void _reply(String userText) {
    final reply = _generateReply(userText);
    setState(() {
      _messages.add(ChatMessage(reply));
    });
  }

  String _generateReply(String input) {
    final lower = input.toLowerCase();
    if (lower.contains('towel')) return 'We can deliver a fresh towel to your room within 15 minutes.';
    if (lower.contains('restaurant') || lower.contains('dinner')) return 'Would you like to book a table? I can check availability.';
    if (lower.contains('checkout')) return 'Your checkout is at 11:00. Would you like a late checkout request?';
    return 'Thanks — a representative will reply shortly. Meanwhile, try "order towel" or "book dinner".';
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Container(
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
          color: Colors.white,
          child: Row(
            children: [
              const CircleAvatar(child: Icon(Icons.room_service, color: Colors.white), backgroundColor: Colors.teal),
              const SizedBox(width: 12),
              const Expanded(child: Text('Front Desk', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16))),
              TextButton.icon(onPressed: () {}, icon: const Icon(Icons.call), label: const Text('Call'))
            ],
          ),
        ),
        Expanded(
          child: ListView.builder(
            padding: const EdgeInsets.all(12),
            itemCount: _messages.length,
            itemBuilder: (context, index) {
              final m = _messages[index];
              final bubbleColor = m.isUser ? Theme.of(context).colorScheme.primary : Colors.white;
              final textColor = m.isUser ? Colors.white : Colors.black87;
              return Align(
                alignment: m.isUser ? Alignment.centerRight : Alignment.centerLeft,
                child: ConstrainedBox(
                  constraints: const BoxConstraints(maxWidth: 560),
                  child: Card(
                    color: bubbleColor,
                    elevation: 1,
                    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                    child: Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
                      child: Row(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          if (!m.isUser) ...[
                            const Icon(Icons.smart_toy, size: 20, color: Colors.teal),
                            const SizedBox(width: 8),
                          ],
                          Expanded(child: Text(m.text, style: TextStyle(color: textColor))),
                        ],
                      ),
                    ),
                  ),
                ),
              );
            },
          ),
        ),
        SafeArea(
          child: Container(
            padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
            color: Colors.transparent,
            child: Row(
              children: [
                Expanded(
                  child: TextField(
                    controller: _controller,
                    decoration: InputDecoration(
                      hintText: 'Message the front desk or concierge',
                      filled: true,
                      fillColor: Colors.white,
                      contentPadding: const EdgeInsets.symmetric(horizontal: 12, vertical: 14),
                      border: OutlineInputBorder(borderRadius: BorderRadius.circular(10), borderSide: BorderSide.none),
                    ),
                    onSubmitted: _send,
                  ),
                ),
                const SizedBox(width: 8),
                ElevatedButton(
                  style: ElevatedButton.styleFrom(shape: const CircleBorder(), padding: const EdgeInsets.all(12)),
                  child: const Icon(Icons.send),
                  onPressed: () => _send(_controller.text),
                ),
              ],
            ),
          ),
        ),
      ],
    );
  }
}
