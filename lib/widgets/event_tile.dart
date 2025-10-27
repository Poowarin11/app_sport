import 'package:flutter/material.dart';
import '../models/event.dart';

class EventTile extends StatelessWidget {
  final SportEvent event;
  final VoidCallback? onEdit;
  final VoidCallback? onDelete;

  const EventTile({super.key, required this.event, this.onEdit, this.onDelete});

  @override
  Widget build(BuildContext context) {
    return ListTile(
      title: Text(event.eventName),
      subtitle: Text('${event.sportType} • ${event.date} • ${event.location}'
          '${event.participants != null ? ' (${event.participants} คน)' : ''}'),
      trailing: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          IconButton(icon: const Icon(Icons.edit), onPressed: onEdit),
          IconButton(icon: const Icon(Icons.delete), onPressed: onDelete),
        ],
      ),
    );
  }
}
