class SportEvent {
  final int? id;
  final String eventName;
  final String sportType;
  final String date;
  final String location;
  final int? participants;
  final String? note;

  SportEvent({
    this.id,
    required this.eventName,
    required this.sportType,
    required this.date,
    required this.location,
    this.participants,
    this.note,
  });

  factory SportEvent.fromMap(Map<String, dynamic> map) => SportEvent(
        id: map['id'],
        eventName: map['eventName'],
        sportType: map['sportType'],
        date: map['date'],
        location: map['location'],
        participants: map['participants'],
        note: map['note'],
      );

  Map<String, dynamic> toMap() => {
        'id': id,
        'eventName': eventName,
        'sportType': sportType,
        'date': date,
        'location': location,
        'participants': participants,
        'note': note,
      };
}
