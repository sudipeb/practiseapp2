import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';

@RoutePage()
class OnRefreshIndicatorPage extends StatefulWidget {
  const OnRefreshIndicatorPage({super.key});

  @override
  State<OnRefreshIndicatorPage> createState() => _OnRefreshIndicatorPageState();
}

class _OnRefreshIndicatorPageState extends State<OnRefreshIndicatorPage> {
  final GlobalKey<RefreshIndicatorState> _refreshIndicatorKey = GlobalKey<RefreshIndicatorState>();

  List<String> items = List.generate(20, (index) => 'Item $index');

  Future<void> _handleRefresh() async {
    await Future.delayed(const Duration(seconds: 2));
    setState(() {
      items.sort();
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      //for having the refresh incicatior to load the list 
      body: RefreshIndicator(
        key: _refreshIndicatorKey,
        color: Colors.red,
        strokeWidth: 4.0,
        onRefresh: _handleRefresh,
        // for dragging the elements up and down
        child: ReorderableListView.builder(
          itemCount: items.length,
          onReorder: (int oldIndex, int newIndex) {
            setState(() {
              if (newIndex > oldIndex) newIndex -= 1;
              final item = items.removeAt(oldIndex);
              items.insert(newIndex, item);
            });
          },
          itemBuilder: (BuildContext context, int index) {
            final item = items[index];
            // returns the container which can be used to dismiss the elements
            return Container(
              key: ValueKey(item), // Needed for reordering
              child: Dismissible(
                key: UniqueKey(), // Prevent duplicate key conflict
                direction: DismissDirection.endToStart,
                background: Container(
                  color: Colors.red,
                  alignment: Alignment.centerRight,
                  padding: const EdgeInsets.symmetric(horizontal: 20),
                  child: const Icon(Icons.delete, color: Colors.white),
                ),
                onDismissed: (direction) {
                  setState(() {
                    items.removeAt(index);
                  });
                  ScaffoldMessenger.of(context).showSnackBar(
                    SnackBar(content: Text('$item dismissed')),
                  );
                },
                child: ListTile(
                  title: Text(item),
                  trailing: ReorderableDragStartListener(
                    index: index,
                    child: const Icon(Icons.drag_handle),
                  ),
                ),
              ),
            );
          },
        ),
      ),
    );
  }
}
