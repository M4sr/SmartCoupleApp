import 'package:flutter/material.dart';
import '../../../core/constants/app_colors.dart';
import '../../../core/constants/app_sizes.dart';
import '../../../core/constants/app_text_styles.dart';
import '../../auth/widgets/cute_background.dart';

class ChatScreen extends StatefulWidget {
  const ChatScreen({super.key});

  @override
  State<ChatScreen> createState() => _ChatScreenState();
}

class _ChatScreenState extends State<ChatScreen> {
  final TextEditingController _messageController = TextEditingController();

  final List<Map<String, dynamic>> _messages = [
    {
      'text': 'Aku udah sampai kantor nih sayang! 🥰',
      'isMe': false,
      'time': '08:30',
    },
    {
      'text': 'Alhamdulillah, semangat kerjanya yaa! ❤️',
      'isMe': true,
      'time': '08:32',
    },
    {
      'text': 'Nanti siang makan apa?',
      'isMe': true,
      'time': '08:32',
    },
    {
      'text': 'Belum tau nih, enaknya apa ya? 🤔',
      'isMe': false,
      'time': '08:35',
    },
    {
      'text': 'Nanti pesen makanan kesukaanmu aja',
      'isMe': true,
      'time': '08:40',
    },
  ];

  @override
  void dispose() {
    _messageController.dispose();
    super.dispose();
  }

  void _sendMessage([String? text]) {
    final msg = text ?? _messageController.text;
    if (msg.trim().isEmpty) return;
    
    setState(() {
      _messages.add({
        'text': msg,
        'isMe': true,
        'time': 'Baru saja',
      });
    });
    _messageController.clear();
  }

  void _showMockCallDialog(String type) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        backgroundColor: Colors.white,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(AppSizes.radiusXl)),
        title: Column(
          children: [
            const CircleAvatar(
              radius: 40,
              backgroundImage: NetworkImage('https://ui-avatars.com/api/?name=P&background=FFF0F3&color=FF8FA3'),
            ),
            const SizedBox(height: AppSizes.md),
            Text(
              type == 'video' ? 'Memanggil Video...' : 'Memanggil Suara...',
              style: AppTextStyles.h3.copyWith(color: AppColors.primary, fontWeight: FontWeight.bold),
            ),
          ],
        ),
        content: Text(
          'Pasangan Anda sedang bersiap untuk menjawab panggilan cinta ini 💖',
          textAlign: TextAlign.center,
          style: AppTextStyles.bodyMedium.copyWith(color: AppColors.textHint),
        ),
        actionsAlignment: MainAxisAlignment.center,
        actions: [
          ElevatedButton.icon(
            style: ElevatedButton.styleFrom(
              backgroundColor: AppColors.error,
              foregroundColor: Colors.white,
              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(AppSizes.radiusLg)),
            ),
            onPressed: () => Navigator.pop(context),
            icon: const Icon(Icons.call_end_rounded),
            label: const Text('Tutup'),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      extendBodyBehindAppBar: true,
      appBar: _buildAppBar(),
      body: CuteBackground(
        child: SafeArea(
          child: Column(
            children: [
              Expanded(
                child: ListView.builder(
                  padding: const EdgeInsets.only(left: AppSizes.md, right: AppSizes.md, top: AppSizes.md, bottom: AppSizes.md),
                  itemCount: _messages.length + 1, // +1 for the date separator
                  itemBuilder: (context, index) {
                    if (index == 0) {
                      return _buildDateSeparator();
                    }
                    final message = _messages[index - 1];
                    return _buildMessageBubble(
                      text: message['text'] as String,
                      isMe: message['isMe'] as bool,
                      time: message['time'] as String,
                    );
                  },
                ),
              ),
              _buildQuickActions(),
              _buildMessageInput(),
            ],
          ),
        ),
      ),
    );
  }

  PreferredSizeWidget _buildAppBar() {
    return AppBar(
      backgroundColor: Colors.white.withOpacity(0.9),
      elevation: 0,
      surfaceTintColor: Colors.transparent,
      leading: IconButton(
        icon: const Icon(Icons.arrow_back_ios_new_rounded, color: AppColors.primary),
        onPressed: () => Navigator.pop(context),
      ),
      titleSpacing: 0,
      title: Row(
        children: [
          Stack(
            children: [
              CircleAvatar(
                radius: 20,
                backgroundColor: const Color(0xFFFFF0F3),
                child: Text('P', style: AppTextStyles.h3.copyWith(color: const Color(0xFFFF8FA3), fontWeight: FontWeight.bold)),
              ),
              Positioned(
                right: 0,
                bottom: 0,
                child: Container(
                  width: 12,
                  height: 12,
                  decoration: BoxDecoration(
                    color: AppColors.success,
                    shape: BoxShape.circle,
                    border: Border.all(color: Colors.white, width: 2),
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(width: AppSizes.md),
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                'Pasangan Anda',
                style: AppTextStyles.h3.copyWith(color: AppColors.textDark, fontWeight: FontWeight.bold),
              ),
              Text(
                'Online',
                style: AppTextStyles.caption.copyWith(color: AppColors.success),
              ),
            ],
          ),
        ],
      ),
      actions: [
        _buildAppbarButton(Icons.call_rounded, AppColors.info, () => _showMockCallDialog('voice')),
        const SizedBox(width: AppSizes.xs),
        _buildAppbarButton(Icons.videocam_rounded, AppColors.primary, () => _showMockCallDialog('video')),
        PopupMenuButton<String>(
          icon: const Icon(Icons.more_vert_rounded, color: AppColors.textHint),
          color: Colors.white,
          surfaceTintColor: Colors.transparent,
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(AppSizes.radiusLg)),
          elevation: 4,
          onSelected: (value) {
            // TODO: handle menu selection
          },
          itemBuilder: (BuildContext context) => <PopupMenuEntry<String>>[
            PopupMenuItem<String>(
              value: 'profil',
              child: Text('Profil Pasangan', style: AppTextStyles.bodyMedium.copyWith(color: AppColors.textDark)),
            ),
            PopupMenuItem<String>(
              value: 'galeri',
              child: Text('Galeri Bersama', style: AppTextStyles.bodyMedium.copyWith(color: AppColors.textDark)),
            ),
            PopupMenuItem<String>(
              value: 'kencan',
              child: Text('Pengingat Kencan', style: AppTextStyles.bodyMedium.copyWith(color: AppColors.textDark)),
            ),
            PopupMenuItem<String>(
              value: 'wallpaper',
              child: Text('Ubah Latar Chat', style: AppTextStyles.bodyMedium.copyWith(color: AppColors.textDark)),
            ),
            PopupMenuItem<String>(
              value: 'ekspor',
              child: Text('Ekspor Memori', style: AppTextStyles.bodyMedium.copyWith(color: AppColors.textDark)),
            ),
          ],
        ),
        const SizedBox(width: AppSizes.xs),
      ],
    );
  }

  Widget _buildAppbarButton(IconData icon, Color color, VoidCallback onTap) {
    return Container(
      margin: const EdgeInsets.symmetric(vertical: 8),
      decoration: BoxDecoration(
        color: color.withOpacity(0.1),
        shape: BoxShape.circle,
      ),
      child: IconButton(
        icon: Icon(icon, color: color, size: 20),
        onPressed: onTap,
      ),
    );
  }

  Widget _buildDateSeparator() {
    return Container(
      margin: const EdgeInsets.symmetric(vertical: AppSizes.lg),
      child: Center(
        child: Container(
          padding: const EdgeInsets.symmetric(horizontal: AppSizes.md, vertical: AppSizes.xs),
          decoration: BoxDecoration(
            color: Colors.white.withOpacity(0.6),
            borderRadius: BorderRadius.circular(AppSizes.radiusLg),
          ),
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              const Icon(Icons.lock_rounded, size: 12, color: AppColors.textHint),
              const SizedBox(width: AppSizes.xs),
              Text(
                'Pesan dienkripsi dengan cinta 💖',
                style: AppTextStyles.caption.copyWith(color: AppColors.textHint, fontSize: 10),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildMessageBubble({required String text, required bool isMe, required String time}) {
    return Padding(
      padding: const EdgeInsets.only(bottom: AppSizes.md),
      child: Row(
        mainAxisAlignment: isMe ? MainAxisAlignment.end : MainAxisAlignment.start,
        crossAxisAlignment: CrossAxisAlignment.end,
        children: [
          if (!isMe) ...[
            CircleAvatar(
              radius: 16,
              backgroundColor: const Color(0xFFFFF0F3),
              child: Text('P', style: AppTextStyles.caption.copyWith(color: const Color(0xFFFF8FA3), fontWeight: FontWeight.bold)),
            ),
            const SizedBox(width: AppSizes.xs),
          ],
          Flexible(
            child: Container(
              padding: const EdgeInsets.symmetric(horizontal: AppSizes.lg, vertical: AppSizes.md),
              decoration: BoxDecoration(
                color: isMe ? AppColors.primary : Colors.white,
                borderRadius: BorderRadius.only(
                  topLeft: const Radius.circular(AppSizes.radiusLg),
                  topRight: const Radius.circular(AppSizes.radiusLg),
                  bottomLeft: Radius.circular(isMe ? AppSizes.radiusLg : 4), // Sharp tail for partner
                  bottomRight: Radius.circular(isMe ? 4 : AppSizes.radiusLg), // Sharp tail for me
                ),
                boxShadow: [
                  BoxShadow(
                    color: (isMe ? AppColors.primary : Colors.black).withOpacity(0.1),
                    blurRadius: 5,
                    offset: const Offset(0, 2),
                  ),
                ],
              ),
              child: Column(
                crossAxisAlignment: isMe ? CrossAxisAlignment.end : CrossAxisAlignment.start,
                children: [
                  Text(
                    text,
                    style: AppTextStyles.bodyLarge.copyWith(
                      color: isMe ? Colors.white : AppColors.textDark,
                    ),
                  ),
                  const SizedBox(height: 4),
                  Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Text(
                        time,
                        style: AppTextStyles.caption.copyWith(
                          color: isMe ? Colors.white.withOpacity(0.7) : AppColors.textHint,
                          fontSize: 10,
                        ),
                      ),
                      if (isMe) ...[
                        const SizedBox(width: 4),
                        Icon(Icons.done_all_rounded, size: 14, color: Colors.white.withOpacity(0.9)),
                      ]
                    ],
                  ),
                ],
              ),
            ),
          ),
          if (isMe) const SizedBox(width: AppSizes.xs), // spacing for layout symmetry
        ],
      ),
    );
  }

  Widget _buildQuickActions() {
    final actions = ['Kangen! 🥺', 'Semangat sayang! 💪', 'Mwah 💋', 'Udah makan? 🍲'];
    return Container(
      height: 40,
      margin: const EdgeInsets.only(bottom: AppSizes.xs),
      child: ListView.separated(
        scrollDirection: Axis.horizontal,
        padding: const EdgeInsets.symmetric(horizontal: AppSizes.md),
        itemCount: actions.length,
        separatorBuilder: (context, index) => const SizedBox(width: AppSizes.sm),
        itemBuilder: (context, index) {
          return ActionChip(
            label: Text(actions[index]),
            labelStyle: AppTextStyles.label.copyWith(color: AppColors.primary, fontWeight: FontWeight.bold),
            backgroundColor: Colors.white.withOpacity(0.9),
            side: BorderSide(color: AppColors.primaryLight.withOpacity(0.5)),
            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(AppSizes.radiusLg)),
            onPressed: () => _sendMessage(actions[index]),
          );
        },
      ),
    );
  }

  Widget _buildMessageInput() {
    return Container(
      padding: const EdgeInsets.fromLTRB(AppSizes.md, AppSizes.xs, AppSizes.md, AppSizes.md),
      color: Colors.transparent, // Background transparent
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.end,
        children: [
          Expanded(
            child: Container(
              padding: const EdgeInsets.symmetric(horizontal: AppSizes.xs),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(24),
              ),
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.end,
                children: [
                  const SizedBox(width: AppSizes.sm),
                  Expanded(
                    child: TextField(
                      controller: _messageController,
                      style: AppTextStyles.bodyMedium.copyWith(color: AppColors.textDark), // Make text visible
                      decoration: InputDecoration(
                        hintText: 'Ketik pesan...',
                        hintStyle: AppTextStyles.bodyMedium.copyWith(color: AppColors.textHint),
                        border: InputBorder.none,
                        enabledBorder: InputBorder.none,
                        focusedBorder: InputBorder.none, // Remove pink border on focus
                        errorBorder: InputBorder.none,
                        focusedErrorBorder: InputBorder.none,
                        contentPadding: const EdgeInsets.symmetric(vertical: 12),
                      ),
                      maxLines: 5,
                      minLines: 1,
                      textInputAction: TextInputAction.send,
                      onSubmitted: (_) => _sendMessage(),
                      onChanged: (text) {
                        // Trigger rebuild to update Send/Mic icon
                        setState(() {});
                      },
                    ),
                  ),
                  IconButton(
                    icon: const Icon(Icons.attach_file_rounded, color: AppColors.textHint),
                    onPressed: () {},
                    constraints: const BoxConstraints(),
                    padding: const EdgeInsets.only(left: 8, top: 12, bottom: 12, right: 8),
                  ),
                  AnimatedSize(
                    duration: const Duration(milliseconds: 250),
                    curve: Curves.easeOutQuint,
                    child: _messageController.text.isEmpty
                        ? IconButton(
                            icon: const Icon(Icons.camera_alt_rounded, color: AppColors.textHint),
                            onPressed: () {},
                            constraints: const BoxConstraints(),
                            padding: const EdgeInsets.only(right: 12, top: 12, bottom: 12, left: 4),
                          )
                        : const SizedBox.shrink(),
                  ),
                ],
              ),
            ),
          ),
          const SizedBox(width: AppSizes.xs),
          Container(
            margin: const EdgeInsets.only(bottom: 2), // Align visually with the baseline
            decoration: BoxDecoration(
              gradient: const LinearGradient(
                colors: [AppColors.primary, AppColors.primaryDark],
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
              ),
              shape: BoxShape.circle,
              boxShadow: [
                BoxShadow(
                  color: AppColors.primary.withOpacity(0.3),
                  blurRadius: 8,
                  offset: const Offset(0, 4),
                ),
              ],
            ),
            child: IconButton(
              icon: Icon(
                _messageController.text.isNotEmpty ? Icons.send_rounded : Icons.mic_rounded,
                color: Colors.white,
                size: 24,
              ),
              onPressed: () {
                if (_messageController.text.isNotEmpty) {
                  _sendMessage();
                } else {
                  // TODO: Handle voice note recording
                }
              },
              padding: const EdgeInsets.all(12),
              constraints: const BoxConstraints(),
            ),
          ),
        ],
      ),
    );
  }
}

