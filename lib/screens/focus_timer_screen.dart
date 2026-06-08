import 'dart:async';
import 'package:flutter/material.dart';
import '../data/mock_data.dart';

class FocusTimerScreen extends StatefulWidget {
  const FocusTimerScreen({super.key});

  @override
  State<FocusTimerScreen> createState() => _FocusTimerScreenState();
}

class _FocusTimerScreenState extends State<FocusTimerScreen> {
  static const int _defaultSeconds = 1500; // 25 minutes

  int _totalSeconds = _defaultSeconds;
  int _remainingSeconds = _defaultSeconds;
  bool _isRunning = false;
  Timer? _timer;

  @override
  void dispose() {
    _timer?.cancel();
    super.dispose();
  }

  void _startPause() {
    if (_isRunning) {
      _timer?.cancel();
      setState(() => _isRunning = false);
    } else {
      setState(() => _isRunning = true);
      _timer = Timer.periodic(const Duration(seconds: 1), (_) {
        if (_remainingSeconds <= 0) {
          _timer?.cancel();
          setState(() => _isRunning = false);
          ScaffoldMessenger.of(context).showSnackBar(
            const SnackBar(
              content: Text('Tuyệt vời! Bạn đã hoàn thành phiên tập trung! 🎉'),
            ),
          );
          return;
        }
        setState(() => _remainingSeconds--);
      });
    }
  }

  void _toggleMode() {
    _timer?.cancel();
    setState(() {
      _isRunning = false;
      if (_totalSeconds == _defaultSeconds) {
        _totalSeconds = 300;
        _remainingSeconds = 300;
      } else {
        _totalSeconds = _defaultSeconds;
        _remainingSeconds = _defaultSeconds;
      }
    });
  }

  String _formatTime(int seconds) {
    final m = seconds ~/ 60;
    final s = seconds % 60;
    return '${m.toString().padLeft(2, '0')}:${s.toString().padLeft(2, '0')}';
  }

  double get _progress {
    if (_totalSeconds == 0) return 1.0;
    return _remainingSeconds / _totalSeconds;
  }

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;

    return Scaffold(
      appBar: AppBar(
        title: const Text('Tập Trung'),
        actions: [
          IconButton(
            icon: const Icon(Icons.share),
            onPressed: () {
              print('Chia sẻ trạng thái học tập!');
              ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(content: Text('Đã chia sẻ trạng thái!')),
              );
            },
          ),
        ],
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 16),
        child: Column(
          children: [
            const SizedBox(height: 32),
            // Timer display
            _buildTimerDisplay(colorScheme),
            const SizedBox(height: 40),
            // Controls
            _buildControls(colorScheme),
            const SizedBox(height: 40),
            // Virtual room
            _buildVirtualRoom(colorScheme),
            const SizedBox(height: 24),
          ],
        ),
      ),
    );
  }

  Widget _buildTimerDisplay(ColorScheme colorScheme) {
    return SizedBox(
      width: 220,
      height: 220,
      child: Stack(
        alignment: Alignment.center,
        children: [
          SizedBox(
            width: 220,
            height: 220,
            child: CircularProgressIndicator(
              value: _progress,
              strokeWidth: 10,
              backgroundColor: colorScheme.surfaceContainerHighest,
              valueColor: AlwaysStoppedAnimation(colorScheme.primary),
            ),
          ),
          Text(
            _formatTime(_remainingSeconds),
            style: TextStyle(
              fontSize: 56,
              fontFamily: 'monospace',
              fontWeight: FontWeight.bold,
              color: colorScheme.onSurface,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildControls(ColorScheme colorScheme) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        OutlinedButton(
          style: OutlinedButton.styleFrom(
            shape: const StadiumBorder(),
            padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 14),
          ),
          onPressed: _toggleMode,
          child: Text(
            _totalSeconds == _defaultSeconds
                ? 'Khởi động (5 phút)'
                : 'Tập trung (25 phút)',
          ),
        ),
        const SizedBox(width: 16),
        FilledButton(
          style: FilledButton.styleFrom(
            shape: const StadiumBorder(),
            padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 14),
          ),
          onPressed: _startPause,
          child: Text(_isRunning ? 'Tạm dừng' : 'Bắt đầu Tập trung'),
        ),
      ],
    );
  }

  Widget _buildVirtualRoom(ColorScheme colorScheme) {
    return Card(
      color: colorScheme.surfaceContainer,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
      child: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Icon(Icons.circle, size: 10, color: Colors.green.shade400),
                const SizedBox(width: 8),
                Text(
                  'Phòng học online',
                  style: Theme.of(context).textTheme.titleMedium,
                ),
              ],
            ),
            const SizedBox(height: 16),
            if (MockData.roomMembers.isEmpty)
              Text(
                'Chưa có ai trong phòng. Hãy mời bạn bè để học cùng nhau',
                style: Theme.of(context).textTheme.bodySmall?.copyWith(
                      color: colorScheme.onSurface.withValues(alpha: 0.5),
                    ),
              )
            else
              Wrap(
                spacing: 24,
                runSpacing: 16,
                children: MockData.roomMembers
                    .map((f) => _buildFriendAvatar(f))
                    .toList(),
              ),
          ],
        ),
      ),
    );
  }

  void _kickFriend(MockFriend friend) {
    setState(() {
      MockData.roomMembers.removeWhere((m) => m.name == friend.name);
    });
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text('${friend.name} đã rời phòng học.')),
    );
  }

  Widget _buildFriendAvatar(MockFriend friend) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        SizedBox(
          width: 52,
          height: 52,
          child: Stack(
            clipBehavior: Clip.none,
            children: [
              CircleAvatar(
                radius: 24,
                backgroundColor: friend.avatarColor,
                child: Text(
                  friend.avatarLetter,
                  style: const TextStyle(
                    color: Colors.white,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
              Positioned(
                right: -4,
                top: -4,
                child: GestureDetector(
                  onTap: () => _kickFriend(friend),
                  child: Container(
                    width: 20,
                    height: 20,
                    decoration: BoxDecoration(
                      color: Colors.red.shade400,
                      shape: BoxShape.circle,
                      border: Border.all(
                        color: Theme.of(context).colorScheme.surfaceContainer,
                        width: 2,
                      ),
                    ),
                    child: const Icon(Icons.close, size: 12, color: Colors.white),
                  ),
                ),
              ),
              Positioned(
                right: 0,
                bottom: 0,
                child: Container(
                  width: 14,
                  height: 14,
                  decoration: BoxDecoration(
                    color: Colors.green.shade400,
                    shape: BoxShape.circle,
                    border: Border.all(
                      color: Theme.of(context).colorScheme.surfaceContainer,
                      width: 2,
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
        const SizedBox(height: 6),
        Text(
          friend.name,
          style: Theme.of(context).textTheme.bodySmall,
        ),
      ],
    );
  }
}
