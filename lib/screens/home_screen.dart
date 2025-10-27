import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../providers/event_provider.dart';
import '../models/event.dart';
import '../core/sport_icons.dart';
import 'form_screen.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  String searchQuery = ''; //  ตัวแปรค้นหา

  @override
  void initState() {
    super.initState();
    Future.microtask(() => context.read<EventProvider>().fetchAll());
  }

  @override
  Widget build(BuildContext context) {
    final prov = context.watch<EventProvider>();
    final items = prov.items.where((e) {
      final q = searchQuery.toLowerCase();
      return e.eventName.toLowerCase().contains(q) ||
          e.sportType.toLowerCase().contains(q) ||
          e.location.toLowerCase().contains(q);
    }).toList();

    return Scaffold(
      backgroundColor: const Color(0xFFF3F6FB), //  สีพื้นหลังหลัก
      appBar: PreferredSize(
        preferredSize: const Size.fromHeight(70),
        child: Container(
          decoration: const BoxDecoration(
            gradient: LinearGradient(
              colors: [Color(0xFF1976D2), Color(0xFF42A5F5)],
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
            ),
            boxShadow: [
              BoxShadow(
                color: Colors.black26,
                blurRadius: 6,
                offset: Offset(0, 3),
              )
            ],
          ),
          child: SafeArea(
            child: Center(
              child: Text(
                ' Sporting Event ',
                style: Theme.of(context).textTheme.titleLarge!.copyWith(
                      color: Colors.white,
                      fontWeight: FontWeight.bold,
                    ),
              ),
            ),
          ),
        ),
      ),

      // ✅ เพิ่มแถบค้นหาไว้ตรงนี้
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.fromLTRB(16, 12, 16, 6),
            child: TextField(
              decoration: InputDecoration(
                hintText: 'ค้นหากีฬา / ชื่อรายการ / สถานที่...',
                prefixIcon: const Icon(Icons.search),
                filled: true,
                fillColor: Colors.white,
                contentPadding: const EdgeInsets.symmetric(vertical: 10),
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(30),
                  borderSide: BorderSide.none,
                ),
              ),
              onChanged: (v) => setState(() => searchQuery = v),
            ),
          ),

          //  ส่วนแสดงรายการ
          Expanded(
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
              child: items.isEmpty
                  ? const Center(
                      child: Text(
                        'ไม่พบรายการที่ตรงกับคำค้นหา',
                        style:
                            TextStyle(fontSize: 16, color: Colors.black54),
                      ),
                    )
                  : ListView.separated(
                      itemCount: items.length,
                      separatorBuilder: (_, __) => const SizedBox(height: 10),
                      itemBuilder: (_, i) {
                        final e = items[i];
                        final color = sportColor(e.sportType, context);
                        return Card(
                          elevation: 3,
                          shadowColor: Colors.black26,
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(16),
                          ),
                          child: ListTile(
                            contentPadding: const EdgeInsets.symmetric(
                                horizontal: 16, vertical: 10),
                            leading: CircleAvatar(
                              radius: 26,
                              backgroundColor: color.withOpacity(0.2),
                              child: Icon(
                                sportIcon(e.sportType),
                                color: color,
                                size: 28,
                              ),
                            ),
                            title: Text(
                              e.eventName,
                              style: const TextStyle(
                                fontWeight: FontWeight.bold,
                                fontSize: 16,
                              ),
                            ),
                            subtitle: Padding(
                              padding: const EdgeInsets.only(top: 4),
                              child: Text(
                                '${e.sportType} • ${e.date}\n${e.location}'
                                '${e.participants != null ? ' (${e.participants} คน)' : ''}',
                                style: const TextStyle(
                                  height: 1.3,
                                  color: Colors.black54,
                                ),
                              ),
                            ),
                            isThreeLine: true,
                            trailing: PopupMenuButton<String>(
                              onSelected: (value) async {
                                if (value == 'edit') {
                                  Navigator.push(
                                    context,
                                    MaterialPageRoute(
                                      builder: (_) =>
                                          FormScreen(initial: e),
                                    ),
                                  );
                                } else if (value == 'delete') {
                                  final ok = await showDialog<bool>(
                                    context: context,
                                    builder: (_) => AlertDialog(
                                      title:
                                          const Text('ลบการแข่งขันนี้?'),
                                      content: Text(
                                          'ต้องการลบ "${e.eventName}" หรือไม่'),
                                      actions: [
                                        TextButton(
                                          onPressed: () =>
                                              Navigator.pop(context, false),
                                          child: const Text('ยกเลิก'),
                                        ),
                                        FilledButton(
                                          onPressed: () =>
                                              Navigator.pop(context, true),
                                          child: const Text('ลบ'),
                                        ),
                                      ],
                                    ),
                                  );
                                  if (ok == true) await prov.remove(e.id!);
                                }
                              },
                              itemBuilder: (context) => const [
                                PopupMenuItem(
                                  value: 'edit',
                                  child: Text('แก้ไข'),
                                ),
                                PopupMenuItem(
                                  value: 'delete',
                                  child: Text('ลบ'),
                                ),
                              ],
                            ),
                          ),
                        );
                      },
                    ),
            ),
          ),
        ],
      ),

      floatingActionButton: FloatingActionButton.extended(
        backgroundColor: const Color(0xFF1976D2),
        onPressed: () => Navigator.push(
          context,
          MaterialPageRoute(builder: (_) => const FormScreen()),
        ),
        icon: const Icon(Icons.add),
        label: const Text('เพิ่มการแข่งขัน'),
      ),
    );
  }
}
