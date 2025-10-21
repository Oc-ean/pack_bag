import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:pack_bag/src/common/common.dart';
import 'package:pack_bag/src/features/features.dart';

class TripDetailsPage extends ConsumerWidget {
  const TripDetailsPage({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final trip = ref.watch(selectedTripProvider);

    if (trip == null) {
      return Scaffold(
        body: Center(child: Text(context.localizations.noTripSelected)),
      );
    }

    final stats = ref.watch(tripStatsProvider(trip.id));
    final repository = ref.read(tripRepositoryProvider);

    return Scaffold(
      body: Stack(
        children: [
          Image.asset(appBackground),
          CustomScrollView(
            slivers: [
              TripAppBar(
                context: context,
                trip: trip,
                stats: stats,
                onTap: () => repository.deleteTrip(trip.id),
              ),
              SliverToBoxAdapter(
                child: _buildProgressCard(stats, context),
              ),
              SliverPadding(
                padding: const EdgeInsets.only(bottom: 20.0),
                sliver: _buildItemsList(context, stats, repository, trip.id),
              ),
            ],
          ),
        ],
      ),
      floatingActionButton: FloatingActionButton.extended(
        onPressed: () => showAddItemDialog(context, ref, trip.id),
        backgroundColor: Theme.of(context).colorScheme.primary,
        foregroundColor: Colors.white,
        icon: const Icon(Icons.add),
        label: Text(context.localizations.addItem),
      ),
    );
  }

  Widget _buildProgressCard(TripStats stats, BuildContext context) {
    return TweenAnimationBuilder<double>(
      tween: Tween(begin: 0.0, end: 1.0),
      duration: const Duration(milliseconds: 600),
      curve: Curves.easeOut,
      builder: (context, value, child) {
        return Transform.scale(
          scale: 0.8 + (0.2 * value),
          child: Opacity(opacity: value, child: child),
        );
      },
      child: Container(
        margin: const EdgeInsets.all(16),
        padding: const EdgeInsets.all(20),
        decoration: BoxDecoration(
          color: context.theme.cardColor,
          borderRadius: BorderRadius.circular(16),
          border: Border.all(
            color: context.theme.isDark
                ? Colors.transparent
                : context.theme.dividerColor.withValues(alpha: 0.5),
          ),
        ),
        child: Column(
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  context.localizations.packingProgress,
                  style: TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                    color: context.theme.isDark
                        ? Colors.white
                        : const Color(0xFF1E293B),
                  ),
                ),
                Text(
                  '${stats.packedItems}/${stats.totalItems}',
                  style: const TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.w600,
                    color: Color(0xFF0891B2),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 12),
            TweenAnimationBuilder<double>(
              tween: Tween(begin: 0.0, end: stats.progress),
              duration: const Duration(milliseconds: 800),
              curve: Curves.easeOutCubic,
              builder: (context, value, child) {
                return LinearProgressIndicator(
                  value: value,
                  minHeight: 8,
                  borderRadius: BorderRadius.circular(4),
                  backgroundColor: Colors.grey.shade200,
                  valueColor: const AlwaysStoppedAnimation<Color>(
                    Color(0xFF0891B2),
                  ),
                );
              },
            ),
            const SizedBox(height: 8),
            Text(
              '${(stats.progress * 100).toStringAsFixed(0)}% Complete',
              style: TextStyle(
                fontSize: 14,
                color: context.theme.isDark
                    ? Colors.grey.shade300
                    : Colors.grey.shade600,
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildItemsList(
    BuildContext context,
    TripStats stats,
    TripRepository repository,
    String tripId,
  ) {
    if (stats.itemsByCategory.isEmpty) {
      return SliverFillRemaining(
        child: Center(
          child: Text(context.localizations.noItemsYet),
        ),
      );
    }

    return SliverList(
      delegate: SliverChildBuilderDelegate(
        (context, index) {
          final categories = stats.itemsByCategory.keys.toList();
          final category = categories[index];
          final items = stats.itemsByCategory[category]!;

          return _buildCategorySection(
            context,
            category,
            items,
            repository,
            tripId,
            index,
          );
        },
        childCount: stats.itemsByCategory.length,
      ),
    );
  }

  Widget _buildCategorySection(
    BuildContext context,
    ItemCategory category,
    List<PackingItem> items,
    TripRepository repository,
    String tripId,
    int index,
  ) {
    return TweenAnimationBuilder<double>(
      tween: Tween(begin: 0.0, end: 1.0),
      duration: Duration(milliseconds: 300 + (index * 100)),
      curve: Curves.easeOut,
      builder: (context, value, child) {
        return Transform.translate(
          offset: Offset(30 * (1 - value), 0),
          child: Opacity(opacity: value, child: child),
        );
      },
      child: Container(
        margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
        decoration: BoxDecoration(
          color: context.theme.cardColor,
          borderRadius: BorderRadius.circular(12),
          border: Border.all(
            color: context.theme.isDark
                ? Colors.transparent
                : context.theme.dividerColor.withValues(alpha: 0.5),
          ),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Padding(
              padding: const EdgeInsets.all(16),
              child: Row(
                children: [
                  Icon(
                    getCategoryIcon(category),
                    color: Theme.of(context).colorScheme.primary,
                    size: 20,
                  ),
                  const SizedBox(width: 8),
                  Text(
                    getCategoryName(category),
                    style: TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.bold,
                      color: context.theme.isDark
                          ? Colors.white
                          : const Color(0xFF1E293B),
                    ),
                  ),
                  const Spacer(),
                  Container(
                    padding:
                        const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                    decoration: BoxDecoration(
                      color: Theme.of(context)
                          .colorScheme
                          .primary
                          .withValues(alpha: 0.1),
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: Text(
                      '${items.where((i) => i.isPacked).length}/${items.length}',
                      style: TextStyle(
                        fontSize: 12,
                        fontWeight: FontWeight.w600,
                        color: Theme.of(context).colorScheme.primary,
                      ),
                    ),
                  ),
                ],
              ),
            ),
            const Divider(height: 1),
            ...items.map(
              (item) => PackingItemTile(
                item: item,
                onToggle: () => repository.toggleItemPacked(tripId, item.id),
                onDelete: () => repository.removeItem(tripId, item.id),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
