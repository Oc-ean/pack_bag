import 'package:flutter/material.dart';
import 'package:pack_bag/src/common/common.dart';

class PackingItemTile extends StatefulWidget {
  final PackingItem item;
  final VoidCallback onToggle;
  final VoidCallback onDelete;

  const PackingItemTile({
    super.key,
    required this.item,
    required this.onToggle,
    required this.onDelete,
  });

  @override
  State<PackingItemTile> createState() => _PackingItemTileState();
}

class _PackingItemTileState extends State<PackingItemTile>
    with SingleTickerProviderStateMixin {
  late AnimationController _controller;
  late Animation<double> _scaleAnimation;
  late Animation<double> _slideAnimation;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      duration: const Duration(milliseconds: 300),
      vsync: this,
    );

    _scaleAnimation = Tween<double>(begin: 1.0, end: 0.95).animate(
      CurvedAnimation(parent: _controller, curve: Curves.easeInOut),
    );

    _slideAnimation = Tween<double>(begin: 0.0, end: 1.0).animate(
      CurvedAnimation(parent: _controller, curve: Curves.easeOut),
    );

    if (widget.item.isPacked) {
      _controller.value = 1.0;
    }
  }

  @override
  void didUpdateWidget(PackingItemTile oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (widget.item.isPacked != oldWidget.item.isPacked) {
      if (widget.item.isPacked) {
        _controller.forward();
      } else {
        _controller.reverse();
      }
    }
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Dismissible(
      key: Key(widget.item.id),
      direction: DismissDirection.endToStart,
      background: Container(
        alignment: Alignment.centerRight,
        padding: const EdgeInsets.only(right: 20),
        color: Colors.red,
        child: const Icon(Icons.delete, color: Colors.white),
      ),
      onDismissed: (_) => widget.onDelete(),
      child: InkWell(
        onTap: widget.onToggle,
        child: AnimatedBuilder(
          animation: _controller,
          builder: (context, child) {
            return Container(
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
              decoration: BoxDecoration(
                color: widget.item.isPacked
                    ? Theme.of(context)
                        .colorScheme
                        .primary
                        .withValues(alpha: 0.05)
                    : Colors.transparent,
              ),
              child: Row(
                children: [
                  ScaleTransition(
                    scale: _scaleAnimation,
                    child: Container(
                      width: 24,
                      height: 24,
                      decoration: BoxDecoration(
                        shape: BoxShape.circle,
                        border: Border.all(
                          color: widget.item.isPacked
                              ? Theme.of(context).colorScheme.primary
                              : Colors.grey.shade400,
                          width: 2,
                        ),
                        color: widget.item.isPacked
                            ? Theme.of(context).colorScheme.primary
                            : Colors.transparent,
                      ),
                      child: widget.item.isPacked
                          ? const Icon(
                              Icons.check,
                              size: 16,
                              color: Colors.white,
                            )
                          : null,
                    ),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          widget.item.name,
                          style: TextStyle(
                            fontSize: 15,
                            fontWeight: FontWeight.w500,
                            color: widget.item.isPacked
                                ? Colors.grey.shade600
                                : context.theme.isDark
                                    ? Colors.white
                                    : const Color(0xFF1E293B),
                            decoration: widget.item.isPacked
                                ? TextDecoration.lineThrough
                                : null,
                          ),
                        ),
                        if (widget.item.notes != null) ...[
                          const SizedBox(height: 2),
                          Text(
                            widget.item.notes!,
                            style: TextStyle(
                              fontSize: 12,
                              color: context.theme.isDark
                                  ? Colors.grey.shade300
                                  : Colors.grey.shade500,
                            ),
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                          ),
                        ],
                      ],
                    ),
                  ),
                  if (widget.item.quantity > 1)
                    Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 8,
                        vertical: 4,
                      ),
                      decoration: BoxDecoration(
                        color: Colors.grey.shade200,
                        borderRadius: BorderRadius.circular(12),
                      ),
                      child: Text(
                        'x${widget.item.quantity}',
                        style: TextStyle(
                          fontSize: 12,
                          fontWeight: FontWeight.w600,
                          color: Colors.grey.shade700,
                        ),
                      ),
                    ),
                ],
              ),
            );
          },
        ),
      ),
    );
  }
}
