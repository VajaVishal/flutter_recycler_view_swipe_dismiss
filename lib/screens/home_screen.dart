import 'package:flutter/material.dart';
import 'package:flutter_recycler_view_swipe_dismiss/models/item_model.dart';
import 'package:flutter_recycler_view_swipe_dismiss/widgets/recycler_view_swipe_dismiss.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  final List<ItemModel> items = List.generate(
    20,
    (index) => ItemModel(id: index, title: 'Item #$index'),
  );

  void removeItem(ItemModel item) {
    setState(() {
      items.remove(item);
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('RecyclerView Swipe Dismiss')),
      body: RecyclerViewSwipeDismiss<ItemModel>(
        items: items,
        itemBuilder: (context, item) {
          return ListTile(
            title: Text(item.title),
            leading: const Icon(Icons.list),
          );
        },
        onDismissed: (item) {
          removeItem(item);
          ScaffoldMessenger.of(
            context,
          ).showSnackBar(SnackBar(content: Text('${item.title} dismissed')));
        },
      ),
    );
  }
}
