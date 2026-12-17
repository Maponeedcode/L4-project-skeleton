import 'package:flutter/material.dart';
import '../models/task.dart';

/// หน้า Detail (S3): รับข้อมูล Task ผ่าน constructor, ปุ่ม Mark done ส่ง true กลับ และบันทึก lifecycle
class DetailScreen extends StatefulWidget {
  // Step 6: รับอ็อบเจกต์ Task จากหน้า Home ผ่าน constructor
  const DetailScreen({super.key, required this.task});

  final Task task;

  @override
  State<DetailScreen> createState() => _DetailScreenState();
}

class _DetailScreenState extends State<DetailScreen> {
  // Step 8: ดักจับเหตุการณ์ระดับแอป เมื่อแอปถูกพับไปอยู่เบื้องหลัง (onPause)
  final _app = AppLifecycleListener(
    onPause: () => debugPrint('App: paused'),
  );

  // Step 8: ทำงานครั้งเดียวตอนหน้า Detail ถูก push สร้างขึ้นมา
  @override
  void initState() {
    super.initState();
    debugPrint('Detail: initState');
  }

  // Step 8: ทำงานครั้งเดียวตอนหน้า Detail ถูก pop ออก เพื่อคืนทรัพยากรของ listener
  @override
  void dispose() {
    _app.dispose(); // ปิด listener ก่อนทำลาย State เพื่อป้องกัน memory leak
    debugPrint('Detail: dispose');
    super.dispose();
  }

  // Step 6: ปิดหน้า Detail และส่งค่า true กลับไปบอก Home ว่างานนี้เสร็จแล้ว
  void _done() => Navigator.pop(context, true);

  @override
  Widget build(BuildContext context) {
    final t = widget.task; // ดึงข้อมูล Task ที่ส่งเข้ามาทาง constructor ผ่าน widget
    return Scaffold(
      // แสดงชื่อ task คู่กับรหัสนักศึกษาบน AppBar (กด back จะ pop พร้อมค่า null)
      appBar: AppBar(title: Text('${t.title} · 67129536')),
      body: Center(
        child: FilledButton(
          onPressed: _done,
          child: const Text('Mark done'),
        ),
      ),
    );
  }
}
