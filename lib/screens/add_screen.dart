import 'package:flutter/material.dart';
import '../models/task.dart';

/// หน้า Add (S2): รับชื่อ task แล้วส่ง Task ใหม่กลับไปให้ Home โดยไม่แตะลิสต์ของ Home เอง
class AddScreen extends StatelessWidget {
  const AddScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      // ปุ่ม back บน AppBar จะ pop กลับไปพร้อมค่า null โดยอัตโนมัติ (S4)
      appBar: AppBar(title: const Text('Add · 67129536')),
      body: TextField(
        // ทำงานเมื่อผู้ใช้พิมพ์ข้อความแล้วกด Enter บนคีย์บอร์ด
        onSubmitted: (text) {
          final t = text.trim(); // ตัดช่องว่างหัว-ท้ายออก
          if (t.isEmpty) return; // กรณีขอบเขต: ถ้าว่างหรือมีแต่ช่องว่าง ให้อยู่หน้านี้ต่อ
          // ปิดหน้านี้และส่งอ็อบเจกต์ Task ใหม่กลับไปยังจุดที่ await ใน HomeScreen
          Navigator.pop(context, Task(t));
        },
      ),
    );
  }
}
