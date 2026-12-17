import 'package:flutter/material.dart';
import '../models/task.dart';
import 'add_screen.dart';
import 'detail_screen.dart';

/// หน้า Home (S1): เป็นศูนย์กลางของแอป เก็บรายการ _tasks และรอรับผลลัพธ์จากหน้าอื่น
class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  // Step 3: เก็บรายการ task ไว้ใน State เพราะข้อมูลจะมีการเพิ่มและเปลี่ยนสถานะได้
  final _tasks = [Task('Read T4 notes')];

  // Step 5 (S2): เปิดหน้า AddScreen แล้ว await รอรับอ็อบเจกต์ Task ใหม่ที่ส่งกลับมาทาง pop
  Future<void> _openAdd() async {
    final task = await Navigator.push(
      context,
      MaterialPageRoute<Task>(builder: (_) => const AddScreen()),
    );
    // ป้องกัน error หากหน้า Home ถูกปิดไปแล้ว (!mounted) หรือผู้ใช้กด back (task == null)
    if (!mounted || task == null) return;
    // อัปเดตลิสต์และสั่งวาดหน้าจอใหม่เฉพาะจุดนี้จุดเดียว
    setState(() => _tasks.add(task));
  }

  // Step 7 (S3): ส่ง Task ที่แตะผ่าน constructor ไปหน้า Detail แล้ว await รอรับค่า bool
  Future<void> _openDetail(Task t) async {
    final done = await Navigator.push(
      context,
      MaterialPageRoute<bool>(builder: (_) => DetailScreen(task: t)),
    );
    // ถ้ากด back กลับมาค่า done จะเป็น null จึงเช็ก done != true เพื่อไม่เปลี่ยนสถานะ
    if (!mounted || done != true) return;
    // เมื่อได้ true กลับมา ให้เปลี่ยนสถานะ task นั้นเป็น Done และอัปเดต UI
    setState(() => t.done = true);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      // Step 3: แสดงชื่อแลปและรหัสนักศึกษาใน AppBar
      appBar: AppBar(title: const Text('Lab L4 · 67129536')),
      body: ListView(
        children: [
          // Step 3 & 7: วนลูปสร้างแถวแสดงชื่อ, สถานะ (Open/Done) และผูก onTap เปิดหน้า Detail
          for (final t in _tasks)
            ListTile(
              title: Text(t.title),
              subtitle: Text(t.status),
              onTap: () => _openDetail(t),
            ),
        ],
      ),
      // Step 5: ปุ่ม + มุมขวาล่างสำหรับเปิดหน้า AddScreen
      floatingActionButton: FloatingActionButton(
        onPressed: _openAdd,
        child: const Icon(Icons.add),
      ),
    );
  }
}
