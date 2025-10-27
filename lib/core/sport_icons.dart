import 'package:flutter/material.dart';

/// รายการประเภทกีฬาที่รองรับ
const kSports = <String>[
  'Soccer',
  'Basketball',
  'Badminton',
  'Tennis',
  'Volleyball',
  'Running',
  'Swimming',
  'Cycling',
  'Table Tennis',
  'Esports',
];

IconData sportIcon(String sport) {
  switch (sport.toLowerCase()) {
    case 'soccer':
      return Icons.sports_soccer;
    case 'basketball':
      return Icons.sports_basketball;
    case 'badminton':
      return Icons.sports_tennis; // ใช้แทน
    case 'tennis':
      return Icons.sports_tennis;
    case 'volleyball':
      return Icons.sports_volleyball;
    case 'running':
      return Icons.directions_run;
    case 'swimming':
      return Icons.pool;
    case 'cycling':
      return Icons.directions_bike;
    case 'table tennis':
      return Icons.sports;
    case 'esports':
      return Icons.sports_esports;
    default:
      return Icons.sports;
  }
}

Color sportColor(String sport, BuildContext context) {
  final c = Theme.of(context).colorScheme;
  switch (sport.toLowerCase()) {
    case 'soccer':
      return Colors.green.shade600;
    case 'basketball':
      return Colors.orange.shade700;
    case 'badminton':
      return Colors.teal.shade600;
    case 'tennis':
      return Colors.lime.shade700;
    case 'volleyball':
      return Colors.amber.shade700;
    case 'running':
      return Colors.blueAccent;
    case 'swimming':
      return Colors.blue.shade600;
    case 'cycling':
      return Colors.red.shade600;
    case 'table tennis':
      return Colors.indigo.shade600;
    case 'esports':
      return Colors.purple.shade600;
    default:
      return c.primary;
  }
}
