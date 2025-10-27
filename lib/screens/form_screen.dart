import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../models/event.dart';
import '../providers/event_provider.dart';
import '../core/sport_icons.dart';

class FormScreen extends StatefulWidget {
  final SportEvent? initial;
  const FormScreen({super.key, this.initial});

  @override
  State<FormScreen> createState() => _FormScreenState();
}

class _FormScreenState extends State<FormScreen> {
  final _formKey = GlobalKey<FormState>();
  late TextEditingController name, type, date, loc, part, note;

  @override
  void initState() {
    super.initState();
    final e = widget.initial;
    name = TextEditingController(text: e?.eventName ?? '');
    type = TextEditingController(text: e?.sportType ?? '');
    date = TextEditingController(text: e?.date ?? _today());
    loc = TextEditingController(text: e?.location ?? '');
    part = TextEditingController(text: e?.participants?.toString() ?? '');
    note = TextEditingController(text: e?.note ?? '');
  }

  String _today() {
    final d = DateTime.now();
    return '${d.year}-${d.month.toString().padLeft(2, '0')}-${d.day.toString().padLeft(2, '0')}';
  }

  @override
  Widget build(BuildContext context) {
    final prov = context.read<EventProvider>();
    return Scaffold(
      backgroundColor: const Color(0xFFF3F6FB),
      appBar: AppBar(
        elevation: 3,
        flexibleSpace: Container(
          decoration: const BoxDecoration(
            gradient: LinearGradient(
              colors: [Color(0xFF1976D2), Color(0xFF42A5F5)],
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
            ),
          ),
        ),
        title: Text(widget.initial == null
            ? 'เพิ่มการแข่งขันกีฬา'
            : 'แก้ไขการแข่งขันกีฬา'),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Card(
          elevation: 4,
          shape:
              RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
          child: Padding(
            padding: const EdgeInsets.all(20),
            child: Form(
              key: _formKey,
              child: Column(
                children: [
                  TextFormField(
                    controller: name,
                    decoration: const InputDecoration(
                      labelText: 'ชื่อการแข่งขัน',
                      prefixIcon: Icon(Icons.emoji_events),
                    ),
                    validator: (v) => (v == null || v.isEmpty)
                        ? 'กรุณากรอกชื่อการแข่งขัน'
                        : null,
                  ),
                  const SizedBox(height: 16),
                  DropdownButtonFormField<String>(
                    value: kSports.contains(type.text) ? type.text : null,
                    decoration: const InputDecoration(
                      labelText: 'ประเภทกีฬา',
                      prefixIcon: Icon(Icons.sports),
                    ),
                    items: kSports.map((s) {
                      return DropdownMenuItem(
                        value: s,
                        child: Row(
                          children: [
                            Icon(sportIcon(s),
                                color: sportColor(s, context), size: 20),
                            const SizedBox(width: 8),
                            Text(s),
                          ],
                        ),
                      );
                    }).toList(),
                    onChanged: (v) => type.text = v ?? '',
                    validator: (v) =>
                        (v == null || v.isEmpty) ? 'เลือกประเภทกีฬา' : null,
                  ),
                  const SizedBox(height: 16),
                  TextFormField(
                    controller: date,
                    readOnly: true,
                    decoration: const InputDecoration(
                      labelText: 'วันที่แข่งขัน (YYYY-MM-DD)',
                      prefixIcon: Icon(Icons.calendar_month),
                    ),
                    onTap: () async {
                      final now = DateTime.now();
                      final parts = date.text.split('-');
                      final init = parts.length == 3
                          ? DateTime(int.parse(parts[0]),
                              int.parse(parts[1]), int.parse(parts[2]))
                          : now;
                      final picked = await showDatePicker(
                        context: context,
                        initialDate: init,
                        firstDate: DateTime(2020),
                        lastDate: DateTime(2100),
                      );
                      if (picked != null) {
                        date.text =
                            '${picked.year}-${picked.month.toString().padLeft(2, '0')}-${picked.day.toString().padLeft(2, '0')}';
                      }
                    },
                  ),
                  const SizedBox(height: 16),
                  TextFormField(
                    controller: loc,
                    decoration: const InputDecoration(
                      labelText: 'สถานที่แข่งขัน',
                      prefixIcon: Icon(Icons.location_on_outlined),
                    ),
                    validator: (v) =>
                        (v == null || v.isEmpty) ? 'กรอกสถานที่แข่งขัน' : null,
                  ),
                  const SizedBox(height: 16),
                  TextFormField(
                    controller: part,
                    keyboardType: TextInputType.number,
                    decoration: const InputDecoration(
                      labelText: 'จำนวนผู้เข้าร่วม',
                      prefixIcon: Icon(Icons.people_alt_outlined),
                    ),
                  ),
                  const SizedBox(height: 16),
                  TextFormField(
                    controller: note,
                    decoration: const InputDecoration(
                      labelText: 'หมายเหตุเพิ่มเติม',
                      prefixIcon: Icon(Icons.note_alt_outlined),
                    ),
                    maxLines: 2,
                  ),
                  const SizedBox(height: 24),
                  FilledButton.icon(
                    icon: const Icon(Icons.save),
                    label: Text(widget.initial == null
                        ? 'บันทึกการแข่งขัน'
                        : 'อัปเดตข้อมูล'),
                    onPressed: () async {
                      if (!_formKey.currentState!.validate()) return;
                      final e = SportEvent(
                        id: widget.initial?.id,
                        eventName: name.text,
                        sportType: type.text,
                        date: date.text,
                        location: loc.text,
                        participants:
                            int.tryParse(part.text.isEmpty ? '0' : part.text),
                        note: note.text,
                      );
                      if (widget.initial == null) {
                        await prov.add(e);
                      } else {
                        await prov.update(e);
                      }
                      if (context.mounted) Navigator.pop(context);
                    },
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
