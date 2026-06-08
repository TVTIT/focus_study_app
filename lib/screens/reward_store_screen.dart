import 'package:flutter/material.dart';
import '../data/mock_data.dart';

String _formatPoints(int points) {
  if (points >= 1000) {
    return '${points ~/ 1000},${(points % 1000).toString().padLeft(3, '0')}';
  }
  return points.toString();
}

class RewardStoreScreen extends StatelessWidget {
  const RewardStoreScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;
    final textTheme = Theme.of(context).textTheme;

    return Scaffold(
      appBar: AppBar(title: const Text('Đổi Điểm Thưởng')),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Points Balance Header
            _PointsBalanceCard(colorScheme: colorScheme, textTheme: textTheme),
            const SizedBox(height: 24),

            // Section A - Virtual Items
            _SectionHeader(
              icon: Icons.auto_awesome,
              title: 'Vật Phẩm Trang Trí Tài Khoản',
              textTheme: textTheme,
            ),
            const SizedBox(height: 12),
            _ItemGrid(
              items: MockData.virtualItems,
              colorScheme: colorScheme,
              textTheme: textTheme,
            ),
            const SizedBox(height: 24),

            // Section B - Real Vouchers
            _SectionHeader(
              icon: Icons.confirmation_number,
              title: 'Voucher Quà Tặng',
              textTheme: textTheme,
            ),
            const SizedBox(height: 12),
            _ItemGrid(
              items: MockData.realVouchers,
              isVoucherSection: true,
              colorScheme: colorScheme,
              textTheme: textTheme,
            ),
            const SizedBox(height: 16),
          ],
        ),
      ),
    );
  }
}

class _PointsBalanceCard extends StatelessWidget {
  const _PointsBalanceCard({
    required this.colorScheme,
    required this.textTheme,
  });

  final ColorScheme colorScheme;
  final TextTheme textTheme;

  @override
  Widget build(BuildContext context) {
    return Card(
      color: colorScheme.primaryContainer,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
      child: Padding(
        padding: const EdgeInsets.symmetric(vertical: 24, horizontal: 20),
        child: Row(
          children: [
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    '🪙 ${_formatPoints(MockData.userPoints)} Điểm',
                    style: textTheme.headlineSmall?.copyWith(
                      fontWeight: FontWeight.bold,
                      color: colorScheme.onPrimaryContainer,
                    ),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    'Điểm thưởng hiện tại',
                    style: textTheme.bodyMedium?.copyWith(
                      color: colorScheme.onPrimaryContainer.withValues(
                        alpha: 0.8,
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _SectionHeader extends StatelessWidget {
  const _SectionHeader({
    required this.icon,
    required this.title,
    required this.textTheme,
  });

  final IconData icon;
  final String title;
  final TextTheme textTheme;

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Icon(icon, size: 22),
        const SizedBox(width: 8),
        Text(
          title,
          style: textTheme.titleMedium?.copyWith(fontWeight: FontWeight.bold),
        ),
      ],
    );
  }
}

class _ItemGrid extends StatelessWidget {
  const _ItemGrid({
    required this.items,
    this.isVoucherSection = false,
    required this.colorScheme,
    required this.textTheme,
  });

  final List<RewardItem> items;
  final bool isVoucherSection;
  final ColorScheme colorScheme;
  final TextTheme textTheme;

  @override
  Widget build(BuildContext context) {
    return GridView.builder(
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      itemCount: items.length,
      gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 2,
        crossAxisSpacing: 12,
        mainAxisSpacing: 12,
        childAspectRatio: 0.85,
      ),
      itemBuilder: (context, index) {
        final item = items[index];
        final canAfford = MockData.userPoints >= item.price;
        final isHot = isVoucherSection && item.price >= 10000;

        return Card(
          color: isVoucherSection
              ? colorScheme.surfaceContainerHigh
              : colorScheme.surfaceContainer,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(14),
          ),
          child: Padding(
            padding: const EdgeInsets.all(12),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                // Emoji + optional HOT badge
                Stack(
                  clipBehavior: Clip.none,
                  children: [
                    Text(item.emoji, style: const TextStyle(fontSize: 36)),

                    if (isHot)
                      Positioned(
                        top: -6,
                        right: -26,
                        child: Container(
                          padding: const EdgeInsets.symmetric(horizontal: 8),
                          decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(14),
                            color: Colors.red.shade300
                          ),
                          child: Text('Hot', style: TextStyle(fontSize: 14)),
                        ),
                      ),
                  ],
                ),
                const SizedBox(height: 8),
                Text(
                  item.name,
                  style: textTheme.bodyMedium?.copyWith(
                    fontWeight: FontWeight.w600,
                  ),
                  textAlign: TextAlign.center,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                ),
                const SizedBox(height: 4),
                Text(
                  '${_formatPoints(item.price)} điểm',
                  style: textTheme.bodySmall?.copyWith(
                    color: colorScheme.primary,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const SizedBox(height: 8),
                SizedBox(
                  width: double.infinity,
                  child: FilledButton.tonal(
                    onPressed: canAfford
                        ? () {
                            debugPrint('Đã đổi: ${item.name}');
                            ScaffoldMessenger.of(context).showSnackBar(
                              SnackBar(
                                content: Text('Đã đổi: ${item.name}! 🎉'),
                                behavior: SnackBarBehavior.floating,
                              ),
                            );
                          }
                        : null,
                    child: Text(
                      canAfford ? 'Đổi' : 'Chưa đủ điểm',
                      style: const TextStyle(fontSize: 12),
                    ),
                  ),
                ),
              ],
            ),
          ),
        );
      },
    );
  }
}
