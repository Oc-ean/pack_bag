import 'package:flutter/material.dart';
import 'package:pack_bag/src/common/common.dart';

class EmptyTripsWidget extends StatelessWidget {
  const EmptyTripsWidget({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          TweenAnimationBuilder<double>(
            tween: Tween(begin: 0.0, end: 1.0),
            duration: const Duration(milliseconds: 600),
            curve: Curves.elasticOut,
            builder: (context, value, child) {
              return Transform.scale(
                scale: value,
                child: child,
              );
            },
            child: Icon(
              Icons.luggage_outlined,
              size: 120,
              color:
                  Theme.of(context).colorScheme.primary.withValues(alpha: 0.5),
            ),
          ),
          const SizedBox(height: 24),
          Text(
            'No trips yet',
            style: TextStyle(
              fontSize: 24,
              fontWeight: FontWeight.bold,
              color: context.theme.isDark
                  ? const Color(0xFF334155)
                  : const Color(0xFF1E293B),
            ),
          ),
          const SizedBox(height: 8),
          Text(
            'Start planning your adventure!',
            style: TextStyle(
              fontSize: 16,
              color: context.theme.isDark
                  ? Colors.grey.shade300
                  : Colors.grey.shade600,
            ),
          ),
        ],
      ),
    );
  }
}
