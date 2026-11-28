import 'package:flutter/material.dart';
import 'package:room_renovation_estimator/models/room_data.dart';
import 'package:room_renovation_estimator/widgets/room_tab.dart';
import 'package:room_renovation_estimator/widgets/paint_tab.dart';
import 'package:room_renovation_estimator/widgets/floor_tab.dart';
import 'package:room_renovation_estimator/widgets/summary_tab.dart';

class HomePage extends StatefulWidget {
  final bool isDark;
  final VoidCallback onToggleTheme;

  const HomePage({
    required this.isDark,
    required this.onToggleTheme,
    super.key,
  });

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  RoomData data = RoomData();

  @override
  Widget build(BuildContext context) {
    return DefaultTabController(
      length: 4,
      child: Scaffold(
        appBar: AppBar(
          title: const Text('Renovate'),
          foregroundColor: Colors.white,
          backgroundColor: const Color(0xFFB85042),
          actions: [
            IconButton(
              icon: Icon(widget.isDark ? Icons.light_mode : Icons.dark_mode),
              onPressed: widget.onToggleTheme,
            ),
          ],
          bottom: PreferredSize(
            preferredSize: const Size.fromHeight(72),
            child: ColoredBox(
              color: Theme.of(context).colorScheme.primaryContainer,
              child: TabBar(
                labelColor: widget.isDark
                    ? Theme.of(context).colorScheme.onPrimaryContainer
                    : const Color(0xFFB85042), //rust red
                unselectedLabelColor: Theme.of(context)
                    .colorScheme
                    .onSurfaceVariant,
                indicatorColor: widget.isDark
                    ? Theme.of(context).colorScheme.onPrimaryContainer
                    : const Color(0xFFB85042), //rust red
                tabs: [
                  const Tab(text: 'Room', icon: Icon(Icons.straighten)),
                  const Tab(text: 'Paint', icon: Icon(Icons.format_paint)),
                  const Tab(text: 'Floor', icon: Icon(Icons.grid_on)),
                  const Tab(text: 'Summary', icon: Icon(Icons.receipt_long)),
                ],
              ),
            ),
          ),
        ),

        body: TabBarView(
          children: [
            //key ID card for widget ,return values to default after reset
            RoomTab(key: ObjectKey(data), data: data),
            PaintTab(key: ObjectKey(data), data: data),
            FloorTab(key: ObjectKey(data), data: data),
            SummaryTab(
              data: data,
              onReset: () {
                setState(() {
                  data = RoomData();
                });
              },
            ),
          ],
        ),
      ),
    );
  }
}
