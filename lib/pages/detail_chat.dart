import 'package:flutter/material.dart';
import 'package:ui_ecommerce/ui/theme/app_theme.dart';

class ChatScreen extends StatefulWidget {
  final String contactName;
  final IconData? contactAvatar;

  const ChatScreen({super.key, required this.contactName, this.contactAvatar});

  @override
  State<ChatScreen> createState() => _ChatScreenState();
}

class _ChatScreenState extends State<ChatScreen> {
  final List<Map<String, dynamic>> messages = [
    {'text': 'Hello! Welcome to EcoGlobal 👋', 'isMe': false, 'time': '12:30', 'status': 'sent'},
    {'text': 'Hi! I have a question about my order', 'isMe': true, 'time': '12:31', 'status': 'read'},
    {'text': 'Of course! Please tell me your order number and I will help you.', 'isMe': false, 'time': '12:32', 'status': 'sent'},
    {'text': 'My order number is #EG-2024-001. The item hasn\'t arrived yet.', 'isMe': true, 'time': '12:33', 'status': 'read'},
    {'text': 'Let me check that for you... It looks like your order is currently in transit and should arrive within 2 days.', 'isMe': false, 'time': '12:35', 'status': 'sent'},
    {'text': 'Thank you so much! 🙏', 'isMe': true, 'time': '12:36', 'status': 'read'},
  ];

  final TextEditingController _controller = TextEditingController();
  final ScrollController _scrollController = ScrollController();

  String _formatCurrentTime() {
    final now = TimeOfDay.now();
    return '${now.hour.toString().padLeft(2, '0')}:${now.minute.toString().padLeft(2, '0')}';
  }

  void _sendMessage() {
    if (_controller.text.trim().isEmpty) return;
    setState(() {
      messages.add({
        'text': _controller.text.trim(),
        'isMe': true,
        'time': _formatCurrentTime(),
        'status': 'sent',
      });
      _controller.clear();
    });
    // Simulate reply
    Future.delayed(const Duration(seconds: 1), () {
      setState(() {
        messages.add({
          'text': 'Terima kasih telah menghubungi kami! Kami akan merespons dalam waktu singkat.',
          'isMe': false,
          'time': _formatCurrentTime(),
          'status': 'sent',
        });
      });
    });
  }

  @override
  void dispose() {
    _controller.dispose();
    _scrollController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF1F5F9),
      appBar: AppBar(
        backgroundColor: AppTheme.surfaceWhite,
        foregroundColor: AppTheme.onSurface,
        elevation: 0,
        leading: IconButton(
          icon: Container(
            padding: const EdgeInsets.all(6),
            decoration: BoxDecoration(color: AppTheme.primaryContainer, borderRadius: BorderRadius.circular(AppTheme.radiusMd)),
            child: const Icon(Icons.arrow_back, color: AppTheme.primary, size: 20),
          ),
          onPressed: () => Navigator.pop(context),
        ),
        title: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              widget.contactName,
              style: const TextStyle(fontWeight: FontWeight.bold, color: AppTheme.onSurface),
            ),
            const Text('Online', style: TextStyle(fontSize: 11, color: AppTheme.success)),
          ],
        ),
        actions: [
          IconButton(icon: const Icon(Icons.call, color: AppTheme.primary), onPressed: () {}),
          IconButton(icon: const Icon(Icons.videocam, color: AppTheme.primary), onPressed: () {}),
          IconButton(icon: const Icon(Icons.more_vert, color: AppTheme.onSurfaceMuted), onPressed: () {}),
          SizedBox(width: AppTheme.space3),
        ],
      ),
      body: Column(
        children: [
          // Info banner
          Container(
            margin: EdgeInsets.symmetric(horizontal: AppTheme.space4, vertical: AppTheme.space2),
            padding: const EdgeInsets.all(10),
            decoration: BoxDecoration(
              color: AppTheme.primaryContainer,
              borderRadius: BorderRadius.circular(AppTheme.radiusMd),
            ),
            child: Row(
              children: [
                const Icon(Icons.security, color: AppTheme.primary, size: 18),
                SizedBox(width: AppTheme.space2),
                const Expanded(
                  child: Text(
                    'Messages are end-to-end encrypted. Only you and the recipient can read them.',
                    style: TextStyle(fontSize: 11, color: AppTheme.onSurfaceMuted),
                  ),
                ),
              ],
            ),
          ),
          // Messages
          Expanded(
            child: ListView.builder(
              controller: _scrollController,
              reverse: true,
              padding: EdgeInsets.symmetric(horizontal: AppTheme.space4, vertical: AppTheme.space4),
              itemCount: messages.length,
              itemBuilder: (context, index) {
                final msg = messages[messages.length - index - 1];
                return _buildMessageBubble(msg);
              },
            ),
          ),
          // Input bar
          _buildInputBar(),
        ],
      ),
    );
  }

  Widget _buildMessageBubble(Map<String, dynamic> msg) {
    final isMe = msg['isMe'] as bool;
    return Padding(
      padding: EdgeInsets.only(bottom: AppTheme.space3),
      child: Row(
        mainAxisAlignment: isMe ? MainAxisAlignment.end : MainAxisAlignment.start,
        children: [
          if (!isMe) ...[
            CircleAvatar(
              radius: 16,
              backgroundImage: const AssetImage('assets/images/avatar/nike.png'),
              backgroundColor: AppTheme.primaryContainer,
            ),
            SizedBox(width: AppTheme.space2),
          ],
          Flexible(
            child: Container(
              constraints: BoxConstraints(maxWidth: MediaQuery.of(context).size.width * 0.72),
              decoration: BoxDecoration(
                gradient: isMe ? AppTheme.buttonGradient : null,
                color: isMe ? null : AppTheme.surfaceWhite,
                borderRadius: BorderRadius.only(
                  topLeft: const Radius.circular(AppTheme.radiusLg),
                  topRight: const Radius.circular(AppTheme.radiusLg),
                  bottomLeft: Radius.circular(isMe ? AppTheme.radiusLg : 4),
                  bottomRight: Radius.circular(isMe ? 4 : AppTheme.radiusLg),
                ),
                boxShadow: isMe ? null : AppTheme.shadow1,
              ),
              padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 10),
              child: Column(
                crossAxisAlignment: isMe ? CrossAxisAlignment.end : CrossAxisAlignment.start,
                children: [
                  Text(
                    msg['text'],
                    style: TextStyle(fontSize: 14, color: isMe ? Colors.white : AppTheme.onSurface),
                  ),
                  SizedBox(height: 4),
                  Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Text(
                        msg['time'],
                        style: TextStyle(fontSize: 10, color: isMe ? Colors.white70 : AppTheme.onSurfaceMuted),
                      ),
                      if (isMe) ...[
                        SizedBox(width: 4),
                        Icon(msg['status'] == 'read' ? Icons.done_all : Icons.done, size: 14, color: msg['status'] == 'read' ? Colors.white : Colors.white70),
                      ],
                    ],
                  ),
                ],
              ),
            ),
          ),
          if (isMe) SizedBox(width: AppTheme.space2),
        ],
      ),
    );
  }

  Widget _buildInputBar() {
    return Container(
      padding: EdgeInsets.symmetric(horizontal: AppTheme.space3, vertical: AppTheme.space3),
      decoration: BoxDecoration(
        color: AppTheme.surfaceWhite,
        boxShadow: AppTheme.shadow1,
      ),
      child: Row(
        children: [
          // Attachment button
          _inputIconButton(Icons.attach_file, AppTheme.onSurfaceMuted),
          SizedBox(width: AppTheme.space2),
          // Text field
          Expanded(
            child: Container(
              decoration: BoxDecoration(
                color: AppTheme.scaffoldBg,
                borderRadius: BorderRadius.circular(AppTheme.radiusFull),
              ),
              child: TextField(
                controller: _controller,
                decoration: InputDecoration(
                  hintText: 'Type a message...',
                  hintStyle: const TextStyle(color: AppTheme.onSurfaceMuted),
                  border: InputBorder.none,
                  contentPadding: EdgeInsets.symmetric(horizontal: AppTheme.space4, vertical: 10),
                ),
                maxLines: null,
                textCapitalization: TextCapitalization.sentences,
                onSubmitted: (_) => _sendMessage(),
              ),
            ),
          ),
          SizedBox(width: AppTheme.space2),
          // Voice / Send button
          InkWell(
            onTap: _sendMessage,
            child: Container(
              width: 44,
              height: 44,
              decoration: BoxDecoration(
                gradient: AppTheme.buttonGradient,
                borderRadius: BorderRadius.circular(AppTheme.radiusFull),
                boxShadow: AppTheme.shadow1,
              ),
              child: const Icon(Icons.send, color: Colors.white, size: 20),
            ),
          ),
          SizedBox(width: AppTheme.space3),
        ],
      ),
    );
  }

  Widget _inputIconButton(IconData icon, Color color) {
    return InkWell(
      onTap: () {},
      child: Container(
        width: 36,
        height: 36,
        decoration: BoxDecoration(color: AppTheme.primaryContainer, borderRadius: BorderRadius.circular(AppTheme.radiusMd)),
        child: Icon(icon, color: color, size: 18),
      ),
    );
  }
}
