import 'package:flutter/material.dart';

typedef ItemWidgetBuilder<T> = Widget Function(BuildContext context, T item);
typedef OnItemDismissed<T> = void Function(T item);

class RecyclerViewSwipeDismiss<T> extends StatelessWidget {
  final List<T> items;
  final ItemWidgetBuilder<T> itemBuilder;
  final OnItemDismissed<T> onDismissed;

  const RecyclerViewSwipeDismiss({
    super.key,
    required this.items,
    required this.itemBuilder,
    required this.onDismissed,
  });

  @override
  Widget build(BuildContext context) {
    return ListView.builder(
      itemCount: items.length,
      itemBuilder: (context, index) {
        final item = items[index];

        return Dismissible(
          key: ValueKey(item.hashCode),
          direction: DismissDirection.horizontal,
          background: _buildSwipeBackground(
            alignment: Alignment.centerLeft,
            color: Colors.green,
            icon: Icons.check,
            text: 'Done',
          ),
          secondaryBackground: _buildSwipeBackground(
            alignment: Alignment.centerRight,
            color: Colors.red,
            icon: Icons.delete,
            text: 'Delete',
          ),
          onDismissed: (direction) {
            onDismissed(item);
          },
          child: Card(
            margin: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
            child: itemBuilder(context, item),
          ),
        );
      },
    );
  }

  Widget _buildSwipeBackground({
    required Alignment alignment,
    required Color color,
    required IconData icon,
    required String text,
  }) {
    return Container(
      color: color,
      padding: const EdgeInsets.symmetric(horizontal: 20),
      alignment: alignment,
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(icon, color: Colors.white),
          const SizedBox(width: 8),
          Text(
            text,
            style: const TextStyle(
              color: Colors.white,
              fontWeight: FontWeight.bold,
            ),
          ),
        ],
      ),
    );
  }
}
