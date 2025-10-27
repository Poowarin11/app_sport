import 'package:flutter/foundation.dart';
import '../models/event.dart';
import '../core/db.dart';

class EventProvider extends ChangeNotifier {
  final List<SportEvent> _items = [];
  List<SportEvent> get items => List.unmodifiable(_items);

  Future<void> fetchAll() async {
    final db = await AppDB().database;
    final data = await db.query('events', orderBy: 'date DESC');
    _items
      ..clear()
      ..addAll(data.map((e) => SportEvent.fromMap(e)));
    notifyListeners();
  }

  Future<void> add(SportEvent e) async {
    final db = await AppDB().database;
    final id = await db.insert('events', e.toMap()..remove('id'));
    _items.insert(0, e.copyWith(id: id));
    notifyListeners();
  }

  Future<void> update(SportEvent e) async {
    if (e.id == null) return;
    final db = await AppDB().database;
    await db.update('events', e.toMap(), where: 'id = ?', whereArgs: [e.id]);
    final i = _items.indexWhere((x) => x.id == e.id);
    if (i != -1) _items[i] = e;
    notifyListeners();
  }

  Future<void> remove(int id) async {
    final db = await AppDB().database;
    await db.delete('events', where: 'id = ?', whereArgs: [id]);
    _items.removeWhere((e) => e.id == id);
    notifyListeners();
  }
}

extension on SportEvent {
  SportEvent copyWith({
    int? id,
    String? eventName,
    String? sportType,
    String? date,
    String? location,
    int? participants,
    String? note,
  }) {
    return SportEvent(
      id: id ?? this.id,
      eventName: eventName ?? this.eventName,
      sportType: sportType ?? this.sportType,
      date: date ?? this.date,
      location: location ?? this.location,
      participants: participants ?? this.participants,
      note: note ?? this.note,
    );
  }
}
