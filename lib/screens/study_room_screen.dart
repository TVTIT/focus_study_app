import 'package:flutter/material.dart';
import '../data/mock_data.dart';

class StudyRoomScreen extends StatefulWidget {
  final VoidCallback? onStartSession;

  const StudyRoomScreen({super.key, this.onStartSession});

  @override
  State<StudyRoomScreen> createState() => _StudyRoomScreenState();
}

class _StudyRoomScreenState extends State<StudyRoomScreen> {
  final Set<String> _invitedFriends = {};

  void _inviteFriend(MockFriend friend) {
    // Add to shared room members if not already present
    if (!MockData.roomMembers.any((m) => m.name == friend.name)) {
      MockData.roomMembers.add(MockFriend(
        name: friend.name.split(' ').first,
        avatarLetter: friend.avatarLetter,
        status: FriendStatus.online,
        avatarColor: friend.avatarColor,
      ));
    }
    setState(() => _invitedFriends.add(friend.name));
    print('Đã mời: ${friend.name}');
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text('${friend.name} đã vào phòng học!')),
    );
  }

  void _startGroupSession() {
    print('Đã tạo phòng học nhóm!');
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text('Bắt đầu phòng học nhóm!')),
    );
    widget.onStartSession?.call();
  }

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;

    return Scaffold(
      appBar: AppBar(title: const Text('Phòng Học Nhóm')),
      body: Column(
        children: [
          // Header banner
          Padding(
            padding: const EdgeInsets.fromLTRB(16, 16, 16, 8),
            child: Card(
              color: colorScheme.surfaceContainer,
              child: Padding(
                padding: const EdgeInsets.all(16),
                child: Row(
                  children: [
                    Icon(Icons.diversity_3, size: 36, color: colorScheme.primary),
                    const SizedBox(width: 16),
                    Expanded(
                      child: Text(
                        'Mời bạn bè vào phòng học để cùng nhau tập trung!',
                        style: Theme.of(context).textTheme.bodyMedium,
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),

          // Friends list
          Expanded(
            child: ListView.builder(
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
              itemCount: MockData.allFriends.length,
              itemBuilder: (context, index) {
                final friend = MockData.allFriends[index];
                final isInvited = _invitedFriends.contains(friend.name);

                return ListTile(
                  leading: Stack(
                    children: [
                      CircleAvatar(
                        backgroundColor: friend.isOnline
                            ? friend.avatarColor
                            : friend.avatarColor.withValues(alpha: 0.4),
                        child: Text(
                          friend.avatarLetter,
                          style: const TextStyle(
                            color: Colors.white,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ),
                      if (friend.isOnline)
                        Positioned(
                          right: 0,
                          bottom: 0,
                          child: Container(
                            width: 12,
                            height: 12,
                            decoration: BoxDecoration(
                              color: friend.status == FriendStatus.studying
                                  ? const Color(0xFFF44336)
                                  : const Color(0xFF4CAF50),
                              shape: BoxShape.circle,
                              border: Border.all(
                                color: colorScheme.surface,
                                width: 2,
                              ),
                            ),
                          ),
                        ),
                    ],
                  ),
                  title: Text(
                    friend.name,
                    style: TextStyle(
                      color: friend.isOnline
                          ? colorScheme.onSurface
                          : colorScheme.onSurface.withValues(alpha: 0.5),
                    ),
                  ),
                  subtitle: Text(
                    switch (friend.status) {
                      FriendStatus.online => 'Trực tuyến',
                      FriendStatus.studying => 'Đang học',
                      FriendStatus.offline => 'Ngoại tuyến',
                    },
                    style: TextStyle(
                      color: switch (friend.status) {
                        FriendStatus.online => const Color(0xFF4CAF50),
                        FriendStatus.studying => const Color(0xFFF44336),
                        FriendStatus.offline => colorScheme.onSurface.withValues(alpha: 0.4),
                      },
                    ),
                  ),
                  trailing: _buildInviteButton(friend, isInvited, colorScheme),
                );
              },
            ),
          ),
        ],
      ),

      // Bottom button
      bottomNavigationBar: Padding(
        padding: const EdgeInsets.fromLTRB(16, 8, 16, 24),
        child: FilledButton.icon(
          onPressed: _startGroupSession,
          icon: const Icon(Icons.play_arrow),
          label: const Text('Bắt đầu Phòng học'),
          style: FilledButton.styleFrom(
            minimumSize: const Size.fromHeight(52),
          ),
        ),
      ),
    );
  }

  Widget _buildInviteButton(
    MockFriend friend,
    bool isInvited,
    ColorScheme colorScheme,
  ) {
    if (friend.status != FriendStatus.online) {
      return OutlinedButton(
        onPressed: null,
        child: Text(friend.status == FriendStatus.studying ? 'Đang học' : 'Mời'),
      );
    }

    if (isInvited) {
      return OutlinedButton.icon(
        onPressed: null,
        icon: const Icon(Icons.check, size: 18),
        label: const Text('Đã mời'),
      );
    }

    return OutlinedButton(
      onPressed: () => _inviteFriend(friend),
      style: OutlinedButton.styleFrom(
        foregroundColor: colorScheme.primary,
      ),
      child: const Text('Mời'),
    );
  }
}
